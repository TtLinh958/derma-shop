import express from 'express';
import {
  dangKy,
  dangNhap,
  layHoSoCaNhan,
  capNhatHoSo,
} from '../controllers/auth.controller.js';
import { xacThucToken } from '../middlewares/auth.middleware.js';

const router = express.Router();

// Đường dẫn công khai (không cần đăng nhập)
router.post('/register', dangKy);
router.post('/login', dangNhap);

// Đường dẫn bảo vệ (bắt buộc có JWT Token hợp lệ)
router.get('/me', xacThucToken, layHoSoCaNhan);
router.put('/profile', xacThucToken, capNhatHoSo);

export default router;