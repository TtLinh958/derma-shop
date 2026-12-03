import { useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { Search, ShoppingBag, User, ChevronDown, ShieldCheck, LogOut } from 'lucide-react';
import { useApp } from '../context/AppContext';

export default function Navbar() {
  const { menuData, nguoiDung, dangXuat, tongSoLuongGio } = useApp();
  const [moMegaMenu, setMoMegaMenu] = useState(false);
  const [moTimKiem, setMoTimKiem] = useState(false);
  const [tuKhoa, setTuKhoa] = useState('');
  const navigate = useNavigate();

  const xuLyTimKiem = (e) => {
    e.preventDefault();
    if (tuKhoa.trim()) {
      navigate(`/san-pham?tuKhoa=${encodeURIComponent(tuKhoa.trim())}`);
      setMoTimKiem(false);
      setTuKhoa('');
    }
  };

  return (
    <header className="sticky top-0 z-40 bg-white/95 backdrop-blur border-b border-gray-200 shadow-xs">
      {/* Thanh thông báo ưu đãi phía trên màu xanh rêu */}
      <div className="bg-reu text-kem text-xs text-center py-1.5 px-4 tracking-wide">
        Miễn phí vận chuyển toàn quốc cho đơn từ 500.000đ • Nhập mã <span className="font-bold underline">WELCOME10</span> giảm ngay 10%
      </div>

      <div className="max-w-7xl mx-auto px-4 sm:px-6 h-16 flex items-center justify-between gap-4">
        {/* Logo DERMA SHOP */}
        <Link to="/" className="flex flex-col leading-none">
          <span className="text-xl sm:text-2xl font-extrabold tracking-widest text-reu">
            DERMA SHOP
          </span>
          <span className="text-[10px] tracking-[0.25em] text-xam-nhat uppercase mt-0.5">
            Clinical Skincare
          </span>
        </Link>

        {/* Menu chính giống bố cục thanh lịch bạn chọn */}
        <nav className="hidden lg:flex items-center gap-7 text-sm font-semibold text-xam-chu">
          <Link to="/" className="hover:text-reu transition">TRANG CHỦ</Link>

          {/* Mục SẢN PHẨM kèm Mega Menu 4 cột */}
          <div
            className="relative py-5"
            onMouseEnter={() => setMoMegaMenu(true)}
            onMouseLeave={() => setMoMegaMenu(false)}
          >
            <Link
              to="/san-pham"
              className="flex items-center gap-1 hover:text-reu transition"
            >
              SẢN PHẨM <ChevronDown className="w-4 h-4" />
            </Link>

            {moMegaMenu && (
              <div className="fixed left-1/2 -translate-x-1/2 top-[92px] w-[92vw] max-w-6xl bg-white rounded-2xl shadow-2xl border border-gray-200 overflow-hidden grid grid-cols-4 z-50">
                {/* Cột 1: THƯƠNG HIỆU */}
                <div className="bg-pastel/60 p-6">
                  <h4 className="text-xs font-bold tracking-wider text-reu uppercase mb-3">
                    THƯƠNG HIỆU UY TÍN
                  </h4>
                  <ul className="space-y-2 text-sm font-normal text-xam-chu">
                    {menuData.thuongHieu.map((th) => (
                      <li key={th.MaThuongHieu}>
                        <Link
                          to={`/san-pham?thuongHieu=${th.MaThuongHieu}`}
                          onClick={() => setMoMegaMenu(false)}
                          className="hover:text-reu hover:font-semibold transition block"
                        >
                          {th.TenThuongHieu}
                        </Link>
                      </li>
                    ))}
                  </ul>
                </div>

                {/* Cột 2: TÌNH TRẠNG / VẤN ĐỀ DA */}
                <div className="bg-white p-6">
                  <h4 className="text-xs font-bold tracking-wider text-reu uppercase mb-3">
                    TÌNH TRẠNG DA
                  </h4>
                  <ul className="space-y-2 text-sm font-normal text-xam-chu">
                    {menuData.vanDeDa.map((v) => (
                      <li key={v.MaVanDeDa}>
                        <Link
                          to={`/san-pham?vanDeDa=${v.DuongDanSlug}`}
                          onClick={() => setMoMegaMenu(false)}
                          className="hover:text-reu hover:font-semibold transition block"
                        >
                          {v.TenVanDeDa}
                        </Link>
                      </li>
                    ))}
                  </ul>
                </div>

                {/* Cột 3: NHU CẦU / DANH MỤC */}
                <div className="bg-pastel/60 p-6">
                  <h4 className="text-xs font-bold tracking-wider text-reu uppercase mb-3">
                    NHU CẦU SẢN PHẨM
                  </h4>
                  <ul className="space-y-2 text-sm font-normal text-xam-chu">
                    {menuData.danhMuc.map((dm) => (
                      <li key={dm.MaDanhMuc}>
                        <Link
                          to={`/san-pham?danhMuc=${dm.DuongDanSlug}`}
                          onClick={() => setMoMegaMenu(false)}
                          className="hover:text-reu hover:font-semibold transition block"
                        >
                          {dm.TenDanhMuc}
                        </Link>
                      </li>
                    ))}
                    <li>
                      <Link
                        to="/san-pham?banChay=true"
                        onClick={() => setMoMegaMenu(false)}
                        className="text-reu font-bold hover:underline block pt-1"
                      >
                        ★ Sản phẩm bán chạy
                      </Link>
                    </li>
                  </ul>
                </div>

                {/* Cột 4: THÀNH PHẦN HOẠT CHẤT */}
                <div className="bg-white p-6">
                  <h4 className="text-xs font-bold tracking-wider text-reu uppercase mb-3">
                    THÀNH PHẦN HOẠT CHẤT
                  </h4>
                  <ul className="space-y-2 text-sm font-normal text-xam-chu max-h-80 overflow-y-auto">
                    {menuData.thanhPhan.map((tp) => (
                      <li key={tp.MaThanhPhan}>
                        <Link
                          to={`/san-pham?thanhPhan=${encodeURIComponent(tp.TenThanhPhan)}`}
                          onClick={() => setMoMegaMenu(false)}
                          className="hover:text-reu hover:font-semibold transition block"
                        >
                          {tp.TenThanhPhan} {tp.TenThuongGoi ? `(${tp.TenThuongGoi})` : ''}
                        </Link>
                      </li>
                    ))}
                  </ul>
                </div>
              </div>
            )}
          </div>

          <Link to="/routine" className="hover:text-reu transition">ROUTINE</Link>
          <Link to="/skin-quiz" className="text-reu bg-pastel px-3 py-1.5 rounded-full hover:bg-pastel-dam transition">
            SKIN QUIZ
          </Link>
          <Link to="/blog" className="hover:text-reu transition">BLOG</Link>
          <Link to="/lien-he" className="hover:text-reu transition">LIÊN HỆ</Link>
        </nav>

        {/* Cụm công cụ bên phải: Tìm kiếm, Tài khoản, Giỏ hàng */}
        <div className="flex items-center gap-3">
          <button
            onClick={() => setMoTimKiem(!moTimKiem)}
            className="w-9 h-9 rounded-full bg-pastel/80 text-reu flex items-center justify-center hover:bg-pastel-dam transition cursor-pointer"
            title="Tìm kiếm sản phẩm"
          >
            <Search className="w-4 h-4" />
          </button>

          {nguoiDung ? (
            <div className="flex items-center gap-2">
              {nguoiDung.VaiTro === 'QUAN_TRI' && (
                <Link
                  to="/admin"
                  className="hidden sm:flex items-center gap-1 text-xs font-semibold bg-amber-100 text-amber-900 px-3 py-1.5 rounded-full hover:bg-amber-200 transition"
                >
                  <ShieldCheck className="w-3.5 h-3.5" /> Admin
                </Link>
              )}
              <Link
                to="/tai-khoan"
                className="text-xs sm:text-sm font-medium text-xam-chu hover:text-reu flex items-center gap-1.5 px-2.5 py-1.5 rounded-full border border-gray-200"
              >
                <User className="w-4 h-4 text-reu" />
                <span className="hidden md:inline max-w-[110px] truncate">{nguoiDung.HoTen}</span>
              </Link>
              <button
                onClick={dangXuat}
                className="p-2 text-gray-500 hover:text-red-600 transition cursor-pointer"
                title="Đăng xuất"
              >
                <LogOut className="w-4 h-4" />
              </button>
            </div>
          ) : (
            <Link
              to="/dang-nhap"
              className="text-sm font-medium text-reu border border-reu/30 px-3.5 py-1.5 rounded-full hover:bg-pastel transition"
            >
              Đăng nhập
            </Link>
          )}

          <Link
            to="/gio-hang"
            className="relative flex items-center gap-2 bg-reu text-white px-4 py-2 rounded-full text-sm font-semibold hover:bg-reu-dam transition"
          >
            <ShoppingBag className="w-4 h-4" />
            <span className="hidden sm:inline">Giỏ hàng</span>
            {tongSoLuongGio > 0 && (
              <span className="absolute -top-1.5 -right-1.5 bg-red-500 text-white text-[11px] font-bold w-5 h-5 rounded-full flex items-center justify-center">
                {tongSoLuongGio}
              </span>
            )}
          </Link>
        </div>
      </div>

      {/* Thanh tìm kiếm trượt xuống khi bấm kính lúp */}
      {moTimKiem && (
        <form onSubmit={xuLyTimKiem} className="bg-pastel/70 border-t border-gray-200 py-3 px-4">
          <div className="max-w-2xl mx-auto flex gap-2">
            <input
              type="text"
              value={tuKhoa}
              onChange={(e) => setTuKhoa(e.target.value)}
              placeholder="Tìm sữa rửa mặt, BHA 2%, Retinol Obagi, kem chống nắng..."
              className="flex-1 bg-white border border-gray-300 rounded-full px-4 py-2 text-sm focus:outline-none focus:border-reu"
              autoFocus
            />
            <button
              type="submit"
              className="bg-reu text-white px-5 py-2 rounded-full text-sm font-semibold hover:bg-reu-dam cursor-pointer"
            >
              Tìm kiếm
            </button>
          </div>
        </form>
      )}
    </header>
  );
}