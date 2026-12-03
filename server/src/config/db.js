import 'dotenv/config';
import sql from 'mssql';

const dbConfig = {
  server: process.env.DB_SERVER || 'localhost',
  port: parseInt(process.env.DB_PORT, 10) || 1433,
  database: process.env.DB_NAME || 'DermaShop',
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  options: {
    encrypt: false,                // Quan trọng: SQL Server 2014 local tắt encrypt để không lỗi TLS
    trustServerCertificate: true,  // Chấp nhận chứng chỉ tự ký ở môi trường máy cá nhân
  },
  pool: {
    max: 10,                       // Tối đa 10 kết nối mở song song
    min: 0,
    idleTimeoutMillis: 30000,
  },
};

let poolPromise = null;

export const connectDB = async () => {
  try {
    if (!poolPromise) {
      poolPromise = await sql.connect(dbConfig);
      console.log(`✅ Kết nối SQL Server (${dbConfig.database}) thành công!`);
    }
    return poolPromise;
  } catch (error) {
    console.error('❌ Lỗi kết nối SQL Server:', error.message);
    poolPromise = null;
    throw error;
  }
};

export const getPool = async () => {
  if (!poolPromise) {
    return await connectDB();
  }
  return poolPromise;
};

export { sql };