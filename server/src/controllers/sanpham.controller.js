import { getPool, sql } from '../config/db.js';
import { layCache, luuCache, xoaCacheTheoTienTo } from '../config/redis.js';

// 1. LẤY DANH SÁCH SẢN PHẨM + BỘ LỌC 4 CHIỀU + PHÂN TRANG + REDIS CACHE
// GET /api/san-pham?tuKhoa=&danhMuc=&thuongHieu=&vanDeDa=&thanhPhan=&giaMin=&giaMax=&banChay=&sapXep=&trang=1&gioiHan=12
export const layDanhSachSanPham = async (req, res) => {
  const batDau = Date.now();
  try {
    const {
      tuKhoa = '',
      danhMuc = '',
      thuongHieu = '',
      vanDeDa = '',
      thanhPhan = '',
      giaMin = '',
      giaMax = '',
      banChay = '',
      sapXep = 'vi_tri',
      trang = '1',
      gioiHan = '12',
      baoGomAn = 'false', // Admin truyền true để xem cả sản phẩm đang ẩn
    } = req.query;

    const page = Math.max(1, parseInt(trang, 10) || 1);
    const limit = Math.min(50, Math.max(1, parseInt(gioiHan, 10) || 12));
    const offset = (page - 1) * limit;

    // Tạo khóa Cache duy nhất theo bộ lọc hiện tại
    const cacheKey = `sanpham:list:${JSON.stringify({
      tuKhoa, danhMuc, thuongHieu, vanDeDa, thanhPhan, giaMin, giaMax, banChay, sapXep, page, limit, baoGomAn,
    })}`;

    // Kiểm tra Redis Cache trước (trừ chế độ quản trị xem hàng ẩn)
    if (baoGomAn !== 'true') {
      const duLieuCache = await layCache(cacheKey);
      if (duLieuCache) {
        return res.status(200).json({
          ...duLieuCache,
          nguonDuLieu: 'REDIS_CACHE',
          thoiGianXuLyMs: Date.now() - batDau,
        });
      }
    }

    // Cache MISS -> Truy vấn SQL Server
    const pool = await getPool();
    const request = pool.request();
    const dieuKien = [];

    if (baoGomAn !== 'true') {
      dieuKien.push('sp.TrangThaiHienThi = 1');
    }

    if (tuKhoa.trim()) {
      request.input('TuKhoa', sql.NVarChar(200), `%${tuKhoa.trim()}%`);
      dieuKien.push('(sp.TenSanPham LIKE @TuKhoa OR sp.MoTaNgan LIKE @TuKhoa OR th.TenThuongHieu LIKE @TuKhoa)');
    }

    if (danhMuc.trim()) {
      request.input('DanhMuc', sql.VarChar(120), danhMuc.trim());
      dieuKien.push('dm.DuongDanSlug = @DanhMuc');
    }

    if (thuongHieu.trim()) {
      if (!isNaN(thuongHieu)) {
        request.input('MaThuongHieu', sql.Int, parseInt(thuongHieu, 10));
        dieuKien.push('sp.MaThuongHieu = @MaThuongHieu');
      } else {
        request.input('TenThuongHieu', sql.NVarChar(100), `%${thuongHieu.trim()}%`);
        dieuKien.push('th.TenThuongHieu LIKE @TenThuongHieu');
      }
    }

    if (vanDeDa.trim()) {
      request.input('VanDeDa', sql.VarChar(140), vanDeDa.trim());
      dieuKien.push(`EXISTS (
        SELECT 1 FROM SanPham_VanDeDa spv
        INNER JOIN VanDeDa v ON spv.MaVanDeDa = v.MaVanDeDa
        WHERE spv.MaSanPham = sp.MaSanPham AND v.DuongDanSlug = @VanDeDa
      )`);
    }

    if (thanhPhan.trim()) {
      request.input('ThanhPhan', sql.NVarChar(100), `%${thanhPhan.trim()}%`);
      dieuKien.push(`EXISTS (
        SELECT 1 FROM SanPham_ThanhPhan spt
        INNER JOIN ThanhPhanHoatChat tp ON spt.MaThanhPhan = tp.MaThanhPhan
        WHERE spt.MaSanPham = sp.MaSanPham
          AND (tp.TenThanhPhan LIKE @ThanhPhan OR tp.TenThuongGoi LIKE @ThanhPhan)
      )`);
    }

    if (giaMin !== '' && !isNaN(giaMin)) {
      request.input('GiaMin', sql.Decimal(12, 0), Number(giaMin));
      dieuKien.push('sp.GiaBan >= @GiaMin');
    }

    if (giaMax !== '' && !isNaN(giaMax)) {
      request.input('GiaMax', sql.Decimal(12, 0), Number(giaMax));
      dieuKien.push('sp.GiaBan <= @GiaMax');
    }

    if (banChay === 'true') {
      dieuKien.push('sp.LaBanChay = 1');
    }

    const whereClause = dieuKien.length > 0 ? `WHERE ${dieuKien.join(' AND ')}` : '';

    // Sắp xếp an toàn (chống SQL Injection bằng whitelist)
    let orderByClause = 'ORDER BY sp.ViTriHienThi ASC, sp.MaSanPham ASC';
    if (sapXep === 'gia_tang') orderByClause = 'ORDER BY sp.GiaBan ASC';
    else if (sapXep === 'gia_giam') orderByClause = 'ORDER BY sp.GiaBan DESC';
    else if (sapXep === 'moi_nhat') orderByClause = 'ORDER BY sp.NgayTao DESC';

    request.input('Offset', sql.Int, offset);
    request.input('Limit', sql.Int, limit);

    const sqlQuery = `
      SELECT
        sp.MaSanPham, sp.TenSanPham, sp.DuongDanSlug, sp.GiaBan, sp.GiaGoc,
        sp.SoLuongTon, sp.DungTich, sp.MoTaNgan, sp.HinhAnhUrl,
        sp.LaBanChay, sp.TrangThaiHienThi, sp.ViTriHienThi,
        dm.MaDanhMuc, dm.TenDanhMuc, dm.DuongDanSlug AS SlugDanhMuc,
        th.MaThuongHieu, th.TenThuongHieu,
        ISNULL((SELECT AVG(CAST(dg.SoSao AS FLOAT)) FROM DanhGia dg WHERE dg.MaSanPham = sp.MaSanPham AND dg.TrangThaiHienThi = 1), 0) AS DiemDanhGia,
        (SELECT COUNT(*) FROM DanhGia dg WHERE dg.MaSanPham = sp.MaSanPham AND dg.TrangThaiHienThi = 1) AS SoLuotDanhGia
      FROM SanPham sp
      INNER JOIN DanhMucSanPham dm ON sp.MaDanhMuc = dm.MaDanhMuc
      INNER JOIN ThuongHieu th ON sp.MaThuongHieu = th.MaThuongHieu
      ${whereClause}
      ${orderByClause}
      OFFSET @Offset ROWS FETCH NEXT @Limit ROWS ONLY;

      SELECT COUNT(*) AS TongSo
      FROM SanPham sp
      INNER JOIN DanhMucSanPham dm ON sp.MaDanhMuc = dm.MaDanhMuc
      INNER JOIN ThuongHieu th ON sp.MaThuongHieu = th.MaThuongHieu
      ${whereClause};
    `;

    const result = await request.query(sqlQuery);
    const danhSach = result.recordsets[0];
    const tongSo = result.recordsets[1][0].TongSo;

    const payload = {
      success: true,
      phanTrang: {
        trangHienTai: page,
        gioiHan: limit,
        tongSanPham: tongSo,
        tongSoTrang: Math.ceil(tongSo / limit),
      },
      duLieu: danhSach,
    };

    // Lưu kết quả vào Redis 5 phút
    if (baoGomAn !== 'true') {
      await luuCache(cacheKey, payload, 300);
    }

    res.status(200).json({
      ...payload,
      nguonDuLieu: 'SQL_SERVER',
      thoiGianXuLyMs: Date.now() - batDau,
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: 'Lỗi lấy danh sách sản phẩm.',
      error: error.message,
    });
  }
};

// 2. LẤY CHI TIẾT 1 SẢN PHẨM THEO SLUG (KÈM HOẠT CHẤT, VẤN ĐỀ DA & ĐÁNH GIÁ)
// GET /api/san-pham/:slug
export const layChiTietSanPham = async (req, res) => {
  const batDau = Date.now();
  try {
    const { slug } = req.params;
    const cacheKey = `sanpham:detail:${slug}`;

    const duLieuCache = await layCache(cacheKey);
    if (duLieuCache) {
      return res.status(200).json({
        ...duLieuCache,
        nguonDuLieu: 'REDIS_CACHE',
        thoiGianXuLyMs: Date.now() - batDau,
      });
    }

    const pool = await getPool();
    const spResult = await pool
      .request()
      .input('Slug', sql.VarChar(220), slug)
      .query(`
        SELECT sp.*, dm.TenDanhMuc, dm.DuongDanSlug AS SlugDanhMuc,
               th.TenThuongHieu, th.QuocGia, th.LogoUrl
        FROM SanPham sp
        INNER JOIN DanhMucSanPham dm ON sp.MaDanhMuc = dm.MaDanhMuc
        INNER JOIN ThuongHieu th ON sp.MaThuongHieu = th.MaThuongHieu
        WHERE sp.DuongDanSlug = @Slug AND sp.TrangThaiHienThi = 1
      `);

    if (spResult.recordset.length === 0) {
      return res.status(404).json({ success: false, message: 'Không tìm thấy sản phẩm.' });
    }

    const sanPham = spResult.recordset[0];
    const maSanPham = sanPham.MaSanPham;

    // Truy vấn song song Thành phần, Vấn đề da và Đánh giá
    const [tpRes, vddRes, dgRes] = await Promise.all([
      pool.request().input('MaSanPham', sql.Int, maSanPham).query(`
        SELECT tp.MaThanhPhan, tp.TenThanhPhan, tp.TenThuongGoi, spt.NongDo, tp.CongDung, tp.CanhBaoTuongKy
        FROM SanPham_ThanhPhan spt
        INNER JOIN ThanhPhanHoatChat tp ON spt.MaThanhPhan = tp.MaThanhPhan
        WHERE spt.MaSanPham = @MaSanPham AND tp.TrangThaiHienThi = 1
      `),
      pool.request().input('MaSanPham', sql.Int, maSanPham).query(`
        SELECT v.MaVanDeDa, v.TenVanDeDa, v.DuongDanSlug
        FROM SanPham_VanDeDa spv
        INNER JOIN VanDeDa v ON spv.MaVanDeDa = v.MaVanDeDa
        WHERE spv.MaSanPham = @MaSanPham AND v.TrangThaiHienThi = 1
      `),
      pool.request().input('MaSanPham', sql.Int, maSanPham).query(`
        SELECT dg.MaDanhGia, dg.SoSao, dg.BinhLuan, dg.NgayDanhGia, nd.HoTen, nd.LoaiDa
        FROM DanhGia dg
        INNER JOIN NguoiDung nd ON dg.MaNguoiDung = nd.MaNguoiDung
        WHERE dg.MaSanPham = @MaSanPham AND dg.TrangThaiHienThi = 1
        ORDER BY dg.NgayDanhGia DESC
      `),
    ]);

    const payload = {
      success: true,
      duLieu: {
        ...sanPham,
        thanhPhanChinh: tpRes.recordset,
        vanDeDaPhuHop: vddRes.recordset,
        danhGia: dgRes.recordset,
      },
    };

    await luuCache(cacheKey, payload, 300);

    res.status(200).json({
      ...payload,
      nguonDuLieu: 'SQL_SERVER',
      thoiGianXuLyMs: Date.now() - batDau,
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy chi tiết sản phẩm.', error: error.message });
  }
};

// 3. QUẢN TRỊ: THÊM SẢN PHẨM MỚI (Tự động xóa Cache Redis)
export const taoSanPham = async (req, res) => {
  try {
    const {
      maDanhMuc, maThuongHieu, tenSanPham, duongDanSlug, giaBan, giaGoc,
      soLuongTon, dungTich, moTaNgan, huongDanSuDung, bangThanhPhanDayDu,
      hinhAnhUrl, laBanChay = 0, trangThaiHienThi = 1, viTriHienThi = 0,
    } = req.body;

    const pool = await getPool();
    const result = await pool
      .request()
      .input('MaDanhMuc', sql.Int, maDanhMuc)
      .input('MaThuongHieu', sql.Int, maThuongHieu)
      .input('TenSanPham', sql.NVarChar(200), tenSanPham)
      .input('DuongDanSlug', sql.VarChar(220), duongDanSlug)
      .input('GiaBan', sql.Decimal(12, 0), giaBan)
      .input('GiaGoc', sql.Decimal(12, 0), giaGoc || null)
      .input('SoLuongTon', sql.Int, soLuongTon || 0)
      .input('DungTich', sql.NVarChar(50), dungTich || null)
      .input('MoTaNgan', sql.NVarChar(500), moTaNgan || null)
      .input('HuongDanSuDung', sql.NVarChar(sql.MAX), huongDanSuDung || null)
      .input('BangThanhPhanDayDu', sql.NVarChar(sql.MAX), bangThanhPhanDayDu || null)
      .input('HinhAnhUrl', sql.NVarChar(500), hinhAnhUrl || null)
      .input('LaBanChay', sql.Bit, laBanChay ? 1 : 0)
      .input('TrangThaiHienThi', sql.Bit, trangThaiHienThi ? 1 : 0)
      .input('ViTriHienThi', sql.Int, viTriHienThi)
      .query(`
        INSERT INTO SanPham (
          MaDanhMuc, MaThuongHieu, TenSanPham, DuongDanSlug, GiaBan, GiaGoc,
          SoLuongTon, DungTich, MoTaNgan, HuongDanSuDung, BangThanhPhanDayDu,
          HinhAnhUrl, LaBanChay, TrangThaiHienThi, ViTriHienThi
        )
        OUTPUT INSERTED.*
        VALUES (
          @MaDanhMuc, @MaThuongHieu, @TenSanPham, @DuongDanSlug, @GiaBan, @GiaGoc,
          @SoLuongTon, @DungTich, @MoTaNgan, @HuongDanSuDung, @BangThanhPhanDayDu,
          @HinhAnhUrl, @LaBanChay, @TrangThaiHienThi, @ViTriHienThi
        )
      `);

    // Xóa cache cũ để trang khách thấy ngay sản phẩm mới
    await xoaCacheTheoTienTo('sanpham:');

    res.status(201).json({
      success: true,
      message: 'Thêm sản phẩm thành công và đã làm mới Redis Cache!',
      duLieu: result.recordset[0],
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi thêm sản phẩm.', error: error.message });
  }
};

// 4. QUẢN TRỊ: CẬP NHẬT SẢN PHẨM (Giá, tồn kho, Trạng thái hiển thị, Vị trí hiển thị)
export const capNhatSanPham = async (req, res) => {
  try {
    const { id } = req.params;
    const {
      tenSanPham, giaBan, giaGoc, soLuongTon, dungTich, moTaNgan,
      huongDanSuDung, hinhAnhUrl, laBanChay, trangThaiHienThi, viTriHienThi,
    } = req.body;

    const pool = await getPool();
    const result = await pool
      .request()
      .input('MaSanPham', sql.Int, parseInt(id, 10))
      .input('TenSanPham', sql.NVarChar(200), tenSanPham ?? null)
      .input('GiaBan', sql.Decimal(12, 0), giaBan ?? null)
      .input('GiaGoc', sql.Decimal(12, 0), giaGoc ?? null)
      .input('SoLuongTon', sql.Int, soLuongTon ?? null)
      .input('DungTich', sql.NVarChar(50), dungTich ?? null)
      .input('MoTaNgan', sql.NVarChar(500), moTaNgan ?? null)
      .input('HuongDanSuDung', sql.NVarChar(sql.MAX), huongDanSuDung ?? null)
      .input('HinhAnhUrl', sql.NVarChar(500), hinhAnhUrl ?? null)
      .input('LaBanChay', sql.Bit, laBanChay !== undefined ? (laBanChay ? 1 : 0) : null)
      .input('TrangThaiHienThi', sql.Bit, trangThaiHienThi !== undefined ? (trangThaiHienThi ? 1 : 0) : null)
      .input('ViTriHienThi', sql.Int, viTriHienThi ?? null)
      .query(`
        UPDATE SanPham
        SET TenSanPham       = COALESCE(@TenSanPham, TenSanPham),
            GiaBan           = COALESCE(@GiaBan, GiaBan),
            GiaGoc           = COALESCE(@GiaGoc, GiaGoc),
            SoLuongTon       = COALESCE(@SoLuongTon, SoLuongTon),
            DungTich         = COALESCE(@DungTich, DungTich),
            MoTaNgan         = COALESCE(@MoTaNgan, MoTaNgan),
            HuongDanSuDung   = COALESCE(@HuongDanSuDung, HuongDanSuDung),
            HinhAnhUrl       = COALESCE(@HinhAnhUrl, HinhAnhUrl),
            LaBanChay        = COALESCE(@LaBanChay, LaBanChay),
            TrangThaiHienThi = COALESCE(@TrangThaiHienThi, TrangThaiHienThi),
            ViTriHienThi     = COALESCE(@ViTriHienThi, ViTriHienThi),
            NgayCapNhat      = GETDATE()
        OUTPUT INSERTED.*
        WHERE MaSanPham = @MaSanPham
      `);

    if (result.recordset.length === 0) {
      return res.status(404).json({ success: false, message: 'Không tìm thấy sản phẩm cần sửa.' });
    }

    await xoaCacheTheoTienTo('sanpham:');

    res.status(200).json({
      success: true,
      message: 'Cập nhật sản phẩm thành công và đã xóa Cache Redis cũ!',
      duLieu: result.recordset[0],
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi cập nhật sản phẩm.', error: error.message });
  }
};

// 5. QUẢN TRỊ: ẨN / XÓA MỀM SẢN PHẨM (Tránh lỗi khóa ngoại nếu SP đã có trong đơn hàng cũ)
export const xoaSanPham = async (req, res) => {
  try {
    const { id } = req.params;
    const pool = await getPool();
    await pool
      .request()
      .input('MaSanPham', sql.Int, parseInt(id, 10))
      .query('UPDATE SanPham SET TrangThaiHienThi = 0, NgayCapNhat = GETDATE() WHERE MaSanPham = @MaSanPham');

    await xoaCacheTheoTienTo('sanpham:');

    res.status(200).json({
      success: true,
      message: 'Đã ẩn sản phẩm khỏi cửa hàng và làm mới Redis Cache.',
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi ẩn sản phẩm.', error: error.message });
  }
};