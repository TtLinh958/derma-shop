import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import api, { formatTien } from '../services/api';
import { useApp } from '../context/AppContext';

export default function AccountPage() {
  const { nguoiDung, setNguoiDung, hienThongBao } = useApp();
  const [donHangs, setDonHangs] = useState([]);
  const [hoSo, setHoSo] = useState({
    hoTen: nguoiDung?.HoTen || '',
    soDienThoai: nguoiDung?.SoDienThoai || '',
    diaChi: nguoiDung?.DiaChi || '',
    loaiDa: nguoiDung?.LoaiDa || 'Da dầu',
    vanDeDaHienTai: nguoiDung?.VanDeDaHienTai || '',
  });

  useEffect(() => {
    if (!nguoiDung) return;
    api.get('/auth/me').then((res) => {
      if (res.data?.success) {
        const u = res.data.nguoiDung;
        setHoSo({
          hoTen: u.HoTen || '',
          soDienThoai: u.SoDienThoai || '',
          diaChi: u.DiaChi || '',
          loaiDa: u.LoaiDa || 'Da dầu',
          vanDeDaHienTai: u.VanDeDaHienTai || '',
        });
      }
    });
    api.get('/don-hang/cua-toi').then((res) => {
      if (res.data?.success) setDonHangs(res.data.duLieu);
    });
  }, [nguoiDung]);

  const luuHoSo = async (e) => {
    e.preventDefault();
    try {
      const res = await api.put('/auth/profile', hoSo);
      if (res.data?.success) {
        setNguoiDung(res.data.nguoiDung);
        localStorage.setItem('derma_user', JSON.stringify(res.data.nguoiDung));
        hienThongBao('Đã cập nhật hồ sơ làn da thành công!');
      }
    } catch {
      hienThongBao('Lỗi cập nhật hồ sơ.');
    }
  };

  if (!nguoiDung) {
    return (
      <div className="max-w-md mx-auto py-20 text-center">
        <p className="text-xam-chu mb-4">Vui lòng đăng nhập để xem hồ sơ và đơn hàng.</p>
        <Link to="/dang-nhap" className="bg-reu text-white px-6 py-2.5 rounded-full text-sm font-bold">
          Đăng nhập ngay
        </Link>
      </div>
    );
  }

  return (
    <div className="max-w-6xl mx-auto px-4 sm:px-6 py-10 grid grid-cols-1 lg:grid-cols-3 gap-8">
      {/* Cột trái: Hồ sơ làn da */}
      <form onSubmit={luuHoSo} className="bg-white rounded-3xl border border-gray-200 p-6 h-fit space-y-4">
        <h2 className="text-lg font-extrabold text-reu">Hồ Sơ & Làn Da Của Bạn</h2>
        <p className="text-xs text-xam-nhat">Trợ lý AI sẽ tự động đọc hồ sơ làn da này để tư vấn chính xác nhất cho bạn.</p>
        <input
          type="text"
          value={hoSo.hoTen}
          onChange={(e) => setHoSo({ ...hoSo, hoTen: e.target.value })}
          placeholder="Họ tên"
          className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2 text-sm"
        />
        <input
          type="text"
          value={hoSo.soDienThoai}
          onChange={(e) => setHoSo({ ...hoSo, soDienThoai: e.target.value })}
          placeholder="Số điện thoại"
          className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2 text-sm"
        />
        <input
          type="text"
          value={hoSo.diaChi}
          onChange={(e) => setHoSo({ ...hoSo, diaChi: e.target.value })}
          placeholder="Địa chỉ giao hàng mặc định"
          className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2 text-sm"
        />
        <select
          value={hoSo.loaiDa}
          onChange={(e) => setHoSo({ ...hoSo, loaiDa: e.target.value })}
          className="w-full bg-pastel/50 border border-pastel-dam rounded-xl px-3.5 py-2 text-sm font-medium text-reu"
        >
          <option value="Da dầu">Loại da: Da dầu</option>
          <option value="Da khô">Loại da: Da khô</option>
          <option value="Da hỗn hợp">Loại da: Da hỗn hợp</option>
          <option value="Da nhạy cảm">Loại da: Da nhạy cảm</option>
          <option value="Da thường">Loại da: Da thường</option>
        </select>
        <textarea
          rows={2}
          value={hoSo.vanDeDaHienTai}
          onChange={(e) => setHoSo({ ...hoSo, vanDeDaHienTai: e.target.value })}
          placeholder="Vấn đề da hiện tại (VD: Mụn ẩn, thâm đỏ, lỗ chân lông to...)"
          className="w-full bg-pastel/50 border border-pastel-dam rounded-xl px-3.5 py-2 text-sm"
        />
        <button className="w-full bg-reu text-white py-2.5 rounded-full text-sm font-bold hover:bg-reu-dam cursor-pointer">
          Lưu thay đổi
        </button>
      </form>

      {/* Cột phải: Lịch sử đơn hàng */}
      <div className="lg:col-span-2 space-y-4">
        <h2 className="text-lg font-extrabold text-reu">Lịch Sử Đơn Hàng ({donHangs.length})</h2>
        {donHangs.length === 0 ? (
          <div className="bg-white rounded-2xl border border-gray-200 p-8 text-center text-sm text-xam-nhat">
            Bạn chưa có đơn hàng nào.
          </div>
        ) : (
          donHangs.map((dh) => (
            <div key={dh.MaDonHang} className="bg-white rounded-2xl border border-gray-200 p-5 space-y-3">
              <div className="flex flex-wrap items-center justify-between gap-2 pb-3 border-b border-gray-100">
                <div>
                  <span className="font-extrabold text-reu text-sm">{dh.MaCodeDonHang}</span>
                  <span className="ml-3 text-xs text-xam-nhat">
                    {new Date(dh.NgayDatHang).toLocaleDateString('vi-VN')}
                  </span>
                </div>
                <span className="text-xs font-bold bg-pastel text-reu px-3 py-1 rounded-full">
                  {dh.TrangThaiDonHang}
                </span>
              </div>
              <div className="space-y-2">
                {dh.chiTiet?.map((ct) => (
                  <div key={ct.MaChiTiet} className="flex justify-between text-sm text-xam-chu">
                    <span>{ct.TenSanPham} × {ct.SoLuong}</span>
                    <span className="font-semibold">{formatTien(ct.DonGiaLucMua * ct.SoLuong)}</span>
                  </div>
                ))}
              </div>
              <div className="pt-2 border-t border-gray-100 flex justify-between items-center text-sm">
                <span className="text-xam-nhat">{dh.PhuongThucThanhToan} • {dh.TrangThaiThanhToan}</span>
                <span className="font-extrabold text-reu text-base">Tổng: {formatTien(dh.ThanhTien)}</span>
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}