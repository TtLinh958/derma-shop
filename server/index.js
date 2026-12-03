import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import { connectDB } from './src/config/db.js';
import healthRoute from './src/routes/health.route.js';

const app = express();
const PORT = process.env.PORT || 5000;

// Middleware cơ bản
app.use(cors());          // Cho phép React gọi API sang Backend
app.use(express.json());  // Tự động đọc dữ liệu JSON từ body của request

// Route trang chủ API
app.get('/', (req, res) => {
  res.json({
    message: 'Chào mừng đến với Derma Shop API!',
    healthCheck: '/api/health',
  });
});

// Gắn các nhóm Routes
app.use('/api/health', healthRoute);

// Khởi động kết nối SQL Server rồi mới bật cổng Server
const startServer = async () => {
  try {
    await connectDB();
    app.listen(PORT, () => {
      console.log(`🚀 Derma Shop Server đang chạy tại: http://localhost:${PORT}`);
      console.log(`🔎 Test kết nối DB tại: http://localhost:${PORT}/api/health`);
    });
  } catch (error) {
    console.error('⛔ Không thể khởi động server do lỗi Database.');
    process.exit(1);
  }
};

startServer();