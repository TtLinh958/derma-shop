import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { Sparkles, ShieldCheck, Truck, RefreshCw, ArrowRight, ChevronLeft, ChevronRight } from 'lucide-react';
import api from '../services/api';
import { useApp } from '../context/AppContext';
import ProductCard from '../components/ProductCard';

export default function HomePage() {
  const { menuData } = useApp();
  const [sanPhamBanChay, setSanPhamBanChay] = useState([]);
  const [thongTinCache, setThongTinCache] = useState(null);
  const [slideHienTai, setSlideHienTai] = useState(0);

  const bannersTrangChu = menuData.banners.filter((b) => b.ViTriDat === 'TRANG_CHU');

  useEffect(() => {
    api.get('/san-pham?banChay=true&gioiHan=8').then((res) => {
      if (res.data?.success) {
        setSanPhamBanChay(res.data.duLieu);
        setThongTinCache({
          nguon: res.data.nguonDuLieu,
          ms: res.data.thoiGianXuLyMs,
        });
      }
    });
  }, []);

  // Tự động chuyển slide banner mỗi 6 giây
  useEffect(() => {
    if (bannersTrangChu.length <= 1) return;
    const timer = setInterval(() => {
      setSlideHienTai((prev) => (prev + 1) % bannersTrangChu.length);
    }, 6000);
    return () => clearInterval(timer);
  }, [bannersTrangChu.length]);

  const bannerDangXem = bannersTrangChu[slideHienTai];

  return (
    <div className="bg-kem">
      {/* 1. HERO BANNER SLIDER */}
      <section className="relative bg-pastel overflow-hidden">
        {bannerDangXem ? (
          <div className="max-w-7xl mx-auto px-6 py-14 md:py-20 grid grid-cols-1 md:grid-cols-2 gap-10 items-center">
            <div className="space-y-5">
              <span className="inline-flex items-center gap-1.5 bg-white text-reu text-xs font-bold px-3.5 py-1.5 rounded-full shadow-xs">
                <Sparkles className="w-3.5 h-3.5" /> Dược Mỹ Phẩm Chính Hãng & Tư Vấn AI
              </span>
              <h1 className="text-3xl sm:text-5xl font-extrabold text-reu leading-tight">
                {bannerDangXem.TieuDe}
              </h1>
              <p className="text-xam-chu text-base leading-relaxed">
                {bannerDangXem.MoTaNgan}
              </p>
              <div className="flex flex-wrap gap-3 pt-2">
                <Link
                  to={bannerDangXem.DuongDanLienKet || '/san-pham'}
                  className="bg-reu text-white px-6 py-3 rounded-full font-semibold text-sm hover:bg-reu-dam transition inline-flex items-center gap-2"
                >
                  Khám phá ngay <ArrowRight className="w-4 h-4" />
                </Link>
                <Link
                  to="/skin-quiz"
                  className="bg-white text-reu border border-reu/30 px-6 py-3 rounded-full font-semibold text-sm hover:bg-pastel-dam transition"
                >
                  Làm Skin Quiz miễn phí
                </Link>
              </div>
            </div>

            <div className="relative">
              <img
                src={bannerDangXem.HinhAnhUrl}
                alt={bannerDangXem.TieuDe}
                className="w-full h-[340px] sm:h-[420px] object-cover rounded-3xl shadow-xl"
              />
              {bannersTrangChu.length > 1 && (
                <div className="absolute bottom-4 right-4 flex gap-2">
                  <button
                    onClick={() =>
                      setSlideHienTai((prev) => (prev - 1 + bannersTrangChu.length) % bannersTrangChu.length)
                    }
                    className="w-9 h-9 rounded-full bg-white/90 text-reu flex items-center justify-center hover:bg-white shadow cursor-pointer"
                  >
                    <ChevronLeft className="w-5 h-5" />
                  </button>
                  <button
                    onClick={() => setSlideHienTai((prev) => (prev + 1) % bannersTrangChu.length)}
                    className="w-9 h-9 rounded-full bg-white/90 text-reu flex items-center justify-center hover:bg-white shadow cursor-pointer"
                  >
                    <ChevronRight className="w-5 h-5" />
                  </button>
                </div>
              )}
            </div>
          </div>
        ) : (
          <div className="h-80 flex items-center justify-center text-reu">Đang tải banner...</div>
        )}
      </section>

      {/* 2. 4 CAM KẾT CHẤT LƯỢNG */}
      <section className="max-w-7xl mx-auto px-6 -mt-6 relative z-10">
        <div className="grid grid-cols-2 lg:grid-cols-4 gap-4 bg-white rounded-2xl shadow-sm border border-gray-200/80 p-5">
          {[
            { icon: ShieldCheck, title: 'Chính hãng 100%', desc: 'Hoàn tiền 200% nếu hàng giả' },
            { icon: Truck, title: 'Freeship từ 500K', desc: 'Giao hỏa tốc 2H HCM & HN' },
            { icon: Sparkles, title: 'Tư vấn AI chuẩn y khoa', desc: 'Kiểm tra tương kỵ hoạt chất' },
            { icon: RefreshCw, title: 'Đổi trả 14 ngày', desc: 'Đồng kiểm trước khi thanh toán' },
          ].map((item, idx) => (
            <div key={idx} className="flex items-center gap-3">
              <div className="w-10 h-10 rounded-xl bg-pastel text-reu flex items-center justify-center shrink-0">
                <item.icon className="w-5 h-5" />
              </div>
              <div>
                <p className="font-bold text-gray-800 text-sm">{item.title}</p>
                <p className="text-xs text-xam-nhat">{item.desc}</p>
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* 3. LỌC NHANH THEO VẤN ĐỀ LÀN DA */}
      <section className="max-w-7xl mx-auto px-6 mt-14">
        <div className="text-center mb-8">
          <p className="text-xs font-bold uppercase tracking-widest text-reu">Cá nhân hóa theo làn da</p>
          <h2 className="text-2xl sm:text-3xl font-extrabold text-gray-800 mt-1">
            Làn da bạn đang gặp vấn đề gì?
          </h2>
        </div>
        <div className="flex flex-wrap justify-center gap-2.5">
          {menuData.vanDeDa.map((v) => (
            <Link
              key={v.MaVanDeDa}
              to={`/san-pham?vanDeDa=${v.DuongDanSlug}`}
              className="bg-white border border-pastel-dam hover:bg-reu hover:text-white text-reu text-sm font-medium px-4 py-2 rounded-full transition shadow-2xs"
            >
              {v.TenVanDeDa}
            </Link>
          ))}
        </div>
      </section>

      {/* 4. SẢN PHẨM BÁN CHẠY NHẤT */}
      <section className="max-w-7xl mx-auto px-6 mt-16">
        <div className="flex flex-wrap items-end justify-between gap-4 mb-8">
          <div>
            <p className="text-xs font-bold uppercase tracking-widest text-reu">Được yêu thích nhất</p>
            <h2 className="text-2xl sm:text-3xl font-extrabold text-gray-800 mt-1">
              Sản Phẩm Bán Chạy
            </h2>
          </div>
          <div className="flex items-center gap-3">
            {thongTinCache && (
              <span className="text-[11px] bg-pastel text-reu px-3 py-1 rounded-full font-medium">
                ⚡ {thongTinCache.nguon} ({thongTinCache.ms}ms)
              </span>
            )}
            <Link
              to="/san-pham"
              className="text-sm font-bold text-reu hover:underline inline-flex items-center gap-1"
            >
              Xem tất cả 50 sản phẩm <ArrowRight className="w-4 h-4" />
            </Link>
          </div>
        </div>

        <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-5">
          {sanPhamBanChay.map((sp) => (
            <ProductCard key={sp.MaSanPham} sanPham={sp} />
          ))}
        </div>
      </section>

      {/* 5. BANNER KÊU GỌI LÀM SKIN QUIZ */}
      <section className="max-w-7xl mx-auto px-6 mt-16">
        <div className="bg-pastel rounded-3xl p-8 sm:p-12 border border-pastel-dam grid grid-cols-1 md:grid-cols-2 gap-8 items-center">
          <div>
            <span className="text-xs font-bold uppercase tracking-widest text-reu">
              Phác đồ riêng cho từng làn da
            </span>
            <h2 className="text-2xl sm:text-3xl font-extrabold text-reu mt-2">
              Chưa biết bắt đầu Routine từ đâu? Thử ngay Skin Quiz 2 phút!
            </h2>
            <p className="text-xam-chu text-sm mt-3 leading-relaxed">
              Trả lời 10 câu hỏi ngắn về độ tuổi, loại da và vấn đề da hiện tại để hệ thống xây dựng phác đồ Sáng / Tối chuẩn dược sĩ dành riêng cho bạn.
            </p>
            <div className="mt-6 flex flex-wrap gap-3">
              <Link
                to="/skin-quiz"
                className="bg-reu text-white px-6 py-3 rounded-full text-sm font-bold hover:bg-reu-dam transition"
              >
                Bắt đầu Skin Quiz
              </Link>
              <Link
                to="/routine"
                className="bg-white text-reu px-6 py-3 rounded-full text-sm font-bold border border-reu/20 hover:bg-kem transition"
              >
                Xem các Phác đồ chuẩn
              </Link>
            </div>
          </div>
          <img
            src="https://images.pexels.com/photos/6914554/pexels-photo-6914554.jpeg?auto=compress&cs=tinysrgb&w=900"
            alt="Skin Quiz Derma Shop"
            className="w-full h-64 object-cover rounded-2xl shadow-md"
          />
        </div>
      </section>

      {/* 6. THƯƠNG HIỆU DƯỢC MỸ PHẨM UY TÍN */}
      <section className="max-w-7xl mx-auto px-6 mt-16">
        <h2 className="text-center text-xl font-extrabold text-gray-800 mb-6">
          10 Thương Hiệu Dược Mỹ Phẩm Đối Tác Chính Hãng
        </h2>
        <div className="grid grid-cols-2 sm:grid-cols-5 gap-4">
          {menuData.thuongHieu.map((th) => (
            <Link
              key={th.MaThuongHieu}
              to={`/san-pham?thuongHieu=${th.MaThuongHieu}`}
              className="bg-white border border-gray-200 rounded-xl p-4 flex flex-col items-center justify-center gap-2 hover:border-reu hover:shadow-sm transition"
            >
              <img
                src={th.LogoUrl}
                alt={th.TenThuongHieu}
                className="h-9 object-contain"
                onError={(e) => (e.currentTarget.style.display = 'none')}
              />
              <span className="text-xs font-bold text-xam-chu text-center">{th.TenThuongHieu}</span>
            </Link>
          ))}
        </div>
      </section>
    </div>
  );
}