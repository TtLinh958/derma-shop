import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';
import { getPool } from '../config/db.js';
import { taoEmbeddings, chuanHoaTiengViet } from '../config/gemini.js';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
const DATA_DIR = path.resolve(__dirname, '../../data');
const VECTOR_FILE = path.join(DATA_DIR, 'rag-vectors.json');

// Bộ nhớ RAM lưu toàn bộ Vector sau khi tải để tìm kiếm cực nhanh (< 5ms)
let khoVectorRAM = {
  modelEmbedding: null,
  capNhatLuc: null,
  chunks: [],
};

// 1. Hàm cắt nhỏ văn bản (Chunking có gối đầu overlap để không mất ngữ cảnh)
export const catNhoVanBan = (text, kichThuoc = 750, goiDau = 120) => {
  const sach = (text || '').replace(/\r\n/g, '\n').trim();
  if (!sach) return [];
  if (sach.length <= kichThuoc) return [sach];

  const ketQua = [];
  let batDau = 0;
  while (batDau < sach.length) {
    let ketThuc = Math.min(batDau + kichThuoc, sach.length);
    // Ưu tiên cắt tại dấu xuống dòng hoặc dấu chấm gần nhất để không cắt ngang chữ
    if (ketThuc < sach.length) {
      const viTriNgat = Math.max(
        sach.lastIndexOf('\n', ketThuc),
        sach.lastIndexOf('. ', ketThuc)
      );
      if (viTriNgat > batDau + kichThuoc * 0.5) {
        ketThuc = viTriNgat + 1;
      }
    }
    ketQua.push(sach.slice(batDau, ketThuc).trim());
    if (ketThuc >= sach.length) break;
    batDau = Math.max(0, ketThuc - goiDau);
  }
  return ketQua;
};

// 2. Hàm tính độ tương đồng Cosine giữa 2 Vector (trả về từ 0 đến 1)
export const tinhCosineSimilarity = (vecA, vecB) => {
  if (!vecA || !vecB || vecA.length !== vecB.length) return 0;
  let tichVoHuong = 0;
  let doDaiA = 0;
  let doDaiB = 0;
  for (let i = 0; i < vecA.length; i++) {
    tichVoHuong += vecA[i] * vecB[i];
    doDaiA += vecA[i] * vecA[i];
    doDaiB += vecB[i] * vecB[i];
  }
  const mauSo = Math.sqrt(doDaiA) * Math.sqrt(doDaiB);
  return mauSo === 0 ? 0 : tichVoHuong / mauSo;
};

// 3. ĐỒNG BỘ TOÀN BỘ DỮ LIỆU TỪ SQL SERVER -> CHUNKING -> EMBEDDING -> LƯU FILE VECTOR
export const dongBoTriThucRAG = async () => {
  const pool = await getPool();
  const danhSachChunks = [];

  // --- NGUỒN 1: 50 SẢN PHẨM + THÀNH PHẦN + VẤN ĐỀ DA ---
  const [spRes, tpRes, vddRes] = await Promise.all([
    pool.request().query(`
      SELECT sp.*, dm.TenDanhMuc, th.TenThuongHieu, th.QuocGia
      FROM SanPham sp
      INNER JOIN DanhMucSanPham dm ON sp.MaDanhMuc = dm.MaDanhMuc
      INNER JOIN ThuongHieu th ON sp.MaThuongHieu = th.MaThuongHieu
      WHERE sp.TrangThaiHienThi = 1
    `),
    pool.request().query(`
      SELECT spt.MaSanPham, tp.TenThanhPhan, tp.TenThuongGoi, spt.NongDo, tp.CanhBaoTuongKy
      FROM SanPham_ThanhPhan spt
      INNER JOIN ThanhPhanHoatChat tp ON spt.MaThanhPhan = tp.MaThanhPhan
    `),
    pool.request().query(`
      SELECT spv.MaSanPham, v.TenVanDeDa
      FROM SanPham_VanDeDa spv
      INNER JOIN VanDeDa v ON spv.MaVanDeDa = v.MaVanDeDa
    `),
  ]);

  for (const sp of spRes.recordset) {
    const hoatChat = tpRes.recordset
      .filter((t) => t.MaSanPham === sp.MaSanPham)
      .map((t) => `${t.TenThanhPhan} (${t.TenThuongGoi || ''} - ${t.NongDo || ''})`)
      .join(', ');

    const canhBao = tpRes.recordset
      .filter((t) => t.MaSanPham === sp.MaSanPham && t.CanhBaoTuongKy)
      .map((t) => `${t.TenThanhPhan}: ${t.CanhBaoTuongKy}`)
      .join(' | ');

    const vanDeDa = vddRes.recordset
      .filter((v) => v.MaSanPham === sp.MaSanPham)
      .map((v) => v.TenVanDeDa)
      .join(', ');

    const noiDungSP = [
      `[SẢN PHẨM #${sp.MaSanPham}] ${sp.TenSanPham}`,
      `Thương hiệu: ${sp.TenThuongHieu} (${sp.QuocGia}) | Danh mục: ${sp.TenDanhMuc} | Dung tích: ${sp.DungTich || ''}`,
      `Giá bán: ${Number(sp.GiaBan).toLocaleString('vi-VN')} VNĐ | Tồn kho: ${sp.SoLuongTon > 0 ? `Còn ${sp.SoLuongTon} sản phẩm` : 'Tạm hết hàng'}`,
      `Phù hợp tình trạng da: ${vanDeDa || 'Mọi loại da'}`,
      `Hoạt chất chính: ${hoatChat || 'Dịu nhẹ lành tính'}`,
      `Mô tả: ${sp.MoTaNgan || ''}`,
      `Hướng dẫn sử dụng: ${sp.HuongDanSuDung || ''}`,
      canhBao ? `Lưu ý tương kỵ: ${canhBao}` : '',
    ]
      .filter(Boolean)
      .join('\n');

    danhSachChunks.push({
      id: `sp_${sp.MaSanPham}`,
      loai: 'SAN_PHAM',
      tieuDe: sp.TenSanPham,
      maSanPham: sp.MaSanPham,
      duongDanSlug: sp.DuongDanSlug,
      giaBan: Number(sp.GiaBan),
      hinhAnhUrl: sp.HinhAnhUrl,
      tenThuongHieu: sp.TenThuongHieu,
      noiDung: noiDungSP,
    });
  }

  // --- NGUỒN 2: 10 PHÁC ĐỒ CHĂM SÓC DA (ROUTINE) ---
  const [pdRes, buocRes] = await Promise.all([
    pool.request().query(`
      SELECT pd.*, v.TenVanDeDa
      FROM PhacDoChamSoc pd
      LEFT JOIN VanDeDa v ON pd.MaVanDeDa = v.MaVanDeDa
      WHERE pd.TrangThaiHienThi = 1
    `),
    pool.request().query(`
      SELECT b.MaPhacDo, b.BuoiSuDung, b.TenBuoc, b.HuongDanBuoc, b.ViTriHienThi,
             sp.MaSanPham, sp.TenSanPham, sp.GiaBan
      FROM BuocPhacDo b
      INNER JOIN SanPham sp ON b.MaSanPham = sp.MaSanPham
      WHERE b.TrangThaiHienThi = 1
      ORDER BY b.MaPhacDo, b.ViTriHienThi ASC
    `),
  ]);

  for (const pd of pdRes.recordset) {
    const cacBuoc = buocRes.recordset
      .filter((b) => b.MaPhacDo === pd.MaPhacDo)
      .map((b) => `- [${b.BuoiSuDung}] ${b.TenBuoc}: ${b.TenSanPham} (${Number(b.GiaBan).toLocaleString('vi-VN')}đ) — ${b.HuongDanBuoc}`)
      .join('\n');

    danhSachChunks.push({
      id: `pd_${pd.MaPhacDo}`,
      loai: 'PHAC_DO',
      tieuDe: pd.TenPhacDo,
      duongDanSlug: pd.DuongDanSlug,
      noiDung: `[PHÁC ĐỒ CHĂM SÓC DA] ${pd.TenPhacDo}\nDành cho: ${pd.TenVanDeDa || ''} | Độ tuổi: ${pd.DoTuoiPhuHop || ''} | Cấp độ: ${pd.CapDo}\nMô tả: ${pd.MoTa || ''}\nCác bước chi tiết:\n${cacBuoc}`,
    });
  }

  // --- NGUỒN 3: 10 BÀI VIẾT BLOG (CÓ CHUNKING) ---
  const bvRes = await pool.request().query('SELECT * FROM BaiViet WHERE TrangThaiHienThi = 1');
  for (const bv of bvRes.recordset) {
    const doanNho = catNhoVanBan(bv.NoiDung, 750, 120);
    doanNho.forEach((doan, idx) => {
      danhSachChunks.push({
        id: `bv_${bv.MaBaiViet}_c${idx + 1}`,
        loai: 'BAI_VIET',
        tieuDe: bv.TieuDe,
        duongDanSlug: bv.DuongDanSlug,
        noiDung: `[BÀI VIẾT BLOG - ${bv.ChuyenMuc}] ${bv.TieuDe}\n${doan}`,
      });
    });
  }

  // --- NGUỒN 4: 10 TÀI LIỆU TRI THỨC AI (TƯƠNG KỴ, MẸ BẦU, CHÍNH SÁCH) ---
  const tlRes = await pool.request().query('SELECT * FROM TaiLieuTriThucAI WHERE TrangThaiHienThi = 1');
  for (const tl of tlRes.recordset) {
    const doanNho = catNhoVanBan(tl.NoiDung, 750, 120);
    doanNho.forEach((doan, idx) => {
      danhSachChunks.push({
        id: `tl_${tl.MaTaiLieu}_c${idx + 1}`,
        loai: 'TAI_LIEU_AI',
        loaiTaiLieu: tl.LoaiTaiLieu,
        tieuDe: tl.TieuDe,
        noiDung: `[TRI THỨC DERMA SHOP - ${tl.LoaiTaiLieu}] ${tl.TieuDe}\n${doan}`,
      });
    });
  }

  // --- TẠO VECTOR EMBEDDING THEO TỪNG LÔ (BATCH 15 ĐOẠN/LẦN ĐỂ TRÁNH QUÁ TẢI API) ---
  const BATCH_SIZE = 15;
  let modelDaDung = null;

  for (let i = 0; i < danhSachChunks.length; i += BATCH_SIZE) {
    const lo = danhSachChunks.slice(i, i + BATCH_SIZE);
    const { modelDaDung: m, vectors } = await taoEmbeddings(
      lo.map((c) => c.noiDung),
      'RETRIEVAL_DOCUMENT'
    );
    modelDaDung = m;
    lo.forEach((chunk, idx) => {
      chunk.vector = vectors[idx];
    });
    // Nghỉ nhẹ 150ms giữa các lô để an toàn với hạn mức Free Tier
    if (i + BATCH_SIZE < danhSachChunks.length) {
      await new Promise((r) => setTimeout(r, 150));
    }
  }

  // Lưu xuống file JSON & cập nhật RAM
  if (!fs.existsSync(DATA_DIR)) {
    fs.mkdirSync(DATA_DIR, { recursive: true });
  }

  khoVectorRAM = {
    modelEmbedding: modelDaDung,
    capNhatLuc: new Date().toISOString(),
    chunks: danhSachChunks,
  };

  fs.writeFileSync(VECTOR_FILE, JSON.stringify(khoVectorRAM), 'utf-8');

  // Cập nhật cờ DaNapRAG = 1 trong SQL Server
  await pool.request().query('UPDATE BaiViet SET DaNapRAG = 1 WHERE TrangThaiHienThi = 1');
  await pool.request().query('UPDATE TaiLieuTriThucAI SET DaNapRAG = 1 WHERE TrangThaiHienThi = 1');

  return {
    tongSoSanPham: spRes.recordset.length,
    tongSoPhacDo: pdRes.recordset.length,
    tongSoBaiViet: bvRes.recordset.length,
    tongSoTaiLieu: tlRes.recordset.length,
    tongSoChunks: danhSachChunks.length,
    modelEmbedding: modelDaDung,
    capNhatLuc: khoVectorRAM.capNhatLuc,
  };
};

// 4. TẢI KHO VECTOR TỪ FILE VÀO RAM KHI SERVER KHỞI ĐỘNG
export const taiKhoVectorVaoRAM = () => {
  try {
    if (fs.existsSync(VECTOR_FILE)) {
      const raw = fs.readFileSync(VECTOR_FILE, 'utf-8');
      khoVectorRAM = JSON.parse(raw);
      console.log(`🧠 Đã nạp ${khoVectorRAM.chunks.length} đoạn tri thức RAG vào RAM (${khoVectorRAM.modelEmbedding}).`);
      return true;
    }
    console.warn('⚠️ Chưa có file rag-vectors.json. Hãy chạy: node scripts/indexRag.js');
    return false;
  } catch (err) {
    console.error('❌ Lỗi đọc file Vector RAG:', err.message);
    return false;
  }
};

// 5. TRUY XUẤT TRI THỨC LIÊN QUAN NHẤT (HYBRID: VECTOR COSINE + TỪ KHÓA CHUYÊN NGÀNH)
export const timKiemTriThuc = async (cauHoi, topK = 6) => {
  if (khoVectorRAM.chunks.length === 0) {
    taiKhoVectorVaoRAM();
  }
  if (khoVectorRAM.chunks.length === 0) {
    return { doanLienQuan: [], sanPhamGoiY: [] };
  }

  const { vectors } = await taoEmbeddings([cauHoi], 'RETRIEVAL_QUERY');
  const queryVec = vectors[0];

  const tuKhoaQuery = chuanHoaTiengViet(cauHoi)
    .split(' ')
    .filter((w) => w.length >= 2);

  const ketQuaXepHang = khoVectorRAM.chunks.map((chunk) => {
    const diemVector = tinhCosineSimilarity(queryVec, chunk.vector);

    // Cộng điểm thưởng nhẹ nếu trùng từ khóa chuyên ngành (BHA, Retinol, Obagi, bầu, freeship...)
    const vanBanChuan = chuanHoaTiengViet(chunk.noiDung);
    let soTuKhop = 0;
    for (const tu of tuKhoaQuery) {
      if (vanBanChuan.includes(tu)) soTuKhop++;
    }
    const diemTuKhoa = tuKhoaQuery.length > 0 ? soTuKhop / tuKhoaQuery.length : 0;

    // Điểm lai: 75% ngữ nghĩa Vector + 25% độ khớp từ khóa chính xác
    const diemTong = diemVector * 0.75 + diemTuKhoa * 0.25;

    return {
      id: chunk.id,
      loai: chunk.loai,
      tieuDe: chunk.tieuDe,
      maSanPham: chunk.maSanPham || null,
      duongDanSlug: chunk.duongDanSlug || null,
      giaBan: chunk.giaBan || null,
      hinhAnhUrl: chunk.hinhAnhUrl || null,
      tenThuongHieu: chunk.tenThuongHieu || null,
      noiDung: chunk.noiDung,
      diemTuongDong: Number(diemTong.toFixed(4)),
    };
  });

  ketQuaXepHang.sort((a, b) => b.diemTuongDong - a.diemTuongDong);

  const doanLienQuan = ketQuaXepHang.slice(0, topK);

  // Tách riêng tối đa 3 sản phẩm liên quan nhất để React hiển thị Product Card trong khung chat!
  const sanPhamGoiY = ketQuaXepHang
    .filter((c) => c.loai === 'SAN_PHAM' && c.diemTuongDong >= 0.25)
    .slice(0, 3)
    .map(({ maSanPham, tieuDe, duongDanSlug, giaBan, hinhAnhUrl, tenThuongHieu, diemTuongDong }) => ({
      maSanPham,
      tenSanPham: tieuDe,
      duongDanSlug,
      giaBan,
      hinhAnhUrl,
      tenThuongHieu,
      diemTuongDong,
    }));

  return { doanLienQuan, sanPhamGoiY };
};

export const layTrangThaiRAG = () => ({
  daSanSang: khoVectorRAM.chunks.length > 0,
  tongSoChunks: khoVectorRAM.chunks.length,
  modelEmbedding: khoVectorRAM.modelEmbedding,
  capNhatLuc: khoVectorRAM.capNhatLuc,
});