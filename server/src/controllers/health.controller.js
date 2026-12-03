import { getPool } from '../config/db.js';

export const checkHealth = async (req, res) => {
  try {
    const pool = await getPool();
    const result = await pool.request().query(`
      SELECT
        (SELECT COUNT(*) FROM SanPham)       AS tongSanPham,
        (SELECT COUNT(*) FROM ThuongHieu)    AS tongThuongHieu,
        (SELECT COUNT(*) FROM VanDeDa)       AS tongVanDeDa,
        (SELECT COUNT(*) FROM PhacDoChamSoc) AS tongPhacDo,
        (SELECT COUNT(*) FROM BaiViet)       AS tongBaiViet
    `);

    res.status(200).json({
      success: true,
      message: 'Derma Shop Backend & SQL Server đang hoạt động ổn định!',
      database: 'DermaShop',
      thongKeNhanh: result.recordset[0],
      thoiGian: new Date().toISOString(),
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: 'Lỗi kết nối cơ sở dữ liệu SQL Server',
      error: error.message,
    });
  }
};