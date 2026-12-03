import express from 'express';
import {
  kiemTraVoucher,
  taoDonHang,
  layDonHangCuaToi,
  guiDanhGia,
  layTatCaDonHangAdmin,
  capNhatTrangThaiDonHang,
  layThongKeAdmin,
} from '../controllers/donhang.controller.js';
import { xacThucToken, yeuCauQuanTri } from '../middlewares/auth.middleware.js';
import { gioiHanTocDo } from '../middlewares/ratelimit.middleware.js';

const router = express.Router();

// Kiểm tra mã giảm giá (chống spam thử mã: tối đa 15 lần/phút)
router.post('/kiem-tra-voucher', gioiHanTocDo(15, 60, 'voucher'), kiemTraVoucher);

// Dành cho khách hàng đã đăng nhập
router.post('/', xacThucToken, gioiHanTocDo(10, 60, 'dathang'), taoDonHang);
router.get('/cua-toi', xacThucToken, layDonHangCuaToi);
router.post('/danh-gia', xacThucToken, gioiHanTocDo(10, 60, 'danhgia'), guiDanhGia);

// Dành riêng cho Quản trị viên (Admin Dashboard)
router.get('/admin/tat-ca', xacThucToken, yeuCauQuanTri, layTatCaDonHangAdmin);
router.put('/admin/:id/trang-thai', xacThucToken, yeuCauQuanTri, capNhatTrangThaiDonHang);
router.get('/admin/thong-ke', xacThucToken, yeuCauQuanTri, layThongKeAdmin);

export default router;