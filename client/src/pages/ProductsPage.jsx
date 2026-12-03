import { useEffect, useState } from 'react';
import { useSearchParams } from 'react-router-dom';
import { SlidersHorizontal, RotateCcw } from 'lucide-react';
import api from '../services/api';
import { useApp } from '../context/AppContext';
import ProductCard from '../components/ProductCard';

export default function ProductsPage() {
  const { menuData } = useApp();
  const [searchParams, setSearchParams] = useSearchParams();
  const [sanPhams, setSanPhams] = useState([]);
  const [phanTrang, setPhanTrang] = useState({ trangHienTai: 1, tongSoTrang: 1, tongSanPham: 0 });
  const [cacheInfo, setCacheInfo] = useState(null);
  const [dangTai, setDangTai] = useState(true);

  const tuKhoa = searchParams.get('tuKhoa') || '';
  const danhMuc = searchParams.get('danhMuc') || '';
  const thuongHieu = searchParams.get('thuongHieu') || '';
  const vanDeDa = searchParams.get('vanDeDa') || '';
  const thanhPhan = searchParams.get('thanhPhan') || '';
  const banChay = searchParams.get('banChay') || '';
  const sapXep = searchParams.get('sapXep') || 'vi_tri';
  const trang = Number(searchParams.get('trang') || 1);

  const capNhatLoc = (key, value) => {
    const next = new URLSearchParams(searchParams);
    if (value) next.set(key, value);
    else next.delete(key);
    next.set('trang', '1');
    setSearchParams(next);
  };

  useEffect(() => {
    setDangTai(true);
    const query = searchParams.toString();
    api
      .get(`/san-pham?${query}`)
      .then((res) => {
        if (res.data?.success) {
          setSanPhams(res.data.duLieu);
          setPhanTrang(res.data.phanTrang);
          setCacheInfo({ nguon: res.data.nguonDuLieu, ms: res.data.thoiGianXuLyMs });
        }
      })
      .finally(() => setDangTai(false));
  }, [searchParams]);

  return (
    <div className="max-w-7xl mx-auto px-4 sm:px-6 py-10">
      {/* Tiêu đề & Thanh sắp xếp */}
      <div className="flex flex-wrap items-center justify-between gap-4 pb-6 border-b border-gray-200">
        <div>
          <h1 className="text-2xl sm:text-3xl font-extrabold text-reu">Cửa Hàng Dược Mỹ Phẩm</h1>
          <p className="text-sm text-xam-nhat mt-1">
            Tìm thấy <strong className="text-gray-800">{phanTrang.tongSanPham}</strong> sản phẩm phù hợp
            {cacheInfo && (
              <span className="ml-2 text-xs bg-pastel text-reu px-2.5 py-0.5 rounded-full font-semibold">
                ⚡ {cacheInfo.nguon} • {cacheInfo.ms}ms
              </span>
            )}
          </p>
        </div>

        <div className="flex items-center gap-3">
          <select
            value={sapXep}
            onChange={(e) => capNhatLoc('sapXep', e.target.value)}
            className="bg-white border border-gray-300 rounded-xl px-3.5 py-2 text-sm text-gray-700 focus:outline-none focus:border-reu"
          >
            <option value="vi_tri">Sắp xếp: Nổi bật</option>
            <option value="gia_tang">Giá: Thấp đến Cao</option>
            <option value="gia_giam">Giá: Cao đến Thấp</option>
            <option value="moi_nhat">Mới nhất</option>
          </select>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-4 gap-8 mt-8">
        {/* CỘT TRÁI: BỘ LỌC 4 CHIỀU */}
        <aside className="bg-white rounded-2xl border border-gray-200 p-5 h-fit space-y-6">
          <div className="flex items-center justify-between">
            <h3 className="font-bold text-reu flex items-center gap-2 text-sm uppercase tracking-wider">
              <SlidersHorizontal className="w-4 h-4" /> Bộ Lọc 4 Chiều
            </h3>
            <button
              onClick={() => setSearchParams({})}
              className="text-xs text-xam-nhat hover:text-reu flex items-center gap-1 cursor-pointer"
            >
              <RotateCcw className="w-3.5 h-3.5" /> Đặt lại
            </button>
          </div>

          {/* 1. Lọc theo Nhu cầu / Danh mục */}
          <div>
            <label className="block text-xs font-bold uppercase text-gray-600 mb-2">Danh mục / Nhu cầu</label>
            <select
              value={danhMuc}
              onChange={(e) => capNhatLoc('danhMuc', e.target.value)}
              className="w-full bg-kem border border-gray-200 rounded-xl px-3 py-2 text-sm"
            >
              <option value="">Tất cả danh mục</option>
              {menuData.danhMuc.map((dm) => (
                <option key={dm.MaDanhMuc} value={dm.DuongDanSlug}>{dm.TenDanhMuc}</option>
              ))}
            </select>
          </div>

          {/* 2. Lọc theo Tình trạng da */}
          <div>
            <label className="block text-xs font-bold uppercase text-gray-600 mb-2">Tình trạng / Vấn đề da</label>
            <select
              value={vanDeDa}
              onChange={(e) => capNhatLoc('vanDeDa', e.target.value)}
              className="w-full bg-kem border border-gray-200 rounded-xl px-3 py-2 text-sm"
            >
              <option value="">Tất cả tình trạng da</option>
              {menuData.vanDeDa.map((v) => (
                <option key={v.MaVanDeDa} value={v.DuongDanSlug}>{v.TenVanDeDa}</option>
              ))}
            </select>
          </div>

          {/* 3. Lọc theo Hoạt chất */}
          <div>
            <label className="block text-xs font-bold uppercase text-gray-600 mb-2">Thành phần hoạt chất</label>
            <select
              value={thanhPhan}
              onChange={(e) => capNhatLoc('thanhPhan', e.target.value)}
              className="w-full bg-kem border border-gray-200 rounded-xl px-3 py-2 text-sm"
            >
              <option value="">Tất cả hoạt chất</option>
              {menuData.thanhPhan.map((tp) => (
                <option key={tp.MaThanhPhan} value={tp.TenThanhPhan}>
                  {tp.TenThanhPhan} ({tp.TenThuongGoi})
                </option>
              ))}
            </select>
          </div>

          {/* 4. Lọc theo Thương hiệu */}
          <div>
            <label className="block text-xs font-bold uppercase text-gray-600 mb-2">Thương hiệu</label>
            <select
              value={thuongHieu}
              onChange={(e) => capNhatLoc('thuongHieu', e.target.value)}
              className="w-full bg-kem border border-gray-200 rounded-xl px-3 py-2 text-sm"
            >
              <option value="">Tất cả 10 thương hiệu</option>
              {menuData.thuongHieu.map((th) => (
                <option key={th.MaThuongHieu} value={String(th.MaThuongHieu)}>{th.TenThuongHieu}</option>
              ))}
            </select>
          </div>

          {/* Chỉ hiện sản phẩm bán chạy */}
          <label className="flex items-center gap-2 text-sm text-xam-chu cursor-pointer">
            <input
              type="checkbox"
              checked={banChay === 'true'}
              onChange={(e) => capNhatLoc('banChay', e.target.checked ? 'true' : '')}
              className="accent-reu w-4 h-4"
            />
            Chỉ hiện sản phẩm bán chạy
          </label>
        </aside>

        {/* CỘT PHẢI: LƯỚI SẢN PHẨM */}
        <div className="lg:col-span-3">
          {tuKhoa && (
            <p className="mb-4 text-sm text-xam-chu">
              Kết quả tìm kiếm cho từ khóa: <strong className="text-reu">"{tuKhoa}"</strong>
            </p>
          )}

          {dangTai ? (
            <div className="grid grid-cols-2 md:grid-cols-3 gap-5">
              {[...Array(6)].map((_, i) => (
                <div key={i} className="h-80 bg-white rounded-2xl animate-pulse border border-gray-100" />
              ))}
            </div>
          ) : sanPhams.length === 0 ? (
            <div className="bg-white rounded-2xl p-12 text-center border border-gray-200">
              <p className="text-gray-600 font-medium">Không tìm thấy sản phẩm khớp bộ lọc hiện tại.</p>
              <button
                onClick={() => setSearchParams({})}
                className="mt-4 bg-reu text-white px-5 py-2 rounded-full text-sm font-semibold cursor-pointer"
              >
                Xem toàn bộ sản phẩm
              </button>
            </div>
          ) : (
            <>
              <div className="grid grid-cols-2 md:grid-cols-3 gap-5">
                {sanPhams.map((sp) => (
                  <ProductCard key={sp.MaSanPham} sanPham={sp} />
                ))}
              </div>

              {/* Phân trang */}
              {phanTrang.tongSoTrang > 1 && (
                <div className="flex justify-center gap-2 mt-10">
                  {Array.from({ length: phanTrang.tongSoTrang }, (_, idx) => idx + 1).map((soTrang) => (
                    <button
                      key={soTrang}
                      onClick={() => {
                        const next = new URLSearchParams(searchParams);
                        next.set('trang', String(soTrang));
                        setSearchParams(next);
                        window.scrollTo({ top: 0, behavior: 'smooth' });
                      }}
                      className={`w-10 h-10 rounded-full text-sm font-bold cursor-pointer transition ${
                        trang === soTrang
                          ? 'bg-reu text-white'
                          : 'bg-white border border-gray-200 text-xam-chu hover:bg-pastel'
                      }`}
                    >
                      {soTrang}
                    </button>
                  ))}
                </div>
              )}
            </>
          )}
        </div>
      </div>
    </div>
  );
}