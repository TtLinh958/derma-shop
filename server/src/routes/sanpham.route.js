import express from 'express';
import {
  layDanhSachSanPham,
  layChiTietSanPham,
  taoSanPham,
  capNhatSanPham,
  xoaSanPham,
} from '../controllers/sanpham.controller.js';
import { xacThucToken, yeuCauQuanTri } from '../middlewares/auth.middleware.js';

const router = express.Router();

// Công khai (có Redis Cache)
router.get('/', layDanhSachSanPham);
router.get('/:slug', layChiTietSanPham);

// Chỉ Quản trị viên mới được thêm / sửa / ẩn (tự động xóa Redis Cache)
router.post('/', xacThucToken, yeuCauQuanTri, taoSanPham);
router.put('/:id', xacThucToken, yeuCauQuanTri, capNhatSanPham);
router.delete('/:id', xacThucToken, yeuCauQuanTri, xoaSanPham);

export default router;