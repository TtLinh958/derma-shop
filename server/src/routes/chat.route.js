import express from 'express';
import {
  guiTinNhanAI,
  layLichSuChat,
  xoaLichSuChat,
  kiemTraTrangThaiRAG,
  dongBoLaiRAG,
} from '../controllers/chat.controller.js';
import { xacThucToken, yeuCauQuanTri } from '../middlewares/auth.middleware.js';
import { gioiHanTocDo } from '../middlewares/ratelimit.middleware.js';

const router = express.Router();

// Chat AI có bảo vệ chống spam bằng Redis: tối đa 15 câu hỏi / 60 giây
router.post('/', gioiHanTocDo(15, 60, 'aichat'), guiTinNhanAI);

// Quản lý phiên hội thoại lưu trên Redis
router.get('/lich-su/:sessionId', layLichSuChat);
router.delete('/lich-su/:sessionId', xoaLichSuChat);

// Xem trạng thái RAG & Nút đồng bộ lại RAG cho Admin Dashboard
router.get('/trang-thai', kiemTraTrangThaiRAG);
router.post('/admin/dong-bo-rag', xacThucToken, yeuCauQuanTri, dongBoLaiRAG);

export default router;