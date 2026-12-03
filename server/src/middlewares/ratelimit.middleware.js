import { getRedisClient } from '../config/redis.js';

// Hàm tạo Middleware giới hạn tốc độ gọi API bằng Redis (Fixed Window Counter)
// Ví dụ: gioiHanTocDo(10, 60, 'donhang') -> tối đa 10 lần trong 60 giây
export const gioiHanTocDo = (soLanToiDa = 20, cuaSoGiay = 60, tenNhom = 'api') => {
  return async (req, res, next) => {
    try {
      const redis = getRedisClient();
      // Nếu Redis tạm ngắt thì vẫn cho đi tiếp để web không chết
      if (!redis) return next();

      // Định danh theo MaNguoiDung (nếu đã đăng nhập) hoặc địa chỉ IP
      const dinhDanh = req.nguoiDung?.maNguoiDung || req.ip || 'unknown';
      const key = `ratelimit:${tenNhom}:${dinhDanh}`;

      const soLanHienTai = await redis.incr(key);
      if (soLanHienTai === 1) {
        await redis.expire(key, cuaSoGiay);
      }

      // Gắn thông tin vào Header để Frontend / Postman dễ kiểm tra
      res.setHeader('X-RateLimit-Limit', soLanToiDa);
      res.setHeader('X-RateLimit-Remaining', Math.max(0, soLanToiDa - soLanHienTai));

      if (soLanHienTai > soLanToiDa) {
        const thoiGianCho = await redis.ttl(key);
        return res.status(429).json({
          success: false,
          message: `Bạn thao tác quá nhanh! Vui lòng thử lại sau ${thoiGianCho > 0 ? thoiGianCho : cuaSoGiay} giây.`,
        });
      }

      next();
    } catch (error) {
      // Fallback an toàn
      next();
    }
  };
};