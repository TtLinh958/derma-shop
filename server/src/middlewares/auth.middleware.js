import jwt from 'jsonwebtoken';

// 1. Bảo vệ kiểm tra người dùng đã đăng nhập (có JWT hợp lệ) chưa
export const xacThucToken = (req, res, next) => {
  try {
    const authHeader = req.headers.authorization;

    // Kiểm tra header có dạng: "Bearer <chuoi_token>"
    if (!authHeader || !authHeader.startsWith('Bearer ')) {
      return res.status(401).json({
        success: false,
        message: 'Vui lòng đăng nhập để thực hiện chức năng này (thiếu Token).',
      });
    }

    const token = authHeader.split(' ')[1];
    const decoded = jwt.verify(token, process.env.JWT_SECRET);

    // Gắn thông tin đã giải mã vào req để các bước sau dùng
    req.nguoiDung = decoded; // { maNguoiDung, email, vaiTro }
    next(); // Hợp lệ -> cho đi tiếp vào Controller
  } catch (error) {
    return res.status(401).json({
      success: false,
      message: 'Phiên đăng nhập không hợp lệ hoặc đã hết hạn. Vui lòng đăng nhập lại.',
    });
  }
};

// 2. Bảo vệ kiểm tra quyền Quản trị viên (đứng sau xacThucToken)
export const yeuCauQuanTri = (req, res, next) => {
  if (!req.nguoiDung || req.nguoiDung.vaiTro !== 'QUAN_TRI') {
    return res.status(403).json({
      success: false,
      message: 'Bạn không có quyền Quản trị viên để truy cập chức năng này.',
    });
  }
  next();
};