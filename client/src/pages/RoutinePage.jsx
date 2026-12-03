import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { Sun, Moon, ShoppingBag, ChevronDown, ChevronUp } from 'lucide-react';
import api, { formatTien } from '../services/api';
import { useApp } from '../context/AppContext';

export default function RoutinePage() {
  const { themVaoGio, hienThongBao } = useApp();
  const [phacDos, setPhacDos] = useState([]);
  const [locCapDo, setLocCapDo] = useState('ALL');
  const [chiTietDangMo, setChiTietDangMo] = useState({}); // { [slug]: phacDoFull }

  useEffect(() => {
    api.get('/noi-dung/phac-do').then((res) => {
      if (res.data?.success) setPhacDos(res.data.duLieu);
    });
  }, []);

  const xemChiTiet = async (slug) => {
    if (chiTietDangMo[slug]) {
      const next = { ...chiTietDangMo };
      delete next[slug];
      setChiTietDangMo(next);
      return;
    }
    const res = await api.get(`/noi-dung/phac-do/${slug}`);
    if (res.data?.success) {
      setChiTietDangMo((prev) => ({ ...prev, [slug]: res.data.duLieu }));
    }
  };

  const danhSachLoc = phacDos.filter((p) => locCapDo === 'ALL' || p.CapDo === locCapDo);

  return (
    <div>
      {/* Hero Banner giống ảnh 3 bạn gửi */}
      <section className="bg-pastel py-16 px-6 text-center border-b border-pastel-dam">
        <p className="text-xs font-bold uppercase tracking-widest text-reu">Phác đồ da liễu khoa học</p>
        <h1 className="text-3xl sm:text-4xl font-extrabold text-reu mt-2 uppercase">
          Chăm Sóc Da Toàn Diện Bởi Các Chuyên Gia
        </h1>
        <p className="text-sm text-xam-chu max-w-2xl mx-auto mt-3 leading-relaxed">
          Mỗi sản phẩm không chỉ tương thích với làn da mà còn phối hợp nhịp nhàng Sáng / Tối không gây tương kỵ hoạt chất.
        </p>
        <div className="mt-6 flex justify-center gap-2">
          {[
            { id: 'ALL', label: 'Tất cả phác đồ' },
            { id: 'CO_BAN', label: 'Cơ bản (Người mới)' },
            { id: 'NANG_CAO', label: 'Nâng cao (Chuyên sâu)' },
          ].map((btn) => (
            <button
              key={btn.id}
              onClick={() => setLocCapDo(btn.id)}
              className={`px-5 py-2 rounded-full text-xs font-bold transition cursor-pointer ${
                locCapDo === btn.id ? 'bg-reu text-white' : 'bg-white text-reu border border-pastel-dam hover:bg-kem'
              }`}
            >
              {btn.label}
            </button>
          ))}
        </div>
      </section>

      <div className="max-w-5xl mx-auto px-4 sm:px-6 py-12 space-y-6">
        {danhSachLoc.map((pd) => {
          const full = chiTietDangMo[pd.DuongDanSlug];
          return (
            <div key={pd.MaPhacDo} className="bg-white rounded-3xl border border-gray-200 overflow-hidden shadow-2xs">
              <div className="p-6 flex flex-col md:flex-row gap-6 items-center">
                <img
                  src={pd.HinhAnhUrl}
                  alt={pd.TenPhacDo}
                  className="w-full md:w-48 h-40 object-cover rounded-2xl bg-pastel/40 shrink-0"
                />
                <div className="flex-1 space-y-2">
                  <div className="flex flex-wrap gap-2">
                    <span className="text-[11px] font-bold bg-pastel text-reu px-3 py-0.5 rounded-full">
                      {pd.CapDo === 'CO_BAN' ? 'Cơ bản' : 'Nâng cao'}
                    </span>
                    {pd.TenVanDeDa && (
                      <span className="text-[11px] font-semibold bg-kem text-xam-chu px-3 py-0.5 rounded-full border border-gray-200">
                        {pd.TenVanDeDa}
                      </span>
                    )}
                    {pd.DoTuoiPhuHop && (
                      <span className="text-[11px] text-xam-nhat px-2 py-0.5">Độ tuổi: {pd.DoTuoiPhuHop}</span>
                    )}
                  </div>
                  <h2 className="text-xl font-extrabold text-gray-800">{pd.TenPhacDo}</h2>
                  <p className="text-sm text-xam-chu leading-relaxed">{pd.MoTa}</p>
                  <button
                    onClick={() => xemChiTiet(pd.DuongDanSlug)}
                    className="mt-2 inline-flex items-center gap-1.5 text-sm font-bold text-reu hover:underline cursor-pointer"
                  >
                    {full ? (
                      <>Thu gọn các bước <ChevronUp className="w-4 h-4" /></>
                    ) : (
                      <>Xem chi tiết từng bước Sáng / Tối <ChevronDown className="w-4 h-4" /></>
                    )}
                  </button>
                </div>
              </div>

              {/* Xổ chi tiết các bước khi bấm */}
              {full && (
                <div className="bg-kem border-t border-gray-200 p-6 space-y-4">
                  {full.cacBuoc?.map((b) => (
                    <div
                      key={b.MaBuoc}
                      className="bg-white rounded-2xl p-4 border border-gray-200/80 flex flex-col sm:flex-row items-start sm:items-center gap-4"
                    >
                      <img src={b.HinhAnhUrl} alt={b.TenSanPham} className="w-16 h-16 rounded-xl object-cover shrink-0" />
                      <div className="flex-1">
                        <div className="flex items-center gap-2 text-xs font-bold text-reu">
                          {b.BuoiSuDung === 'SANG' ? <Sun className="w-3.5 h-3.5" /> : <Moon className="w-3.5 h-3.5" />}
                          <span>{b.TenBuoc}</span>
                        </div>
                        <Link to={`/san-pham/${b.DuongDanSlug}`} className="font-bold text-sm text-gray-800 hover:text-reu">
                          {b.TenSanPham}
                        </Link>
                        <p className="text-xs text-xam-nhat mt-0.5">{b.HuongDanBuoc}</p>
                      </div>
                      <span className="font-extrabold text-reu text-sm shrink-0">{formatTien(b.GiaBan)}</span>
                    </div>
                  ))}
                  <div className="flex justify-end pt-2">
                    <button
                      onClick={() => {
                        full.cacBuoc?.forEach((b) => themVaoGio(b, 1));
                        hienThongBao(`Đã thêm trọn bộ "${full.TenPhacDo}" vào giỏ!`);
                      }}
                      className="bg-reu text-white px-6 py-2.5 rounded-full text-sm font-bold hover:bg-reu-dam flex items-center gap-2 cursor-pointer"
                    >
                      <ShoppingBag className="w-4 h-4" /> Mua trọn bộ phác đồ
                    </button>
                  </div>
                </div>
              )}
            </div>
          );
        })}
      </div>
    </div>
  );
}