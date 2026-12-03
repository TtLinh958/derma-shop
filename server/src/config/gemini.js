import 'dotenv/config';
import { GoogleGenAI } from '@google/genai';

const apiKey = (process.env.GEMINI_API_KEY || '').trim();

if (!apiKey) {
  console.warn('⚠️ Chưa cấu hình GEMINI_API_KEY trong server/.env!');
}

export const ai = new GoogleGenAI({ apiKey });

export const CHAT_MODEL = 'gemini-2.5-flash';
export const EMBEDDING_MODEL = 'gemini-embedding-001';

// Hàm tạo Vector Embedding 768 chiều bằng Gemini (tự chờ 65s & thử lại nếu vượt 100 đoạn/phút của gói Free)
export const taoEmbeddings = async (danhSachVanBan, taskType = 'RETRIEVAL_DOCUMENT') => {
  const soLanThuToiDa = 3;

  for (let lan = 1; lan <= soLanThuToiDa; lan++) {
    try {
      const response = await ai.models.embedContent({
        model: EMBEDDING_MODEL,
        contents: danhSachVanBan,
        config: {
          outputDimensionality: 768,
          taskType,
        },
      });

      if (response?.embeddings?.length === danhSachVanBan.length) {
        return {
          modelDaDung: EMBEDDING_MODEL,
          vectors: response.embeddings.map((e) => e.values),
        };
      }
    } catch (err) {
      const msg = err?.message || String(err);
      const biGioiHanTocDo = msg.includes('429') || msg.includes('RESOURCE_EXHAUSTED') || msg.includes('retryDelay');

      if (biGioiHanTocDo && lan < soLanThuToiDa) {
        console.log(`⏳ Đạt giới hạn miễn phí 100 đoạn/phút của Google AI Studio — đang tự chờ 65 giây rồi tiếp tục (lần thử ${lan + 1}/${soLanThuToiDa})...`);
        await new Promise((r) => setTimeout(r, 65000));
        continue;
      }

      throw err;
    }
  }

  throw new Error('Không thể tạo Vector Embedding từ Gemini sau nhiều lần thử.');
};

// Hàm chuẩn hóa chữ tiếng Việt không dấu để hỗ trợ tìm kiếm lai (Hybrid Search)
export const chuanHoaTiengViet = (str = '') => {
  return str
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/đ/g, 'd')
    .replace(/[^a-z0-9\s%]/g, ' ')
    .replace(/\s+/g, ' ')
    .trim();
};