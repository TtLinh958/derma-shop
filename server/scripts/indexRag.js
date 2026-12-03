import 'dotenv/config';
import { connectDB } from '../src/config/db.js';
import { dongBoTriThucRAG, timKiemTriThuc } from '../src/services/rag.service.js';

const chayThuRAG = async () => {
  try {
    console.log('⏳ Đang kết nối SQL Server và đồng bộ toàn bộ tri thức Derma Shop vào Vector RAG...');
    await connectDB();

    const ketQua = await dongBoTriThucRAG();
    console.log('\n✅ ĐỒNG BỘ RAG THÀNH CÔNG!');
    console.table(ketQua);

    // Chạy thử 2 câu hỏi kiểm chứng độ thông minh của bộ truy xuất RAG
    const cauHoiTest = [
      'Phụ nữ mang thai bị mụn có dùng được Retinol Obagi không?',
      'Da dầu mụn ẩn ngân sách dưới 1 triệu nên mua sản phẩm nào?',
    ];

    for (const q of cauHoiTest) {
      console.log(`\n🔎 TEST TRUY XUẤT RAG: "${q}"`);
      const { doanLienQuan, sanPhamGoiY } = await timKiemTriThuc(q, 3);
      doanLienQuan.forEach((d, i) => {
        console.log(`   Top ${i + 1} [${d.loai}] (Điểm: ${d.diemTuongDong}) -> ${d.tieuDe}`);
      });
      console.log('   🛍️ Sản phẩm gợi ý:', sanPhamGoiY.map((s) => s.tenSanPham).join(' | '));
    }

    process.exit(0);
  } catch (error) {
    console.error('❌ Lỗi đồng bộ RAG:', error);
    process.exit(1);
  }
};

chayThuRAG();