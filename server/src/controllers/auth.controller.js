import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';
import { getPool, sql } from '../config/db.js';

// Hàm phụ tạo JWT Token hạn 7 ngày
const taoToken = (nguoiDung) => {
  return jwt.sign(
    {
      maNguoiDung: nguoiDung.MaNguoiDung,
      email: nguoiDung.Email,
      vaiTro: nguoiDung.VaiTro,
    },
    process.env.JWT_SECRET,
    { expiresIn: '7d' }
  );
};

// 1. ĐĂNG KÝ TÀI KHOẢN MỚI: POST /api/auth/register
export const dangKy = async (req, res) => {
  try {
    const { hoTen, email, matKhau, soDienThoai, loaiDa, vanDeDaHienTai } = req.body;

    if (!hoTen || !email || !matKhau) {
      return res.status(400).json({
        success: false,
        message: 'Vui lòng nhập đầy đủ Họ tên, Email và Mật khẩu.',
      });
    }

    if (matKhau.length < 6) {
      return res.status(400).json({
        success: false,
        message: 'Mật khẩu phải có ít nhất 6 ký tự.',
      });
    }

    const pool = await getPool();

    // Kiểm tra Email đã tồn tại chưa (dùng .input() để chống SQL Injection)
    const checkEmail = await pool
      .request()
      .input('Email', sql.NVarChar(150), email.trim().toLowerCase())
      .query('SELECT MaNguoiDung FROM NguoiDung WHERE Email = @Email');

    if (checkEmail.recordset.length > 0) {
      return res.status(409).json({
        success: false,
        message: 'Email này đã được đăng ký. Vui lòng dùng email khác hoặc đăng nhập.',
      });
    }

    // Mã hóa mật khẩu 1 chiều bằng bcrypt (salt = 10)
    const matKhauMaHoa = await bcrypt.hash(matKhau, 10);

    // Thêm người dùng mới vào SQL Server và lấy lại dòng vừa tạo
    const insertResult = await pool
      .request()
      .input('HoTen', sql.NVarChar(100), hoTen.trim())
      .input('Email', sql.NVarChar(150), email.trim().toLowerCase())
      .input('MatKhauMaHoa', sql.NVarChar(255), matKhauMaHoa)
      .input('SoDienThoai', sql.VarChar(20), soDienThoai || null)
      .input('LoaiDa', sql.NVarChar(50), loaiDa || null)
      .input('VanDeDaHienTai', sql.NVarChar(250), vanDeDaHienTai || null)
      .query(`
        INSERT INTO NguoiDung (HoTen, Email, MatKhauMaHoa, SoDienThoai, VaiTro, LoaiDa, VanDeDaHienTai)
        OUTPUT INSERTED.MaNguoiDung, INSERTED.HoTen, INSERTED.Email, INSERTED.SoDienThoai,
               INSERTED.VaiTro, INSERTED.LoaiDa, INSERTED.VanDeDaHienTai
        VALUES (@HoTen, @Email, @MatKhauMaHoa, @SoDienThoai, 'KHACH_HANG', @LoaiDa, @VanDeDaHienTai)
      `);

    const nguoiDungMoi = insertResult.recordset[0];
    const token = taoToken(nguoiDungMoi);

    res.status(201).json({
      success: true,
      message: 'Đăng ký tài khoản Derma Shop thành công!',
      token,
      nguoiDung: nguoiDungMoi,
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: 'Lỗi hệ thống khi đăng ký tài khoản.',
      error: error.message,
    });
  }
};

// 2. ĐĂNG NHẬP: POST /api/auth/login
export const dangNhap = async (req, res) => {
  try {
    const { email, matKhau } = req.body;

    if (!email || !matKhau) {
      return res.status(400).json({
        success: false,
        message: 'Vui lòng nhập Email và Mật khẩu.',
      });
    }

    const pool = await getPool();
    const result = await pool
      .request()
      .input('Email', sql.NVarChar(150), email.trim().toLowerCase())
      .query(`
        SELECT MaNguoiDung, HoTen, Email, MatKhauMaHoa, SoDienThoai, DiaChi,
               VaiTro, LoaiDa, VanDeDaHienTai, TrangThaiHoatDong
        FROM NguoiDung
        WHERE Email = @Email
      `);

    if (result.recordset.length === 0) {
      return res.status(401).json({
        success: false,
        message: 'Email hoặc mật khẩu không chính xác.',
      });
    }

    const nguoiDung = result.recordset[0];

    if (!nguoiDung.TrangThaiHoatDong) {
      return res.status(403).json({
        success: false,
        message: 'Tài khoản này đã bị tạm khóa. Vui lòng liên hệ quản trị viên.',
      });
    }

    // Kiểm tra mật khẩu bằng bcrypt (hỗ trợ cả mật khẩu đã mã hóa chuẩn)
    const khopMatKhau = nguoiDung.MatKhauMaHoa.startsWith('$2')
      ? await bcrypt.compare(matKhau, nguoiDung.MatKhauMaHoa)
      : matKhau === nguoiDung.MatKhauMaHoa;

    if (!khopMatKhau) {
      return res.status(401).json({
        success: false,
        message: 'Email hoặc mật khẩu không chính xác.',
      });
    }

    const token = taoToken(nguoiDung);

    // Xóa trường mật khẩu trước khi trả về cho Frontend (bảo mật)
    const { MatKhauMaHoa, ...thongTinAnToan } = nguoiDung;

    res.status(200).json({
      success: true,
      message: 'Đăng nhập thành công!',
      token,
      nguoiDung: thongTinAnToan,
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: 'Lỗi hệ thống khi đăng nhập.',
      error: error.message,
    });
  }
};

// 3. LẤY THÔNG TIN TÀI KHOẢN & HỒ SƠ LÀN DA HIỆN TẠI: GET /api/auth/me
export const layHoSoCaNhan = async (req, res) => {
  try {
    const pool = await getPool();
    const result = await pool
      .request()
      .input('MaNguoiDung', sql.Int, req.nguoiDung.maNguoiDung)
      .query(`
        SELECT MaNguoiDung, HoTen, Email, SoDienThoai, DiaChi,
               VaiTro, LoaiDa, VanDeDaHienTai, NgayTao
        FROM NguoiDung
        WHERE MaNguoiDung = @MaNguoiDung
      `);

    if (result.recordset.length === 0) {
      return res.status(404).json({ success: false, message: 'Không tìm thấy người dùng.' });
    }

    res.status(200).json({
      success: true,
      nguoiDung: result.recordset[0],
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: 'Lỗi lấy thông tin cá nhân.',
      error: error.message,
    });
  }
};

// 4. CẬP NHẬT HỒ SƠ & THÔNG TIN LÀN DA: PUT /api/auth/profile
export const capNhatHoSo = async (req, res) => {
  try {
    const { hoTen, soDienThoai, diaChi, loaiDa, vanDeDaHienTai } = req.body;
    const pool = await getPool();

    const result = await pool
      .request()
      .input('MaNguoiDung', sql.Int, req.nguoiDung.maNguoiDung)
      .input('HoTen', sql.NVarChar(100), hoTen)
      .input('SoDienThoai', sql.VarChar(20), soDienThoai || null)
      .input('DiaChi', sql.NVarChar(300), diaChi || null)
      .input('LoaiDa', sql.NVarChar(50), loaiDa || null)
      .input('VanDeDaHienTai', sql.NVarChar(250), vanDeDaHienTai || null)
      .query(`
        UPDATE NguoiDung
        SET HoTen          = COALESCE(@HoTen, HoTen),
            SoDienThoai    = @SoDienThoai,
            DiaChi         = @DiaChi,
            LoaiDa         = @LoaiDa,
            VanDeDaHienTai = @VanDeDaHienTai
        OUTPUT INSERTED.MaNguoiDung, INSERTED.HoTen, INSERTED.Email,
               INSERTED.SoDienThoai, INSERTED.DiaChi, INSERTED.VaiTro,
               INSERTED.LoaiDa, INSERTED.VanDeDaHienTai
        WHERE MaNguoiDung = @MaNguoiDung
      `);

    res.status(200).json({
      success: true,
      message: 'Cập nhật hồ sơ làn da thành công!',
      nguoiDung: result.recordset[0],
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: 'Lỗi cập nhật hồ sơ.',
      error: error.message,
    });
  }
};