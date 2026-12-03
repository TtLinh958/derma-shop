import { Link } from 'react-router-dom';

export default function Footer() {
  return (
    <footer className="bg-reu text-kem/90 mt-20">
      <div className="max-w-7xl mx-auto px-6 py-14 grid grid-cols-1 md:grid-cols-4 gap-8">
        <div>
          <h3 className="text-xl font-extrabold tracking-widest text-white">DERMA SHOP</h3>
          <p className="text-sm text-kem/75 mt-3 leading-relaxed">
            Hệ thống phân phối dược mỹ phẩm chính hãng chuẩn y khoa, tích hợp Trợ lý AI tư vấn da liễu (RAG) và phác đồ cá nhân hóa Skin Quiz.
          </p>
        </div>

        <div>
          <h4 className="font-bold text-white mb-3 text-sm uppercase tracking-wider">Khám phá</h4>
          <ul className="space-y-2 text-sm text-kem/80">
            <li><Link to="/san-pham" className="hover:text-white">Tất cả sản phẩm</Link></li>
            <li><Link to="/routine" className="hover:text-white">Phác đồ chăm sóc da</Link></li>
            <li><Link to="/skin-quiz" className="hover:text-white">Trắc nghiệm Skin Quiz</Link></li>
            <li><Link to="/blog" className="hover:text-white">Blog kiến thức da liễu</Link></li>
          </ul>
        </div>

        <div>
          <h4 className="font-bold text-white mb-3 text-sm uppercase tracking-wider">Chính sách</h4>
          <ul className="space-y-2 text-sm text-kem/80">
            <li>Cam kết chính hãng 100% — Hoàn tiền 200%</li>
            <li>Miễn phí giao hàng toàn quốc đơn từ 500.000đ</li>
            <li>Giao hỏa tốc 2H nội thành TP.HCM & Hà Nội</li>
            <li>Đổi trả miễn phí trong 14 ngày</li>
          </ul>
        </div>

        <div>
          <h4 className="font-bold text-white mb-3 text-sm uppercase tracking-wider">Liên hệ</h4>
          <ul className="space-y-2 text-sm text-kem/80">
            <li>Địa chỉ: 120 Nguyễn Huệ, Quận 1, TP.HCM</li>
            <li>Hotline Dược sĩ: 1900 6868</li>
            <li>Email: duocsi@dermashop.vn</li>
            <li>Giờ làm việc: 08:30 – 21:00 (Hàng ngày)</li>
          </ul>
        </div>
      </div>

      <div className="border-t border-white/15 py-4 text-center text-xs text-kem/60">
        © 2026 Derma Shop — Đồ án Công nghệ Lập trình Hiện đại (React • Node.js • SQL Server • Redis • RAG AI)
      </div>
    </footer>
  );
}