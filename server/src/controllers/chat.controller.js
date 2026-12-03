import jwt from 'jsonwebtoken';
import { ai, CHAT_MODEL } from '../config/gemini.js';
import { getPool, sql } from '../config/db.js';
import { getRedisClient } from '../config/redis.js';
import {
  timKiemTriThuc,
  dongBoTriThucRAG,
  layTrangThaiRAG,
} from '../services/rag.service.js';

const CHAT_TTL_GIAY = 7200; // Lưu lịch sử hội thoại trên Redis trong 2 giờ
const SO_TIN_NHAN_NHO = 6;  // Nhớ tối đa 6 tin nhắn gần nhất (3 cặp hỏi-đáp)

// Helper 1: Đọc lịch sử hội thoại từ Redis Cloud
const layLichSuRedis = async (sessionId) => {
  try {
    const redis = getRedisClient();
    if (!redis || !sessionId) return [];
    const raw = await redis.get(`chat:history:${sessionId}`);
    return raw ? JSON.parse(raw) : [];
  } catch {
    return [];
  }
};

// Helper 2: Lưu lịch sử hội thoại vào Redis Cloud
const luuLichSuRedis = async (sessionId, lichSu) => {
  try {
    const redis = getRedisClient();
    if (!redis || !sessionId) return;
    const catGon = lichSu.slice(-SO_TIN_NHAN_NHO);
    await redis.set(`chat:history:${sessionId}`, JSON.stringify(catGon), { EX: CHAT_TTL_GIAY });
  } catch (err) {
    console.error('Lỗi lưu lịch sử chat Redis:', err.message);
  }
};

// Helper 3: Lấy Hồ sơ làn da nếu khách có gửi kèm JWT Token (không bắt buộc đăng nhập)
const layHoSoDaNeuDangNhap = async (req) => {
  try {
    const authHeader = req.headers.authorization;
    if (!authHeader || !authHeader.startsWith('Bearer ')) return null;
    const decoded = jwt.verify(authHeader.split(' ')[1], process.env.JWT_SECRET);

    const pool = await getPool();
    const res = await pool
      .request()
      .input('MaNguoiDung', sql.Int, decoded.maNguoiDung)
      .query('SELECT HoTen, LoaiDa, VanDeDaHienTai FROM NguoiDung WHERE MaNguoiDung = @MaNguoiDung');

    return res.recordset[0] || null;
  } catch {
    return null;
  }
};

// 1. API CHAT CHÍNH: POST /api/chat
export const guiTinNhanAI = async (req, res) => {
  const batDau = Date.now();
  try {
    const { tinNhan, sessionId = 'guest_default' } = req.body;

    if (!tinNhan || !tinNhan.trim()) {
      return res.status(400).json({ success: false, message: 'Vui lòng nhập câu hỏi của bạn.' });
    }

    const cauHoi = tinNhan.trim();

    // Chạy song song: Đọc lịch sử từ Redis + Lấy hồ sơ da (nếu đăng nhập) + Truy xuất RAG
    const [lichSuCu, hoSoDa, ketQuaRAG] = await Promise.all([
      layLichSuRedis(sessionId),
      layHoSoDaNeuDangNhap(req),
      timKiemTriThuc(cauHoi, 6),
    ]);

    const { doanLienQuan, sanPhamGoiY } = ketQuaRAG;

    // Tạo khối ngữ cảnh tri thức lấy từ RAG
    const nguCanhRAG = doanLienQuan
      .map((d, idx) => `--- [Nguồn ${idx + 1} | ${d.loai} | Điểm khớp: ${d.diemTuongDong}] ---\n${d.noiDung}`)
      .join('\n\n');

    const thongTinKhach = hoSoDa
      ? `Khách hàng đang đăng nhập: ${hoSoDa.HoTen} | Loại da: ${hoSoDa.LoaiDa || 'Chưa khai báo'} | Vấn đề da: ${hoSoDa.VanDeDaHienTai || 'Chưa khai báo'}.`
      : 'Khách hàng vãng lai (chưa đăng nhập).';

    // System Prompt chuẩn Dược sĩ Derma Shop (Chống bịa đặt + Cảnh báo an toàn da liễu)
    const systemPrompt = `Bạn là Dược sĩ Tư vấn AI chuyên nghiệp, thân thiện và tận tâm của cửa hàng dược mỹ phẩm **Derma Shop**.

THÔNG TIN KHÁCH HÀNG:
${thongTinKhach}

NGUYÊN TẮC BẮT BUỘC (KHÔNG ĐƯỢC VI PHẠM):
1. CHỈ dựa vào phần "KHO TRI THỨC DERMA SHOP (RAG)" bên dưới để tư vấn tên sản phẩm, giá bán VNĐ, thành phần, phác đồ và chính sách giao hàng/đổi trả. TUYỆT ĐỐI KHÔNG tự bịa ra sản phẩm không có trong kho hoặc bịa sai giá tiền.
2. AN TOÀN Y KHOA LÀ SỐ 1:
   - Nếu khách là phụ nữ mang thai hoặc cho con bú: PHẢI cảnh báo rõ CHỐNG CHỈ ĐỊNH Retinol/Retinoids và tránh BHA >= 2% diện rộng, chỉ gợi ý sản phẩm an toàn có trong kho.
   - Nếu khách hỏi kết hợp hoạt chất có nguy cơ tương kỵ (BHA + Retinol, AHA + Retinol, BPO + Retinol/Vitamin C...): PHẢI cảnh báo rõ và hướng dẫn cách tách buổi (Sáng/Tối) hoặc tách cách ngày.
   - Nếu da khách có dấu hiệu dị ứng nặng, sưng phù, nổi mụn nước kéo dài: Khuyên ngưng ngay sản phẩm và đi khám Bác sĩ Da liễu.
3. Khi gợi ý sản phẩm, hãy nêu rõ: **Tên sản phẩm**, **Giá bán**, **Lý do phù hợp** và **Cách dùng ngắn gọn**.
4. Nếu câu hỏi hoàn toàn ngoài phạm vi dược mỹ phẩm/chăm sóc da/chính sách Derma Shop, hãy từ chối lịch sự và kéo khách quay lại chủ đề chăm sóc da.
5. Trả lời bằng tiếng Việt rõ ràng, súc tích, trình bày gọn gàng bằng gạch đầu dòng Markdown để khách dễ đọc trên khung chat.

KHO TRI THỨC DERMA SHOP (RAG):
${nguCanhRAG || 'Chưa có dữ liệu RAG.'}`;

    // Ghép lịch sử hội thoại cũ từ Redis + câu hỏi mới cho Gemini hiểu mạch trò chuyện
    const contents = [
      ...lichSuCu.map((msg) => ({
        role: msg.role === 'assistant' ? 'model' : 'user',
        parts: [{ text: msg.text }],
      })),
      {
        role: 'user',
        parts: [{ text: cauHoi }],
      },
    ];

    const response = await ai.models.generateContent({
      model: CHAT_MODEL,
      contents,
      config: {
        systemInstruction: systemPrompt,
        temperature: 0.4, // Độ sáng tạo thấp để bám sát dữ liệu thật từ RAG
      },
    });

    const cauTraLoi = response.text || 'Xin lỗi, tôi chưa thể xử lý câu hỏi lúc này. Bạn vui lòng thử lại nhé!';

    // Lưu lịch sử mới vào Redis Cloud
    const lichSuMoi = [
      ...lichSuCu,
      { role: 'user', text: cauHoi, thoiGian: new Date().toISOString() },
      { role: 'assistant', text: cauTraLoi, sanPhamGoiY, thoiGian: new Date().toISOString() },
    ];
    await luuLichSuRedis(sessionId, lichSuMoi);

    res.status(200).json({
      success: true,
      duLieu: {
        sessionId,
        cauTraLoi,
        sanPhamGoiY, // Để React hiển thị thẻ Product Card có nút "Xem / Thêm vào giỏ"
        nguonTrichDan: doanLienQuan.slice(0, 3).map((d) => ({
          loai: d.loai,
          tieuDe: d.tieuDe,
          diemTuongDong: d.diemTuongDong,
        })),
        thoiGianXuLyMs: Date.now() - batDau,
      },
    });
  } catch (error) {
    console.error('❌ Lỗi API Chat AI:', error);
    res.status(500).json({
      success: false,
      message: 'Trợ lý AI đang bận hoặc tạm quá tải, bạn vui lòng thử lại sau vài giây nhé!',
      error: error.message,
    });
  }
};

// 2. LẤY LỊCH SỬ CHAT TỪ REDIS: GET /api/chat/lich-su/:sessionId
export const layLichSuChat = async (req, res) => {
  try {
    const { sessionId } = req.params;
    const lichSu = await layLichSuRedis(sessionId);
    res.status(200).json({ success: true, duLieu: lichSu });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi lấy lịch sử chat.', error: error.message });
  }
};

// 3. XÓA LỊCH SỬ CHAT TRÊN REDIS (Bắt đầu cuộc trò chuyện mới): DELETE /api/chat/lich-su/:sessionId
export const xoaLichSuChat = async (req, res) => {
  try {
    const { sessionId } = req.params;
    const redis = getRedisClient();
    if (redis && sessionId) {
      await redis.del(`chat:history:${sessionId}`);
    }
    res.status(200).json({ success: true, message: 'Đã xóa lịch sử trò chuyện.' });
  } catch (error) {
    res.status(500).json({ success: false, message: 'Lỗi xóa lịch sử chat.', error: error.message });
  }
};

// 4. KIỂM TRA TRẠNG THÁI KHO TRI THỨC RAG: GET /api/chat/trang-thai
export const kiemTraTrangThaiRAG = (req, res) => {
  res.status(200).json({
    success: true,
    duLieu: layTrangThaiRAG(),
  });
};

// 5. QUẢN TRỊ: ĐỒNG BỘ LẠI TOÀN BỘ TRI THỨC RAG TỪ SQL SERVER: POST /api/chat/admin/dong-bo-rag
export const dongBoLaiRAG = async (req, res) => {
  try {
    const ketQua = await dongBoTriThucRAG();
    res.status(200).json({
      success: true,
      message: 'Đã đồng bộ lại toàn bộ tri thức SQL Server vào Vector RAG thành công!',
      duLieu: ketQua,
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: 'Lỗi đồng bộ dữ liệu RAG.',
      error: error.message,
    });
  }
};