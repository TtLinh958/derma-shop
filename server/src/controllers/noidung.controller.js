import { getPool, sql } from '../config/db.js';
import { layCache, luuCache } from '../config/redis.js';

// 1. LẤY DỮ LIỆU MEGA MENU 4 CỘT + BANNER (Cache Redis 10 phút)
// GET /api/noi-dung/menu-va-banner
export const layMenuVaBanner = async (req, res) => {
  const batDau = Date.now();
  try {
    const cacheKey = 'noidung:menu_va_banner';
    const cached = await layCache(cacheKey);
    if (cached) {
      return res.status(200).json({ ...cached, nguonDuLieu: 'REDIS_CACHE', thoiGianXuLyMs: Date.now() - batDau });
    }

    const pool = await getPool();
    const [banners, danhMuc, thuongHieu, vanDeDa, thanhPhan] = await Promise.all([
      pool.request().query('SELECT * FROM Banner WHERE TrangThaiHienThi = 1 ORDER BY ViTriDat, ViTriHienThi ASC'),
      pool.request().query('SELECT * FROM DanhMucSanPham WHERE TrangThaiHienThi = 1 ORDER BY ViTriHienThi ASC'),
      pool.request().query('SELECT * FROM ThuongHieu WHERE TrangThaiHienThi = 1 ORDER BY ViTriHienThi ASC'),
      pool.request().query('SELECT * FROM VanDeDa WHERE TrangThaiHienThi = 1 ORDER BY ViTriHienThi ASC'),
      pool.request().query('SELECT * FROM ThanhPhanHoatChat WHERE TrangThaiHienThi = 1 ORDER BY ViTriHienThi ASC'),
    ]);

    const payload = {
      success: true,
      duLieu: {
        banners: banners.recordset,
        danhMuc: danhMuc.recordset,
        thuongHieu: thuongHieu.recordset,
        vanDeDa: vanDeDa.recordset,
        thanhPhan: thanhPhan.recordset,
      },
    };

    await luuCache(cacheKey, payload, 600);
    res.status(200).json({ ...payload, nguonDuLieu: 'SQL_SERVER', thoiGianXuLyMs: Date.now() - batDau });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy dữ liệu menu và banner.', error: error.message });
  }
};

// 2. LẤY DANH SÁCH PHÁC ĐỒ CHĂM SÓC DA (ROUTINE)
// GET /api/noi-dung/phac-do
export const layDanhSachPhacDo = async (req, res) => {
  try {
    const pool = await getPool();
    const result = await pool.request().query(`
      SELECT pd.*, v.TenVanDeDa, v.DuongDanSlug AS SlugVanDeDa
      FROM PhacDoChamSoc pd
      LEFT JOIN VanDeDa v ON pd.MaVanDeDa = v.MaVanDeDa
      WHERE pd.TrangThaiHienThi = 1
      ORDER BY pd.ViTriHienThi ASC
    `);
    res.status(200).json({ success: true, duLieu: result.recordset });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy danh sách phác đồ.', error: error.message });
  }
};

// 3. LẤY CHI TIẾT 1 PHÁC ĐỒ KÈM CÁC BƯỚC SÁNG/TỐI VÀ SẢN PHẨM THẬT
// GET /api/noi-dung/phac-do/:slug
export const layChiTietPhacDo = async (req, res) => {
  try {
    const { slug } = req.params;
    const pool = await getPool();

    const pdRes = await pool
      .request()
      .input('Slug', sql.VarChar(220), slug)
      .query(`
        SELECT pd.*, v.TenVanDeDa
        FROM PhacDoChamSoc pd
        LEFT JOIN VanDeDa v ON pd.MaVanDeDa = v.MaVanDeDa
        WHERE pd.DuongDanSlug = @Slug AND pd.TrangThaiHienThi = 1
      `);

    if (pdRes.recordset.length === 0) {
      return res.status(404).json({ success: false, message: 'Không tìm thấy phác đồ.' });
    }

    const phacDo = pdRes.recordset[0];
    const buocRes = await pool
      .request()
      .input('MaPhacDo', sql.Int, phacDo.MaPhacDo)
      .query(`
        SELECT b.MaBuoc, b.BuoiSuDung, b.TenBuoc, b.HuongDanBuoc, b.ViTriHienThi,
               sp.MaSanPham, sp.TenSanPham, sp.DuongDanSlug, sp.GiaBan, sp.GiaGoc,
               sp.DungTich, sp.HinhAnhUrl, th.TenThuongHieu
        FROM BuocPhacDo b
        INNER JOIN SanPham sp ON b.MaSanPham = sp.MaSanPham
        INNER JOIN ThuongHieu th ON sp.MaThuongHieu = th.MaThuongHieu
        WHERE b.MaPhacDo = @MaPhacDo AND b.TrangThaiHienThi = 1 AND sp.TrangThaiHienThi = 1
        ORDER BY b.ViTriHienThi ASC
      `);

    res.status(200).json({
      success: true,
      duLieu: { ...phacDo, cacBuoc: buocRes.recordset },
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy chi tiết phác đồ.', error: error.message });
  }
};

// 4. LẤY BỘ CÂU HỎI & ĐÁP ÁN SKIN QUIZ
// GET /api/noi-dung/skin-quiz
export const layCauHoiSkinQuiz = async (req, res) => {
  try {
    const pool = await getPool();
    const [cauHoiRes, dapAnRes] = await Promise.all([
      pool.request().query('SELECT * FROM CauHoiSkinQuiz WHERE TrangThaiHienThi = 1 ORDER BY ViTriHienThi ASC'),
      pool.request().query('SELECT * FROM DapAnSkinQuiz WHERE TrangThaiHienThi = 1 ORDER BY MaCauHoi, ViTriHienThi ASC'),
    ]);

    const boCauHoi = cauHoiRes.recordset.map((ch) => ({
      ...ch,
      cacDapAn: dapAnRes.recordset.filter((da) => da.MaCauHoi === ch.MaCauHoi),
    }));

    res.status(200).json({ success: true, duLieu: boCauHoi });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy bộ câu hỏi Skin Quiz.', error: error.message });
  }
};

// 5. NỘP BÀI SKIN QUIZ -> CHẤM ĐIỂM RA PHÁC ĐỒ PHÙ HỢP NHẤT
// POST /api/noi-dung/skin-quiz/submit
export const nopKetQuaSkinQuiz = async (req, res) => {
  try {
    const { danhSachMaDapAn = [], soDienThoai = null, maNguoiDung = null } = req.body;

    if (!Array.isArray(danhSachMaDapAn) || danhSachMaDapAn.length === 0) {
      return res.status(400).json({ success: false, message: 'Vui lòng chọn ít nhất một đáp án.' });
    }

    const pool = await getPool();
    const ids = danhSachMaDapAn.map((x) => parseInt(x, 10)).filter((x) => !isNaN(x));
    if (ids.length === 0) {
      return res.status(400).json({ success: false, message: 'Danh sách đáp án không hợp lệ.' });
    }

    // Lấy các đáp án khách đã chọn để tính điểm vấn đề da nổi trội nhất
    const daRes = await pool.request().query(`
      SELECT da.MaDapAn, ch.NoiDungCauHoi, da.NoiDungDapAn, da.MaVanDeDaLienKet, da.GiaTriTag
      FROM DapAnSkinQuiz da
      INNER JOIN CauHoiSkinQuiz ch ON da.MaCauHoi = ch.MaCauHoi
      WHERE da.MaDapAn IN (${ids.join(',')})
    `);

    const demVanDeDa = {};
    for (const row of daRes.recordset) {
      if (row.MaVanDeDaLienKet) {
        demVanDeDa[row.MaVanDeDaLienKet] = (demVanDeDa[row.MaVanDeDaLienKet] || 0) + 1;
      }
    }

    // Chọn MaVanDeDa xuất hiện nhiều nhất (nếu không có thì mặc định 1)
    let maVanDeDaChinh = 1;
    let maxDiem = 0;
    for (const [maVdd, diem] of Object.entries(demVanDeDa)) {
      if (diem > maxDiem) {
        maxDiem = diem;
        maVanDeDaChinh = parseInt(maVdd, 10);
      }
    }

    // Tìm phác đồ khớp với MaVanDeDaChinh
    let pdRes = await pool
      .request()
      .input('MaVanDeDa', sql.Int, maVanDeDaChinh)
      .query(`
        SELECT TOP 1 pd.*, v.TenVanDeDa
        FROM PhacDoChamSoc pd
        LEFT JOIN VanDeDa v ON pd.MaVanDeDa = v.MaVanDeDa
        WHERE pd.MaVanDeDa = @MaVanDeDa AND pd.TrangThaiHienThi = 1
        ORDER BY pd.ViTriHienThi ASC
      `);

    if (pdRes.recordset.length === 0) {
      pdRes = await pool.request().query('SELECT TOP 1 * FROM PhacDoChamSoc WHERE TrangThaiHienThi = 1 ORDER BY ViTriHienThi ASC');
    }

    const phacDo = pdRes.recordset[0];
    const buocRes = await pool
      .request()
      .input('MaPhacDo', sql.Int, phacDo.MaPhacDo)
      .query(`
        SELECT b.MaBuoc, b.BuoiSuDung, b.TenBuoc, b.HuongDanBuoc, b.ViTriHienThi,
               sp.MaSanPham, sp.TenSanPham, sp.DuongDanSlug, sp.GiaBan, sp.HinhAnhUrl, th.TenThuongHieu
        FROM BuocPhacDo b
        INNER JOIN SanPham sp ON b.MaSanPham = sp.MaSanPham
        INNER JOIN ThuongHieu th ON sp.MaThuongHieu = th.MaThuongHieu
        WHERE b.MaPhacDo = @MaPhacDo AND b.TrangThaiHienThi = 1
        ORDER BY b.ViTriHienThi ASC
      `);

    const loiKhuyenMacDinh = `Dựa trên các đặc điểm làn da bạn vừa chọn, Derma Shop đề xuất "${phacDo.TenPhacDo}". Hãy duy trì đều đặn theo thứ tự Sáng/Tối và nhấn mở Trợ lý AI ở góc màn hình nếu bạn muốn điều chỉnh theo ngân sách hoặc kiểm tra tương kỵ với sản phẩm đang có ở nhà!`;

    // Lưu lịch sử kết quả Skin Quiz vào SQL Server
    await pool
      .request()
      .input('MaNguoiDung', sql.Int, maNguoiDung || null)
      .input('SoDienThoai', sql.VarChar(20), soDienThoai || null)
      .input('ChiTietTraLoiJson', sql.NVarChar(sql.MAX), JSON.stringify(daRes.recordset))
      .input('MaPhacDoGoiY', sql.Int, phacDo.MaPhacDo)
      .input('LoiKhuyenAI', sql.NVarChar(sql.MAX), loiKhuyenMacDinh)
      .query(`
        INSERT INTO KetQuaSkinQuiz (MaNguoiDung, SoDienThoai, ChiTietTraLoiJson, MaPhacDoGoiY, LoiKhuyenAI)
        VALUES (@MaNguoiDung, @SoDienThoai, @ChiTietTraLoiJson, @MaPhacDoGoiY, @LoiKhuyenAI)
      `);

    res.status(200).json({
      success: true,
      message: 'Đã phân tích làn da và tạo phác đồ riêng cho bạn!',
      duLieu: {
        phacDo: { ...phacDo, cacBuoc: buocRes.recordset },
        loiKhuyen: loiKhuyenMacDinh,
      },
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi xử lý kết quả Skin Quiz.', error: error.message });
  }
};

// 6. LẤY DANH SÁCH BÀI VIẾT BLOG & CHI TIẾT BÀI VIẾT
// GET /api/noi-dung/bai-viet?chuyenMuc=
export const layDanhSachBaiViet = async (req, res) => {
  try {
    const { chuyenMuc = '' } = req.query;
    const pool = await getPool();
    const request = pool.request();
    let where = 'WHERE bv.TrangThaiHienThi = 1';

    if (chuyenMuc.trim()) {
      request.input('ChuyenMuc', sql.NVarChar(100), chuyenMuc.trim());
      where += ' AND bv.ChuyenMuc = @ChuyenMuc';
    }

    const result = await request.query(`
      SELECT bv.MaBaiViet, bv.TieuDe, bv.DuongDanSlug, bv.ChuyenMuc,
             bv.AnhBiaUrl, bv.TomTat, bv.LuotXem, bv.NgayDang, nd.HoTen AS TacGia
      FROM BaiViet bv
      LEFT JOIN NguoiDung nd ON bv.MaTacGia = nd.MaNguoiDung
      ${where}
      ORDER BY bv.ViTriHienThi ASC, bv.NgayDang DESC
    `);

    res.status(200).json({ success: true, duLieu: result.recordset });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy danh sách bài viết.', error: error.message });
  }
};

// GET /api/noi-dung/bai-viet/:slug
export const layChiTietBaiViet = async (req, res) => {
  try {
    const { slug } = req.params;
    const pool = await getPool();

    await pool
      .request()
      .input('Slug', sql.VarChar(260), slug)
      .query('UPDATE BaiViet SET LuotXem = LuotXem + 1 WHERE DuongDanSlug = @Slug');

    const result = await pool
      .request()
      .input('Slug', sql.VarChar(260), slug)
      .query(`
        SELECT bv.*, nd.HoTen AS TacGia
        FROM BaiViet bv
        LEFT JOIN NguoiDung nd ON bv.MaTacGia = nd.MaNguoiDung
        WHERE bv.DuongDanSlug = @Slug AND bv.TrangThaiHienThi = 1
      `);

    if (result.recordset.length === 0) {
      return res.status(404).json({ success: false, message: 'Không tìm thấy bài viết.' });
    }

    res.status(200).json({ success: true, duLieu: result.recordset[0] });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy chi tiết bài viết.', error: error.message });
  }
};

// 7. GỬI FORM LIÊN HỆ: POST /api/noi-dung/lien-he
export const guiLienHe = async (req, res) => {
  try {
    const { hoTen, email, soDienThoai, tieuDe, noiDung } = req.body;
    if (!hoTen || !soDienThoai || !noiDung) {
      return res.status(400).json({ success: false, message: 'Vui lòng nhập Họ tên, Số điện thoại và Nội dung.' });
    }

    const pool = await getPool();
    await pool
      .request()
      .input('HoTen', sql.NVarChar(100), hoTen)
      .input('Email', sql.NVarChar(150), email || null)
      .input('SoDienThoai', sql.VarChar(20), soDienThoai)
      .input('TieuDe', sql.NVarChar(200), tieuDe || null)
      .input('NoiDung', sql.NVarChar(sql.MAX), noiDung)
      .query(`
        INSERT INTO LienHe (HoTen, Email, SoDienThoai, TieuDe, NoiDung)
        VALUES (@HoTen, @Email, @SoDienThoai, @TieuDe, @NoiDung)
      `);

    res.status(201).json({ success: true, message: 'Cảm ơn bạn đã liên hệ! Dược sĩ Derma Shop sẽ phản hồi sớm nhất.' });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi gửi liên hệ.', error: error.message });
  }
};