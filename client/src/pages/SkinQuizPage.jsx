import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { Sparkles, ArrowLeft, ArrowRight, ShoppingBag, RotateCcw, Sun, Moon, Check } from 'lucide-react';
import api, { formatTien } from '../services/api';
import { useApp } from '../context/AppContext';

export default function SkinQuizPage() {
  const { nguoiDung, themVaoGio, hienThongBao } = useApp();
  const [cauHois, setCauHois] = useState([]);
  const [buoc, setBuoc] = useState(0); // 0..N-1 là câu hỏi, N là màn hình nhập SĐT, N+1 là Kết quả
  const [daChon, setDaChon] = useState({}); // { [MaCauHoi]: [MaDapAn, ...] }
  const [soDienThoai, setSoDienThoai] = useState(nguoiDung?.SoDienThoai || '');
  const [ketQua, setKetQua] = useState(null);
  const [dangXuLy, setDangXuLy] = useState(false);

  useEffect(() => {
    api.get('/noi-dung/skin-quiz').then((res) => {
      if (res.data?.success) setCauHois(res.data.duLieu);
    });
  }, []);

  if (cauHois.length === 0) {
    return <div className="py-24 text-center text-xam-nhat">Đang tải bộ câu hỏi Skin Quiz...</div>;
  }

  const tongCau = cauHois.length;
  const chonDapAn = (cauHoi, maDapAn) => {
    setDaChon((prev) => {
      const cu = prev[cauHoi.MaCauHoi] || [];
      if (cauHoi.LoaiCauHoi === 'CHON_NHIEU') {
        const moi = cu.includes(maDapAn) ? cu.filter((id) => id !== maDapAn) : [...cu, maDapAn];
        return { ...prev, [cauHoi.MaCauHoi]: moi };
      }
      return { ...prev, [cauHoi.MaCauHoi]: [maDapAn] };
    });

    // Nếu là câu chọn 1 đáp án -> tự động chuyển mượt sang câu tiếp theo sau 250ms
    if (cauHoi.LoaiCauHoi === 'CHON_MOT') {
      setTimeout(() => setBuoc((b) => Math.min(tongCau, b + 1)), 220);
    }
  };

  const nopBai = async (boQuaSDT = false) => {
    setDangXuLy(true);
    try {
      const danhSachMaDapAn = Object.values(daChon).flat();
      const res = await api.post('/noi-dung/skin-quiz/submit', {
        danhSachMaDapAn,
        soDienThoai: boQuaSDT ? null : soDienThoai || null,
        maNguoiDung: nguoiDung?.MaNguoiDung || null,
      });
      if (res.data?.success) {
        setKetQua(res.data.duLieu);
        setBuoc(tongCau + 1);
      }
    } catch (err) {
      hienThongBao(err.response?.data?.message || 'Lỗi phân tích Skin Quiz.');
    } finally {
      setDangXuLy(false);
    }
  };

  const muaTronBo = () => {
    if (!ketQua?.phacDo?.cacBuoc) return;
    ketQua.phacDo.cacBuoc.forEach((b) => {
      themVaoGio({
        MaSanPham: b.MaSanPham,
        TenSanPham: b.TenSanPham,
        DuongDanSlug: b.DuongDanSlug,
        GiaBan: b.GiaBan,
        HinhAnhUrl: b.HinhAnhUrl,
        TenThuongHieu: b.TenThuongHieu,
      });
    });
    hienThongBao(`Đã thêm trọn bộ ${ketQua.phacDo.cacBuoc.length} sản phẩm phác đồ vào giỏ!`);
  };

  // MÀN HÌNH 3: KẾT QUẢ PHÁC ĐỒ CÁ NHÂN HÓA
  if (buoc === tongCau + 1 && ketQua) {
    const { phacDo, loiKhuyen } = ketQua;
    const tongGiaBo = (phacDo.cacBuoc || []).reduce((s, b) => s + Number(b.GiaBan), 0);

    return (
      <div className="max-w-5xl mx-auto px-4 sm:px-6 py-12 space-y-8">
        <div className="bg-pastel rounded-3xl border border-pastel-dam p-8 text-center space-y-3">
          <span className="inline-flex items-center gap-1.5 bg-white text-reu text-xs font-bold px-3.5 py-1.5 rounded-full">
            <Sparkles className="w-3.5 h-3.5" /> Phác đồ dành riêng cho làn da của bạn
          </span>
          <h1 className="text-2xl sm:text-4xl font-extrabold text-reu">{phacDo.TenPhacDo}</h1>
          <p className="text-sm text-xam-chu max-w-2xl mx-auto leading-relaxed">{phacDo.MoTa}</p>
          <div className="bg-white/90 rounded-2xl p-4 max-w-3xl mx-auto text-sm text-gray-700 text-left border border-pastel-dam mt-4">
            <strong className="text-reu">💡 Nhận xét chuyên gia: </strong>
            {loiKhuyen}
          </div>
          <div className="pt-4 flex flex-wrap justify-center gap-3">
            <button
              onClick={muaTronBo}
              className="bg-reu text-white px-7 py-3 rounded-full font-bold text-sm hover:bg-reu-dam transition flex items-center gap-2 cursor-pointer"
            >
              <ShoppingBag className="w-4 h-4" /> Mua trọn bộ phác đồ ({formatTien(tongGiaBo)})
            </button>
            <button
              onClick={() => { setBuoc(0); setDaChon({}); setKetQua(null); }}
              className="bg-white text-reu border border-reu/30 px-5 py-3 rounded-full font-bold text-sm hover:bg-kem flex items-center gap-2 cursor-pointer"
            >
              <RotateCcw className="w-4 h-4" /> Làm lại Quiz
            </button>
          </div>
        </div>

        {/* Chi tiết từng bước trong phác đồ */}
        <div className="space-y-4">
          <h2 className="text-xl font-extrabold text-reu">Chi Tiết Các Bước Sáng & Tối</h2>
          {phacDo.cacBuoc?.map((b) => (
            <div
              key={b.MaBuoc}
              className="bg-white rounded-2xl border border-gray-200 p-5 flex flex-col sm:flex-row items-start sm:items-center gap-5"
            >
              <img
                src={b.HinhAnhUrl}
                alt={b.TenSanPham}
                className="w-24 h-24 rounded-2xl object-cover bg-pastel/40 shrink-0"
              />
              <div className="flex-1">
                <div className="flex flex-wrap items-center gap-2 mb-1">
                  <span className="inline-flex items-center gap-1 text-[11px] font-bold bg-pastel text-reu px-2.5 py-0.5 rounded-full">
                    {b.BuoiSuDung === 'SANG' ? <Sun className="w-3 h-3" /> : <Moon className="w-3 h-3" />}
                    {b.BuoiSuDung === 'SANG' ? 'Buổi Sáng' : b.BuoiSuDung === 'TOI' ? 'Buổi Tối' : 'Sáng & Tối'}
                  </span>
                  <span className="text-xs font-bold text-xam-nhat">{b.TenBuoc}</span>
                </div>
                <Link to={`/san-pham/${b.DuongDanSlug}`} className="font-bold text-gray-800 hover:text-reu">
                  {b.TenSanPham}
                </Link>
                <p className="text-xs text-xam-chu mt-1">{b.HuongDanBuoc}</p>
              </div>
              <div className="flex sm:flex-col items-center sm:items-end gap-2 w-full sm:w-auto justify-between">
                <span className="font-extrabold text-reu text-base">{formatTien(b.GiaBan)}</span>
                <button
                  onClick={() => themVaoGio(b, 1)}
                  className="bg-pastel hover:bg-reu text-reu hover:text-white px-4 py-2 rounded-full text-xs font-bold transition cursor-pointer"
                >
                  + Thêm lẻ
                </button>
              </div>
            </div>
          ))}
        </div>
      </div>
    );
  }

  // MÀN HÌNH 2: BƯỚC CUỐI NHẬP SỐ ĐIỆN THOẠI (GIỐNG ẢNH 4 BẠN GỬI)
  if (buoc === tongCau) {
    return (
      <div className="min-h-[75vh] bg-gradient-to-b from-pastel/70 to-kem flex items-center justify-center px-4 py-16">
        <div className="max-w-xl w-full bg-white/90 backdrop-blur rounded-3xl border border-pastel-dam p-8 sm:p-12 text-center shadow-lg space-y-5">
          <h1 className="text-2xl sm:text-3xl font-extrabold text-reu leading-snug uppercase">
            Bạn đã sẵn sàng xem phác đồ điều trị được tạo riêng cho mình chưa?
          </h1>
          <p className="text-sm text-xam-chu">
            Nhập số điện thoại để lưu kết quả và nhận tư vấn trực tiếp từ Dược sĩ Derma Shop (hoặc bấm Bỏ qua để xem ngay).
          </p>
          <input
            type="text"
            value={soDienThoai}
            onChange={(e) => setSoDienThoai(e.target.value)}
            placeholder="Nhập số điện thoại của bạn..."
            className="w-full max-w-sm mx-auto block bg-white border border-gray-300 rounded-full px-5 py-3 text-sm text-center focus:outline-none focus:border-reu"
          />
          <div className="flex justify-center gap-3 pt-2">
            <button
              onClick={() => nopBai(true)}
              disabled={dangXuLy}
              className="px-7 py-2.5 rounded-full border border-reu/40 text-reu font-bold text-sm hover:bg-pastel transition cursor-pointer"
            >
              Bỏ qua
            </button>
            <button
              onClick={() => nopBai(false)}
              disabled={dangXuLy}
              className="px-8 py-2.5 rounded-full bg-reu text-white font-bold text-sm hover:bg-reu-dam transition cursor-pointer disabled:opacity-50"
            >
              {dangXuLy ? 'Đang phân tích...' : 'Xem phác đồ'}
            </button>
          </div>
          <button
            onClick={() => setBuoc(tongCau - 1)}
            className="text-xs text-xam-nhat hover:text-reu underline cursor-pointer"
          >
            ← Quay lại câu cuối
          </button>
        </div>
      </div>
    );
  }

  // MÀN HÌNH 1: CHUỖI CÂU HỎI CHẤM TRÒN TIẾN TRÌNH (GIỐNG ẢNH 1 BẠN GỬI)
  const cauHienTai = cauHois[buoc];
  const dapAnDangChon = daChon[cauHienTai.MaCauHoi] || [];

  return (
    <div className="min-h-[78vh] bg-gradient-to-b from-pastel/75 to-kem px-4 py-12">
      <div className="max-w-3xl mx-auto">
        {/* Thanh tiến trình chấm tròn nối đường kẻ ngang */}
        <div className="flex items-center justify-between mb-12 relative">
          <div className="absolute left-0 right-0 top-1/2 -translate-y-1/2 h-0.5 bg-gray-300 -z-0" />
          {cauHois.map((c, idx) => (
            <button
              key={c.MaCauHoi}
              onClick={() => idx <= buoc && setBuoc(idx)}
              className={`relative z-10 w-6 h-6 rounded-full border-2 flex items-center justify-center transition ${
                idx < buoc
                  ? 'bg-reu border-reu text-white cursor-pointer'
                  : idx === buoc
                  ? 'bg-reu border-reu scale-125 shadow-md'
                  : 'bg-white border-gray-400'
              }`}
            >
              {idx < buoc && <Check className="w-3.5 h-3.5" />}
            </button>
          ))}
        </div>

        {/* Nội dung câu hỏi */}
        <div className="text-center mb-8">
          <p className="text-xs font-bold uppercase tracking-widest text-reu mb-2">
            Câu {buoc + 1} / {tongCau}
          </p>
          <h1 className="text-2xl sm:text-3xl font-extrabold text-gray-800">
            {cauHienTai.NoiDungCauHoi}
          </h1>
          {cauHienTai.MoTaThem && (
            <p className="text-sm text-xam-chu mt-2 max-w-xl mx-auto">{cauHienTai.MoTaThem}</p>
          )}
        </div>

        {/* Danh sách các nút đáp án */}
        <div className="max-w-xl mx-auto space-y-3">
          {cauHienTai.cacDapAn?.map((da) => {
            const active = dapAnDangChon.includes(da.MaDapAn);
            return (
              <button
                key={da.MaDapAn}
                onClick={() => chonDapAn(cauHienTai, da.MaDapAn)}
                className={`w-full py-4 px-6 rounded-2xl text-sm font-semibold transition border cursor-pointer flex items-center justify-between ${
                  active
                    ? 'bg-reu text-white border-reu shadow-md'
                    : 'bg-white/90 hover:bg-pastel text-gray-800 border-gray-200'
                }`}
              >
                <span className="text-left">{da.NoiDungDapAn}</span>
                {active && <Check className="w-4 h-4 shrink-0" />}
              </button>
            );
          })}
        </div>

        {/* Điều hướng Quay lại / Tiếp theo */}
        <div className="max-w-xl mx-auto mt-8 flex justify-between items-center">
          <button
            onClick={() => setBuoc((b) => Math.max(0, b - 1))}
            disabled={buoc === 0}
            className="text-sm font-bold text-xam-chu hover:text-reu flex items-center gap-1 disabled:opacity-30 cursor-pointer"
          >
            <ArrowLeft className="w-4 h-4" /> Quay lại
          </button>

          <button
            onClick={() => setBuoc((b) => Math.min(tongCau, b + 1))}
            disabled={dapAnDangChon.length === 0}
            className="bg-reu text-white px-6 py-2.5 rounded-full text-sm font-bold hover:bg-reu-dam flex items-center gap-1.5 disabled:opacity-40 cursor-pointer"
          >
            {buoc === tongCau - 1 ? 'Hoàn tất' : 'Tiếp theo'} <ArrowRight className="w-4 h-4" />
          </button>
        </div>
      </div>
    </div>
  );
}