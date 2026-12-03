import { Link } from 'react-router-dom';
import { ShoppingBag, Star } from 'lucide-react';
import { formatTien } from '../services/api';
import { useApp } from '../context/AppContext';

export default function ProductCard({ sanPham }) {
  const { themVaoGio } = useApp();
  const phanTramGiam =
    sanPham.GiaGoc && sanPham.GiaGoc > sanPham.GiaBan
      ? Math.round(((sanPham.GiaGoc - sanPham.GiaBan) / sanPham.GiaGoc) * 100)
      : 0;

  return (
    <div className="group bg-white rounded-2xl border border-gray-200/80 overflow-hidden hover:shadow-lg hover:border-pastel-dam transition flex flex-col">
      {/* Ảnh sản phẩm */}
      <Link to={`/san-pham/${sanPham.DuongDanSlug}`} className="relative block aspect-square bg-pastel/40 overflow-hidden">
        <img
          src={sanPham.HinhAnhUrl}
          alt={sanPham.TenSanPham}
          className="w-full h-full object-cover group-hover:scale-105 transition duration-500"
          loading="lazy"
        />
        <div className="absolute top-3 left-3 flex flex-col gap-1.5">
          {sanPham.LaBanChay && (
            <span className="bg-reu text-white text-[11px] font-semibold px-2.5 py-0.5 rounded-full">
              Bán chạy
            </span>
          )}
          {phanTramGiam > 0 && (
            <span className="bg-pastel text-reu text-[11px] font-bold px-2.5 py-0.5 rounded-full">
              -{phanTramGiam}%
            </span>
          )}
        </div>
      </Link>

      {/* Thông tin */}
      <div className="p-4 flex-1 flex flex-col justify-between">
        <div>
          <p className="text-[11px] font-bold uppercase tracking-wider text-xam-nhat">
            {sanPham.TenThuongHieu} {sanPham.DungTich ? `• ${sanPham.DungTich}` : ''}
          </p>
          <Link
            to={`/san-pham/${sanPham.DuongDanSlug}`}
            className="mt-1 font-semibold text-gray-800 text-sm line-clamp-2 hover:text-reu transition block min-h-[40px]"
          >
            {sanPham.TenSanPham}
          </Link>

          {/* Đánh giá sao */}
          <div className="flex items-center gap-1 mt-2 text-xs text-xam-nhat">
            <Star className="w-3.5 h-3.5 fill-amber-400 text-amber-400" />
            <span className="font-semibold text-gray-700">
              {sanPham.DiemDanhGia ? Number(sanPham.DiemDanhGia).toFixed(1) : '5.0'}
            </span>
            <span>({sanPham.SoLuotDanhGia || 0})</span>
          </div>
        </div>

        {/* Giá & Nút thêm giỏ */}
        <div className="mt-4 pt-3 border-t border-gray-100 flex items-center justify-between gap-2">
          <div>
            <p className="text-base font-extrabold text-reu">{formatTien(sanPham.GiaBan)}</p>
            {sanPham.GiaGoc > sanPham.GiaBan && (
              <p className="text-xs text-gray-400 line-through">{formatTien(sanPham.GiaGoc)}</p>
            )}
          </div>
          <button
            onClick={() => themVaoGio(sanPham, 1)}
            disabled={sanPham.SoLuongTon <= 0}
            className="w-9 h-9 rounded-full bg-pastel text-reu hover:bg-reu hover:text-white transition flex items-center justify-center cursor-pointer disabled:opacity-40"
            title="Thêm vào giỏ hàng"
          >
            <ShoppingBag className="w-4 h-4" />
          </button>
        </div>
      </div>
    </div>
  );
}