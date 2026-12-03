import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import { connectDB } from './src/config/db.js';
import { connectRedis } from './src/config/redis.js';
import { taiKhoVectorVaoRAM } from './src/services/rag.service.js';
import healthRoute from './src/routes/health.route.js';
import authRoute from './src/routes/auth.route.js';
import sanPhamRoute from './src/routes/sanpham.route.js';
import noiDungRoute from './src/routes/noidung.route.js';
import donHangRoute from './src/routes/donhang.route.js';
import chatRoute from './src/routes/chat.route.js';

const app = express();
const PORT = process.env.PORT || 5000;

app.use(cors());
app.use(express.json());

app.get('/', (req, res) => {
  res.json({
    message: 'Chào mừng đến với Derma Shop API!',
    endpoints: {
      health: '/api/health',
      auth: '/api/auth',
      sanPham: '/api/san-pham',
      noiDung: '/api/noi-dung/menu-va-banner',
      donHang: '/api/don-hang',
      chatAI: '/api/chat',
    },
  });
});

app.use('/api/health', healthRoute);
app.use('/api/auth', authRoute);
app.use('/api/san-pham', sanPhamRoute);
app.use('/api/noi-dung', noiDungRoute);
app.use('/api/don-hang', donHangRoute);
app.use('/api/chat', chatRoute);

const startServer = async () => {
  try {
    await connectDB();
    await connectRedis();
    taiKhoVectorVaoRAM();
    app.listen(PORT, () => {
      console.log(`🚀 Derma Shop Server đang chạy tại: http://localhost:${PORT}`);
    });
  } catch (error) {
    console.error('⛔ Không thể khởi động server:', error.message);
    process.exit(1);
  }
};

startServer();