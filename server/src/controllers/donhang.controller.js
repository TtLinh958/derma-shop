import { getPool, sql } from '../config/db.js';
import { xoaCacheTheoTienTo } from '../config/redis.js';

// 1. KIỂM TRA MÃ GIẢM GIÁ (VOUCHER): POST /api/don-hang/kiem-tra-voucher
export const kiemTraVoucher = async (req, res) => {
  try {
    const { maCode, tongTienHang } = req.body;
    if (!maCode || !tongTienHang) {
      return res.status(400).json({ success: false, message: 'Thiếu mã giảm giá hoặc tổng tiền hàng.' });
    }

    const pool = await getPool();
    const result = await pool
      .request()
      .input('MaCode', sql.VarChar(50), maCode.trim().toUpperCase())
      .query('SELECT * FROM MaGiamGia WHERE MaCode = @MaCode');

    if (result.recordset.length === 0) {
      return res.status(404).json({ success: false, message: 'Mã giảm giá không tồn tại.' });
    }

    const v = result.recordset[0];
    if (!v.TrangThaiHienThi) {
      return res.status(400).json({ success: false, message: 'Mã giảm giá này đã ngừng áp dụng.' });
    }
    if (new Date(v.NgayHetHan) < new Date()) {
      return res.status(400).json({ success: false, message: 'Mã giảm giá này đã hết hạn sử dụng.' });
    }
    if (v.SoLuotDaDung >= v.SoLuotToiDa) {
      return res.status(400).json({ success: false, message: 'Mã giảm giá này đã hết lượt sử dụng.' });
    }
    if (Number(tongTienHang) < Number(v.DonToiThieu)) {
      return res.status(400).json({
        success: false,
        message: `Mã ${v.MaCode} chỉ áp dụng cho đơn hàng từ ${Number(v.DonToiThieu).toLocaleString('vi-VN')}đ trở lên.`,
      });
    }

    const tienGiam =
      v.LoaiGiam === 'PHAN_TRAM'
        ? Math.round((Number(tongTienHang) * Number(v.GiaTriGiam)) / 100)
        : Math.min(Number(v.GiaTriGiam), Number(tongTienHang));

    res.status(200).json({
      success: true,
      message: `Áp dụng mã ${v.MaCode} thành công!`,
      duLieu: {
        maGiamGiaId: v.MaGiamGiaId,
        maCode: v.MaCode,
        loaiGiam: v.LoaiGiam,
        giaTriGiam: v.GiaTriGiam,
        tienGiamGia: tienGiam,
        thanhTienDuKien: Math.max(0, Number(tongTienHang) - tienGiam),
      },
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi kiểm tra mã giảm giá.', error: error.message });
  }
};

// 2. ĐẶT HÀNG MỚI (ACID TRANSACTION TRỪ TỒN KHO AN TOÀN): POST /api/don-hang
export const taoDonHang = async (req, res) => {
  const {
    sanPhamDat = [], // [{ maSanPham: 1, soLuong: 2 }, ...]
    maCodeGiamGia = null,
    phuongThucThanhToan = 'COD',
    tenNguoiNhan,
    soDienThoaiNhan,
    diaChiGiaoHang,
    ghiChu = null,
  } = req.body;

  if (!Array.isArray(sanPhamDat) || sanPhamDat.length === 0) {
    return res.status(400).json({ success: false, message: 'Giỏ hàng đang trống.' });
  }
  if (!tenNguoiNhan || !soDienThoaiNhan || !diaChiGiaoHang) {
    return res.status(400).json({ success: false, message: 'Vui lòng điền đủ tên, số điện thoại và địa chỉ giao hàng.' });
  }

  const pool = await getPool();
  const transaction = new sql.Transaction(pool);

  try {
    // Bắt đầu Transaction (toàn bộ bước dưới đây hoặc thành công hết, hoặc rollback hết)
    await transaction.begin();

    let tongTienHang = 0;
    const danhSachHopLe = [];

    // Bước A: Kiểm tra tồn kho & lấy giá thật từng sản phẩm từ SQL Server
    for (const item of sanPhamDat) {
      const maSP = parseInt(item.maSanPham, 10);
      const soLuong = parseInt(item.soLuong, 10);

      if (isNaN(maSP) || isNaN(soLuong) || soLuong <= 0) {
        throw new Error('Dữ liệu sản phẩm hoặc số lượng không hợp lệ.');
      }

      const spRes = await new sql.Request(transaction)
        .input('MaSanPham', sql.Int, maSP)
        .query('SELECT MaSanPham, TenSanPham, GiaBan, SoLuongTon, TrangThaiHienThi FROM SanPham WHERE MaSanPham = @MaSanPham');

      if (spRes.recordset.length === 0 || !spRes.recordset[0].TrangThaiHienThi) {
        throw new Error(`Sản phẩm mã #${maSP} không tồn tại hoặc đã ngừng kinh doanh.`);
      }

      const sp = spRes.recordset[0];
      if (sp.SoLuongTon < soLuong) {
        throw new Error(`Sản phẩm "${sp.TenSanPham}" chỉ còn ${sp.SoLuongTon} món trong kho (bạn đặt ${soLuong}).`);
      }

      tongTienHang += Number(sp.GiaBan) * soLuong;
      danhSachHopLe.push({ maSanPham: sp.MaSanPham, soLuong, donGia: Number(sp.GiaBan) });
    }

    // Bước B: Xử lý mã giảm giá (nếu khách có nhập)
    let maGiamGiaId = null;
    let tienGiamGia = 0;

    if (maCodeGiamGia && maCodeGiamGia.trim()) {
      const vRes = await new sql.Request(transaction)
        .input('MaCode', sql.VarChar(50), maCodeGiamGia.trim().toUpperCase())
        .query('SELECT * FROM MaGiamGia WHERE MaCode = @MaCode');

      if (vRes.recordset.length === 0) throw new Error('Mã giảm giá không tồn tại.');
      const v = vRes.recordset[0];

      if (!v.TrangThaiHienThi || new Date(v.NgayHetHan) < new Date() || v.SoLuotDaDung >= v.SoLuotToiDa) {
        throw new Error('Mã giảm giá đã hết hạn hoặc hết lượt sử dụng.');
      }
      if (tongTienHang < Number(v.DonToiThieu)) {
        throw new Error(`Đơn hàng chưa đạt mức tối thiểu ${Number(v.DonToiThieu).toLocaleString('vi-VN')}đ cho mã ${v.MaCode}.`);
      }

      maGiamGiaId = v.MaGiamGiaId;
      tienGiamGia =
        v.LoaiGiam === 'PHAN_TRAM'
          ? Math.round((tongTienHang * Number(v.GiaTriGiam)) / 100)
          : Math.min(Number(v.GiaTriGiam), tongTienHang);

      // Tăng số lượt đã dùng của Voucher
      await new sql.Request(transaction)
        .input('MaGiamGiaId', sql.Int, maGiamGiaId)
        .query('UPDATE MaGiamGia SET SoLuotDaDung = SoLuotDaDung + 1 WHERE MaGiamGiaId = @MaGiamGiaId');
    }

    const thanhTien = Math.max(0, tongTienHang - tienGiamGia);
    const now = new Date();
    const ngayStr = `${now.getFullYear()}${String(now.getMonth() + 1).padStart(2, '0')}${String(now.getDate()).padStart(2, '0')}`;
    const maCodeDonHang = `DS-${ngayStr}-${Math.floor(1000 + Math.random() * 9000)}`;

    // Bước C: Tạo bản ghi DonHang
    const donHangRes = await new sql.Request(transaction)
      .input('MaCodeDonHang', sql.VarChar(30), maCodeDonHang)
      .input('MaNguoiDung', sql.Int, req.nguoiDung.maNguoiDung)
      .input('MaGiamGiaId', sql.Int, maGiamGiaId)
      .input('TongTienHang', sql.Decimal(12, 0), tongTienHang)
      .input('TienGiamGia', sql.Decimal(12, 0), tienGiamGia)
      .input('ThanhTien', sql.Decimal(12, 0), thanhTien)
      .input('PhuongThucThanhToan', sql.VarChar(30), phuongThucThanhToan === 'CHUYEN_KHOAN' ? 'CHUYEN_KHOAN' : 'COD')
      .input('TenNguoiNhan', sql.NVarChar(100), tenNguoiNhan.trim())
      .input('SoDienThoaiNhan', sql.VarChar(20), soDienThoaiNhan.trim())
      .input('DiaChiGiaoHang', sql.NVarChar(300), diaChiGiaoHang.trim())
      .input('GhiChu', sql.NVarChar(300), ghiChu || null)
      .query(`
        INSERT INTO DonHang (
          MaCodeDonHang, MaNguoiDung, MaGiamGiaId, TongTienHang, TienGiamGia, ThanhTien,
          TrangThaiDonHang, PhuongThucThanhToan, TrangThaiThanhToan,
          TenNguoiNhan, SoDienThoaiNhan, DiaChiGiaoHang, GhiChu
        )
        OUTPUT INSERTED.*
        VALUES (
          @MaCodeDonHang, @MaNguoiDung, @MaGiamGiaId, @TongTienHang, @TienGiamGia, @ThanhTien,
          'CHO_XAC_NHAN', @PhuongThucThanhToan, 'CHUA_THANH_TOAN',
          @TenNguoiNhan, @SoDienThoaiNhan, @DiaChiGiaoHang, @GhiChu
        )
      `);

    const donHangMoi = donHangRes.recordset[0];

    // Bước D: Lưu từng dòng ChiTietDonHang & Trừ tồn kho an toàn (chống bán âm)
    for (const sp of danhSachHopLe) {
      await new sql.Request(transaction)
        .input('MaDonHang', sql.Int, donHangMoi.MaDonHang)
        .input('MaSanPham', sql.Int, sp.maSanPham)
        .input('SoLuong', sql.Int, sp.soLuong)
        .input('DonGiaLucMua', sql.Decimal(12, 0), sp.donGia)
        .query(`
          INSERT INTO ChiTietDonHang (MaDonHang, MaSanPham, SoLuong, DonGiaLucMua)
          VALUES (@MaDonHang, @MaSanPham, @SoLuong, @DonGiaLucMua)
        `);

      const truKhoRes = await new sql.Request(transaction)
        .input('MaSanPham', sql.Int, sp.maSanPham)
        .input('SoLuong', sql.Int, sp.soLuong)
        .query(`
          UPDATE SanPham
          SET SoLuongTon = SoLuongTon - @SoLuong, NgayCapNhat = GETDATE()
          WHERE MaSanPham = @MaSanPham AND SoLuongTon >= @SoLuong
        `);

      if (truKhoRes.rowsAffected[0] === 0) {
        throw new Error(`Sản phẩm mã #${sp.maSanPham} vừa hết hàng trong lúc thanh toán. Vui lòng thử lại.`);
      }
    }

    // Xác nhận hoàn tất giao dịch
    await transaction.commit();

    // Xóa cache sản phẩm trên Redis vì số lượng tồn kho đã thay đổi
    await xoaCacheTheoTienTo('sanpham:');

    res.status(201).json({
      success: true,
      message: 'Đặt hàng thành công! Cảm ơn bạn đã tin tưởng Derma Shop.',
      duLieu: donHangMoi,
    });
  } catch (error) {
    // Có bất kỳ lỗi nào -> Hoàn tác toàn bộ giao dịch!
    try {
      await transaction.rollback();
    } catch {}
    res.status(400).json({
      success: false,
      message: error.message || 'Không thể tạo đơn hàng.',
    });
  }
};

// 3. LỊCH SỬ ĐƠN HÀNG CỦA KHÁCH ĐANG ĐĂNG NHẬP: GET /api/don-hang/cua-toi
export const layDonHangCuaToi = async (req, res) => {
  try {
    const pool = await getPool();
    const dhRes = await pool
      .request()
      .input('MaNguoiDung', sql.Int, req.nguoiDung.maNguoiDung)
      .query(`
        SELECT * FROM DonHang
        WHERE MaNguoiDung = @MaNguoiDung
        ORDER BY NgayDatHang DESC
      `);

    const donHangs = dhRes.recordset;
    if (donHangs.length === 0) {
      return res.status(200).json({ success: true, duLieu: [] });
    }

    const ids = donHangs.map((d) => d.MaDonHang).join(',');
    const ctRes = await pool.request().query(`
      SELECT ct.*, sp.TenSanPham, sp.DuongDanSlug, sp.HinhAnhUrl
      FROM ChiTietDonHang ct
      INNER JOIN SanPham sp ON ct.MaSanPham = sp.MaSanPham
      WHERE ct.MaDonHang IN (${ids})
    `);

    const ketQua = donHangs.map((dh) => ({
      ...dh,
      chiTiet: ctRes.recordset.filter((ct) => ct.MaDonHang === dh.MaDonHang),
    }));

    res.status(200).json({ success: true, duLieu: ketQua });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy lịch sử đơn hàng.', error: error.message });
  }
};

// 4. KHÁCH HÀNG GỬI ĐÁNH GIÁ SẢN PHẨM: POST /api/don-hang/danh-gia
export const guiDanhGia = async (req, res) => {
  try {
    const { maSanPham, soSao, binhLuan } = req.body;
    if (!maSanPham || !soSao || soSao < 1 || soSao > 5) {
      return res.status(400).json({ success: false, message: 'Vui lòng chọn số sao từ 1 đến 5.' });
    }

    const pool = await getPool();
    await pool
      .request()
      .input('MaSanPham', sql.Int, parseInt(maSanPham, 10))
      .input('MaNguoiDung', sql.Int, req.nguoiDung.maNguoiDung)
      .input('SoSao', sql.Int, parseInt(soSao, 10))
      .input('BinhLuan', sql.NVarChar(1000), binhLuan || null)
      .query(`
        INSERT INTO DanhGia (MaSanPham, MaNguoiDung, SoSao, BinhLuan, TrangThaiHienThi)
        VALUES (@MaSanPham, @MaNguoiDung, @SoSao, @BinhLuan, 1)
      `);

    await xoaCacheTheoTienTo('sanpham:');
    res.status(201).json({ success: true, message: 'Cảm ơn bạn đã gửi đánh giá sản phẩm!' });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi gửi đánh giá.', error: error.message });
  }
};

// 5. QUẢN TRỊ: XEM TẤT CẢ ĐƠN HÀNG: GET /api/don-hang/admin/tat-ca
export const layTatCaDonHangAdmin = async (req, res) => {
  try {
    const { trangThai = '' } = req.query;
    const pool = await getPool();
    const request = pool.request();
    let where = '';

    if (trangThai.trim()) {
      request.input('TrangThai', sql.VarChar(30), trangThai.trim());
      where = 'WHERE dh.TrangThaiDonHang = @TrangThai';
    }

    const result = await request.query(`
      SELECT dh.*, nd.HoTen AS TenTaiKhoan, nd.Email AS EmailTaiKhoan
      FROM DonHang dh
      INNER JOIN NguoiDung nd ON dh.MaNguoiDung = nd.MaNguoiDung
      ${where}
      ORDER BY dh.NgayDatHang DESC
    `);

    res.status(200).json({ success: true, duLieu: result.recordset });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy danh sách đơn hàng quản trị.', error: error.message });
  }
};

// 6. QUẢN TRỊ: CẬP NHẬT TRẠNG THÁI ĐƠN HÀNG (Tự hoàn kho Transaction nếu Hủy đơn)
// PUT /api/don-hang/admin/:id/trang-thai
export const capNhatTrangThaiDonHang = async (req, res) => {
  const { id } = req.params;
  const { trangThaiDonHang, trangThaiThanhToan } = req.body;
  const trangThaiHopLe = ['CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DANG_GIAO', 'HOAN_THANH', 'DA_HUY'];

  if (!trangThaiHopLe.includes(trangThaiDonHang)) {
    return res.status(400).json({ success: false, message: 'Trạng thái đơn hàng không hợp lệ.' });
  }

  const pool = await getPool();
  const transaction = new sql.Transaction(pool);

  try {
    await transaction.begin();

    const dhRes = await new sql.Request(transaction)
      .input('MaDonHang', sql.Int, parseInt(id, 10))
      .query('SELECT MaDonHang, TrangThaiDonHang, TrangThaiThanhToan FROM DonHang WHERE MaDonHang = @MaDonHang');

    if (dhRes.recordset.length === 0) {
      throw new Error('Không tìm thấy đơn hàng.');
    }

    const donCu = dhRes.recordset[0];
    if (donCu.TrangThaiDonHang === 'DA_HUY') {
      throw new Error('Đơn hàng đã hủy trước đó, không thể cập nhật lại.');
    }

    // Nếu chuyển sang DA_HUY -> Hoàn trả lại số lượng tồn kho cho từng sản phẩm
    if (trangThaiDonHang === 'DA_HUY') {
      const ctRes = await new sql.Request(transaction)
        .input('MaDonHang', sql.Int, donCu.MaDonHang)
        .query('SELECT MaSanPham, SoLuong FROM ChiTietDonHang WHERE MaDonHang = @MaDonHang');

      for (const item of ctRes.recordset) {
        await new sql.Request(transaction)
          .input('MaSanPham', sql.Int, item.MaSanPham)
          .input('SoLuong', sql.Int, item.SoLuong)
          .query('UPDATE SanPham SET SoLuongTon = SoLuongTon + @SoLuong WHERE MaSanPham = @MaSanPham');
      }
    }

    const ttThanhToanMoi =
      trangThaiThanhToan || (trangThaiDonHang === 'HOAN_THANH' ? 'DA_THANH_TOAN' : donCu.TrangThaiThanhToan);

    await new sql.Request(transaction)
      .input('MaDonHang', sql.Int, donCu.MaDonHang)
      .input('TrangThaiDonHang', sql.VarChar(30), trangThaiDonHang)
      .input('TrangThaiThanhToan', sql.VarChar(30), ttThanhToanMoi)
      .query(`
        UPDATE DonHang
        SET TrangThaiDonHang = @TrangThaiDonHang,
            TrangThaiThanhToan = @TrangThaiThanhToan
        WHERE MaDonHang = @MaDonHang
      `);

    await transaction.commit();
    if (trangThaiDonHang === 'DA_HUY') {
      await xoaCacheTheoTienTo('sanpham:');
    }

    res.status(200).json({
      success: true,
      message:
        trangThaiDonHang === 'DA_HUY'
          ? 'Đã hủy đơn hàng và hoàn lại tồn kho tự động!'
          : `Đã cập nhật trạng thái đơn sang ${trangThaiDonHang}.`,
    });
  } catch (error) {
    try {
      await transaction.rollback();
    } catch {}
    res.status(400).json({ success: false, message: error.message });
  }
};

// 7. QUẢN TRỊ: THỐNG KÊ DASHBOARD (Doanh thu theo tháng, Top SP bán chạy, Cảnh báo tồn kho)
// GET /api/don-hang/admin/thong-ke
export const layThongKeAdmin = async (req, res) => {
  try {
    const pool = await getPool();
    const [tongQuan, doanhThuThang, topSanPham, sapHetHang] = await Promise.all([
      pool.request().query(`
        SELECT
          ISNULL((SELECT SUM(ThanhTien) FROM DonHang WHERE TrangThaiDonHang = 'HOAN_THANH'), 0) AS TongDoanhThu,
          (SELECT COUNT(*) FROM DonHang)                                                        AS TongDonHang,
          (SELECT COUNT(*) FROM DonHang WHERE TrangThaiDonHang = 'CHO_XAC_NHAN')                AS DonChoXacNhan,
          (SELECT COUNT(*) FROM NguoiDung WHERE VaiTro = 'KHACH_HANG')                          AS TongKhachHang,
          (SELECT COUNT(*) FROM SanPham WHERE TrangThaiHienThi = 1)                             AS TongSanPham,
          (SELECT COUNT(*) FROM KetQuaSkinQuiz)                                                 AS LuotLamSkinQuiz
      `),
      pool.request().query(`
        SELECT CONVERT(VARCHAR(7), NgayDatHang, 120) AS Thang,
               SUM(ThanhTien) AS DoanhThu,
               COUNT(*) AS SoDon
        FROM DonHang
        WHERE TrangThaiDonHang <> 'DA_HUY'
        GROUP BY CONVERT(VARCHAR(7), NgayDatHang, 120)
        ORDER BY Thang ASC
      `),
      pool.request().query(`
        SELECT TOP 5 sp.MaSanPham, sp.TenSanPham, th.TenThuongHieu,
               SUM(ct.SoLuong) AS TongDaBan,
               SUM(ct.SoLuong * ct.DonGiaLucMua) AS DoanhThuSanPham
        FROM ChiTietDonHang ct
        INNER JOIN DonHang dh ON ct.MaDonHang = dh.MaDonHang
        INNER JOIN SanPham sp ON ct.MaSanPham = sp.MaSanPham
        INNER JOIN ThuongHieu th ON sp.MaThuongHieu = th.MaThuongHieu
        WHERE dh.TrangThaiDonHang <> 'DA_HUY'
        GROUP BY sp.MaSanPham, sp.TenSanPham, th.TenThuongHieu
        ORDER BY TongDaBan DESC, DoanhThuSanPham DESC
      `),
      pool.request().query(`
        SELECT TOP 5 MaSanPham, TenSanPham, SoLuongTon, GiaBan
        FROM SanPham
        WHERE TrangThaiHienThi = 1
        ORDER BY SoLuongTon ASC
      `),
    ]);

    res.status(200).json({
      success: true,
      duLieu: {
        tongQuan: tongQuan.recordset[0],
        doanhThuTheoThang: doanhThuThang.recordset,
        topSanPhamBanChay: topSanPham.recordset,
        sanPhamSapHetHang: sapHetHang.recordset,
      },
    });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy thống kê quản trị.', error: error.message });
  }
};