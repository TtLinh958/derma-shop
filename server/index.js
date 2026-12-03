import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import { connectDB } from './src/config/db.js';
import healthRoute from './src/routes/health.route.js';
import authRoute from './src/routes/auth.route.js';

const app = express();
const PORT = process.env.PORT || 5000;

app.use(cors());
app.use(express.json());

app.get('/', (req, res) => {
  res.json({
    message: 'Chào mừng đến với Derma Shop API!',
    healthCheck: '/api/health',
  });
});

// Gắn các nhóm Routes
app.use('/api/health', healthRoute);
app.use('/api/auth', authRoute);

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