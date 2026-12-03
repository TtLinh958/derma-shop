import { useEffect, useState } from 'react';
import { useParams, Link } from 'react-router-dom';
import { ShoppingBag, AlertTriangle, CheckCircle2, Star, Minus, Plus } from 'lucide-react';
import api, { formatTien } from '../services/api';
import { useApp } from '../context/AppContext';

export default function ProductDetailPage() {
  const { slug } = useParams();
  const { themVaoGio, nguoiDung, hienThongBao } = useApp();
  const [sanPham, setSanPham] = useState(null);
  const [soLuong, setSoLuong] = useState(1);
  const [tab, setTab] = useState('huongdan');
  const [soSao, setSoSao] = useState(5);
  const [binhLuan, setBinhLuan] = useState('');

  const taiChiTiet = () => {
    api.get(`/san-pham/${slug}`).then((res) => {
      if (res.data?.success) setSanPham(res.data.duLieu);
    });
  };

  useEffect(() => {
    taiChiTiet();
    window.scrollTo(0, 0);
  }, [slug]);

  const guiDanhGia = async (e) => {
    e.preventDefault();
    try {
      await api.post('/don-hang/danh-gia', {
        maSanPham: sanPham.MaSanPham,
        soSao,
        binhLuan,
      });
      hienThongBao('Cảm ơn bạn đã gửi đánh giá!');
      setBinhLuan('');
      taiChiTiet();
    } catch (err) {
      hienThongBao(err.response?.data?.message || 'Lỗi gửi đánh giá.');
    }
  };

  if (!sanPham) {
    return <div className="max-w-6xl mx-auto p-12 text-center text-xam-nhat">Đang tải thông tin sản phẩm...</div>;
  }

  return (
    <div className="max-w-6xl mx-auto px-4 sm:px-6 py-10">
      {/* Breadcrumb */}
      <div className="text-xs text-xam-nhat mb-6 flex items-center gap-2">
        <Link to="/" className="hover:text-reu">Trang chủ</Link> /
        <Link to={`/san-pham?danhMuc=${sanPham.SlugDanhMuc}`} className="hover:text-reu">{sanPham.TenDanhMuc}</Link> /
        <span className="text-gray-700 font-medium">{sanPham.TenSanPham}</span>
      </div>

      {/* Khối trên: Ảnh + Thông tin mua */}
      <div className="bg-white rounded-3xl border border-gray-200 p-6 sm:p-8 grid grid-cols-1 md:grid-cols-2 gap-10">
        <img
          src={sanPham.HinhAnhUrl}
          alt={sanPham.TenSanPham}
          className="w-full aspect-square object-cover rounded-2xl bg-pastel/30"
        />

        <div className="flex flex-col justify-between space-y-5">
          <div>
            <span className="inline-block bg-pastel text-reu text-xs font-bold px-3 py-1 rounded-full uppercase">
              {sanPham.TenThuongHieu} • {sanPham.QuocGia}
            </span>
            <h1 className="text-2xl sm:text-3xl font-extrabold text-gray-800 mt-3 leading-snug">
              {sanPham.TenSanPham}
            </h1>
            <p className="text-sm text-xam-chu mt-3 leading-relaxed">{sanPham.MoTaNgan}</p>

            {/* Giá & Tồn kho */}
            <div className="mt-5 p-4 bg-kem rounded-2xl flex items-baseline gap-3">
              <span className="text-3xl font-extrabold text-reu">{formatTien(sanPham.GiaBan)}</span>
              {sanPham.GiaGoc > sanPham.GiaBan && (
                <span className="text-sm text-gray-400 line-through">{formatTien(sanPham.GiaGoc)}</span>
              )}
              <span className="ml-auto text-xs font-semibold text-green-700 flex items-center gap-1">
                <CheckCircle2 className="w-4 h-4" />
                {sanPham.SoLuongTon > 0 ? `Còn ${sanPham.SoLuongTon} sản phẩm` : 'Tạm hết hàng'}
              </span>
            </div>

            {/* Phù hợp tình trạng da */}
            {sanPham.vanDeDaPhuHop?.length > 0 && (
              <div className="mt-5">
                <p className="text-xs font-bold uppercase text-xam-nhat mb-2">Phù hợp với tình trạng da:</p>
                <div className="flex flex-wrap gap-2">
                  {sanPham.vanDeDaPhuHop.map((v) => (
                    <Link
                      key={v.MaVanDeDa}
                      to={`/san-pham?vanDeDa=${v.DuongDanSlug}`}
                      className="text-xs bg-pastel text-reu font-semibold px-3 py-1 rounded-full hover:bg-reu hover:text-white transition"
                    >
                      {v.TenVanDeDa}
                    </Link>
                  ))}
                </div>
              </div>
            )}
          </div>

          {/* Chọn số lượng & Thêm vào giỏ */}
          <div className="flex items-center gap-4 pt-4 border-t border-gray-100">
            <div className="flex items-center border border-gray-300 rounded-full">
              <button
                onClick={() => setSoLuong((q) => Math.max(1, q - 1))}
                className="p-2.5 hover:text-reu cursor-pointer"
              >
                <Minus className="w-4 h-4" />
              </button>
              <span className="px-4 font-bold text-sm">{soLuong}</span>
              <button
                onClick={() => setSoLuong((q) => Math.min(sanPham.SoLuongTon || 1, q + 1))}
                className="p-2.5 hover:text-reu cursor-pointer"
              >
                <Plus className="w-4 h-4" />
              </button>
            </div>

            <button
              onClick={() => themVaoGio(sanPham, soLuong)}
              disabled={sanPham.SoLuongTon <= 0}
              className="flex-1 bg-reu text-white py-3.5 px-6 rounded-full font-bold text-sm hover:bg-reu-dam transition flex items-center justify-center gap-2 cursor-pointer disabled:opacity-50"
            >
              <ShoppingBag className="w-4 h-4" /> Thêm vào giỏ hàng
            </button>
          </div>
        </div>
      </div>

      {/* Hoạt chất chính & Cảnh báo tương kỵ */}
      {sanPham.thanhPhanChinh?.length > 0 && (
        <div className="mt-8 bg-white rounded-3xl border border-gray-200 p-6 sm:p-8">
          <h2 className="text-lg font-extrabold text-reu mb-4">Hoạt Chất Chính & Lưu Ý Tương Kỵ</h2>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            {sanPham.thanhPhanChinh.map((tp) => (
              <div key={tp.MaThanhPhan} className="bg-kem rounded-2xl p-4 border border-pastel-dam">
                <div className="flex items-center justify-between">
                  <h3 className="font-bold text-reu text-sm">
                    {tp.TenThanhPhan} {tp.TenThuongGoi ? `(${tp.TenThuongGoi})` : ''}
                  </h3>
                  {tp.NongDo && (
                    <span className="text-xs bg-pastel text-reu font-bold px-2.5 py-0.5 rounded-full">
                      {tp.NongDo}
                    </span>
                  )}
                </div>
                <p className="text-xs text-xam-chu mt-2 leading-relaxed">{tp.CongDung}</p>
                {tp.CanhBaoTuongKy && (
                  <p className="mt-2.5 text-xs text-amber-800 bg-amber-50 border border-amber-200 rounded-xl p-2.5 flex gap-2">
                    <AlertTriangle className="w-4 h-4 shrink-0 mt-0.5" />
                    <span>{tp.CanhBaoTuongKy}</span>
                  </p>
                )}
              </div>
            ))}
          </div>
        </div>
      )}

      {/* 3 Tab: Hướng dẫn sử dụng / Bảng thành phần / Đánh giá */}
      <div className="mt-8 bg-white rounded-3xl border border-gray-200 p-6 sm:p-8">
        <div className="flex gap-6 border-b border-gray-200 mb-6 text-sm font-bold">
          {[
            { id: 'huongdan', label: 'Hướng dẫn sử dụng' },
            { id: 'thanhphan', label: 'Bảng thành phần đầy đủ' },
            { id: 'danhgia', label: `Đánh giá (${sanPham.danhGia?.length || 0})` },
          ].map((t) => (
            <button
              key={t.id}
              onClick={() => setTab(t.id)}
              className={`pb-3 border-b-2 transition cursor-pointer ${
                tab === t.id ? 'border-reu text-reu' : 'border-transparent text-xam-nhat hover:text-reu'
              }`}
            >
              {t.label}
            </button>
          ))}
        </div>

        {tab === 'huongdan' && (
          <p className="text-sm text-xam-chu leading-relaxed whitespace-pre-line">{sanPham.HuongDanSuDung}</p>
        )}

        {tab === 'thanhphan' && (
          <p className="text-sm text-xam-chu leading-relaxed bg-kem p-4 rounded-xl">
            {sanPham.BangThanhPhanDayDu}
          </p>
        )}

        {tab === 'danhgia' && (
          <div className="space-y-6">
            {nguoiDung ? (
              <form onSubmit={guiDanhGia} className="bg-pastel/50 rounded-2xl p-4 space-y-3">
                <p className="text-sm font-bold text-reu">Viết đánh giá của bạn</p>
                <div className="flex gap-1">
                  {[1, 2, 3, 4, 5].map((s) => (
                    <button key={s} type="button" onClick={() => setSoSao(s)} className="cursor-pointer">
                      <Star className={`w-5 h-5 ${s <= soSao ? 'fill-amber-400 text-amber-400' : 'text-gray-300'}`} />
                    </button>
                  ))}
                </div>
                <textarea
                  rows={2}
                  value={binhLuan}
                  onChange={(e) => setBinhLuan(e.target.value)}
                  placeholder="Chia sẻ trải nghiệm thực tế của làn da bạn sau khi dùng sản phẩm..."
                  className="w-full bg-white border border-gray-200 rounded-xl p-3 text-sm focus:outline-none focus:border-reu"
                  required
                />
                <button className="bg-reu text-white px-5 py-2 rounded-full text-xs font-bold hover:bg-reu-dam cursor-pointer">
                  Gửi đánh giá
                </button>
              </form>
            ) : (
              <p className="text-sm text-xam-nhat">
                Vui lòng <Link to="/dang-nhap" className="text-reu font-bold underline">đăng nhập</Link> để viết đánh giá.
              </p>
            )}

            <div className="space-y-4">
              {sanPham.danhGia?.map((dg) => (
                <div key={dg.MaDanhGia} className="border-b border-gray-100 pb-4">
                  <div className="flex items-center justify-between">
                    <div>
                      <span className="font-bold text-sm text-gray-800">{dg.HoTen}</span>
                      {dg.LoaiDa && (
                        <span className="ml-2 text-[11px] bg-pastel text-reu px-2 py-0.5 rounded-full">
                          {dg.LoaiDa}
                        </span>
                      )}
                    </div>
                    <div className="flex">
                      {[...Array(dg.SoSao)].map((_, i) => (
                        <Star key={i} className="w-3.5 h-3.5 fill-amber-400 text-amber-400" />
                      ))}
                    </div>
                  </div>
                  <p className="text-sm text-xam-chu mt-2">{dg.BinhLuan}</p>
                </div>
              ))}
            </div>
          </div>
        )}
      </div>
    </div>
  );
}