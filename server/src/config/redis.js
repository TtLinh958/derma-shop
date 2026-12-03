import 'dotenv/config';
import { createClient } from 'redis';

let redisClient = null;
let daKetNoiRedis = false;

export const connectRedis = async () => {
  if (!process.env.REDIS_URL) {
    console.warn('⚠️ Chưa cấu hình REDIS_URL trong .env — Server sẽ chạy không dùng Cache.');
    return null;
  }

  try {
    redisClient = createClient({
      url: process.env.REDIS_URL,
      socket: {
        reconnectStrategy: (retries) => (retries > 5 ? false : Math.min(retries * 200, 2000)),
      },
    });

    redisClient.on('error', (err) => {
      daKetNoiRedis = false;
      console.error('❌ Lỗi Redis:', err.message);
    });

    redisClient.on('ready', () => {
      daKetNoiRedis = true;
    });

    await redisClient.connect();
    daKetNoiRedis = true;
    console.log('✅ Kết nối Redis Cloud thành công!');
    return redisClient;
  } catch (error) {
    daKetNoiRedis = false;
    console.warn('⚠️ Không thể kết nối Redis Cloud (sẽ đọc trực tiếp SQL Server):', error.message);
    return null;
  }
};

export const getRedisClient = () => (daKetNoiRedis ? redisClient : null);

// 1. Đọc Cache (Cache HIT -> trả Object, Cache MISS -> trả null)
export const layCache = async (key) => {
  try {
    if (!daKetNoiRedis || !redisClient) return null;
    const raw = await redisClient.get(key);
    return raw ? JSON.parse(raw) : null;
  } catch {
    return null;
  }
};

// 2. Lưu Cache kèm thời gian sống TTL (mặc định 300 giây = 5 phút)
export const luuCache = async (key, data, ttlSeconds = 300) => {
  try {
    if (!daKetNoiRedis || !redisClient) return;
    await redisClient.set(key, JSON.stringify(data), { EX: ttlSeconds });
  } catch (err) {
    console.error('Lỗi ghi Redis Cache:', err.message);
  }
};

// 3. Xóa Cache theo tiền tố khi Admin cập nhật dữ liệu (Cache Invalidation)
export const xoaCacheTheoTienTo = async (prefix) => {
  try {
    if (!daKetNoiRedis || !redisClient) return;
    const keys = await redisClient.keys(`${prefix}*`);
    if (keys.length > 0) {
      await redisClient.del(keys);
      console.log(`🧹 Đã xóa ${keys.length} key Redis Cache có tiền tố "${prefix}"`);
    }
  } catch (err) {
    console.error('Lỗi xóa Redis Cache:', err.message);
  }
};