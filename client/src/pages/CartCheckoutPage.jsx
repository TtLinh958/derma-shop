import { useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { Trash2, Minus, Plus, Tag, CheckCircle2, ShoppingBag } from 'lucide-react';
import api, { formatTien } from '../services/api';
import { useApp } from '../context/AppContext';

export default function CartCheckoutPage() {
  const { gioHang, capNhatSoLuongGio, xoaKhoiGio, xoaSachGio, tongTienGio, nguoiDung, hienThongBao } = useApp();
  const navigate = useNavigate();

  const [maCode, setMaCode] = useState('');
  const [voucherHopLe, setVoucherHopLe] = useState(null);
  const [loiVoucher, setLoiVoucher] = useState('');
  const [form, setForm] = useState({
    tenNguoiNhan: nguoiDung?.HoTen || '',
    soDienThoaiNhan: nguoiDung?.SoDienThoai || '',
    diaChiGiaoHang: nguoiDung?.DiaChi || '',
    phuongThucThanhToan: 'COD',
    ghiChu: '',
  });
  const [dangDat, setDangDat] = useState(false);
  const [donThanhCong, setDonThanhCong] = useState(null);

  const apDungVoucher = async () => {
    setLoiVoucher('');
    setVoucherHopLe(null);
    if (!maCode.trim()) return;
    try {
      const res = await api.post('/don-hang/kiem-tra-voucher', {
        maCode: maCode.trim(),
        tongTienHang: tongTienGio,
      });
      if (res.data?.success) {
        setVoucherHopLe(res.data.duLieu);
        hienThongBao(res.data.message);
      }
    } catch (err) {
      setLoiVoucher(err.response?.data?.message || 'Mã giảm giá không hợp lệ.');
    }
  };

  const tienGiam = voucherHopLe ? voucherHopLe.tienGiamGia : 0;
  const thanhTien = Math.max(0, tongTienGio - tienGiam);
  const phiShip = thanhTien >= 500000 || thanhTien === 0 ? 0 : 25000;

  const datHang = async (e) => {
    e.preventDefault();
    if (!nguoiDung) {
      hienThongBao('Vui lòng đăng nhập để đặt hàng!');
      navigate('/dang-nhap');
      return;
    }

    setDangDat(true);
    try {
      const res = await api.post('/don-hang', {
        sanPhamDat: gioHang.map((item) => ({ maSanPham: item.MaSanPham, soLuong: item.soLuong })),
        maCodeGiamGia: voucherHopLe?.maCode || null,
        ...form,
      });
      if (res.data?.success) {
        setDonThanhCong(res.data.duLieu);
        xoaSachGio();
        hienThongBao('Đặt hàng thành công!');
      }
    } catch (err) {
      hienThongBao(err.response?.data?.message || 'Lỗi đặt hàng.');
    } finally {
      setDangDat(false);
    }
  };

  // Màn hình xác nhận đặt hàng thành công
  if (donThanhCong) {
    return (
      <div className="max-w-xl mx-auto px-6 py-16 text-center">
        <div className="bg-white rounded-3xl border border-pastel-dam p-10 shadow-sm space-y-4">
          <CheckCircle2 className="w-16 h-16 text-reu mx-auto" />
          <h1 className="text-2xl font-extrabold text-reu">Đặt Hàng Thành Công!</h1>
          <p className="text-sm text-xam-chu">
            Mã đơn hàng của bạn là <strong className="text-reu">{donThanhCong.MaCodeDonHang}</strong>.
          </p>
          <p className="text-lg font-extrabold text-gray-800">
            Tổng thanh toán: {formatTien(donThanhCong.ThanhTien)}
          </p>
          <div className="pt-4 flex justify-center gap-3">
            <Link to="/tai-khoan" className="bg-reu text-white px-6 py-2.5 rounded-full text-sm font-bold">
              Xem đơn hàng của tôi
            </Link>
            <Link to="/san-pham" className="bg-pastel text-reu px-6 py-2.5 rounded-full text-sm font-bold">
              Tiếp tục mua sắm
            </Link>
          </div>
        </div>
      </div>
    );
  }

  if (gioHang.length === 0) {
    return (
      <div className="max-w-xl mx-auto px-6 py-20 text-center space-y-4">
        <ShoppingBag className="w-14 h-14 text-reu/40 mx-auto" />
        <h2 className="text-2xl font-extrabold text-reu">Giỏ hàng của bạn đang trống</h2>
        <p className="text-sm text-xam-nhat">Hãy khám phá các sản phẩm dược mỹ phẩm hoặc thử Skin Quiz nhé!</p>
        <Link to="/san-pham" className="inline-block bg-reu text-white px-6 py-3 rounded-full text-sm font-bold">
          Khám phá sản phẩm ngay
        </Link>
      </div>
    );
  }

  return (
    <div className="max-w-7xl mx-auto px-4 sm:px-6 py-10">
      <h1 className="text-2xl sm:text-3xl font-extrabold text-reu mb-8">Giỏ Hàng & Thanh Toán</h1>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
        {/* CỘT TRÁI: DANH SÁCH SẢN PHẨM TRONG GIỎ */}
        <div className="lg:col-span-2 space-y-4">
          {gioHang.map((item) => (
            <div
              key={item.MaSanPham}
              className="bg-white rounded-2xl border border-gray-200 p-4 flex items-center gap-4"
            >
              <img
                src={item.HinhAnhUrl}
                alt={item.TenSanPham}
                className="w-20 h-20 rounded-xl object-cover bg-pastel/40 shrink-0"
              />
              <div className="flex-1 min-w-0">
                <p className="text-[11px] font-bold uppercase text-xam-nhat">{item.TenThuongHieu}</p>
                <Link to={`/san-pham/${item.DuongDanSlug}`} className="font-bold text-gray-800 text-sm hover:text-reu">
                  {item.TenSanPham}
                </Link>
                <p className="text-reu font-extrabold text-sm mt-1">{formatTien(item.GiaBan)}</p>
              </div>
              <div className="flex items-center border border-gray-200 rounded-full">
                <button
                  onClick={() => capNhatSoLuongGio(item.MaSanPham, item.soLuong - 1)}
                  className="p-2 hover:text-reu cursor-pointer"
                >
                  <Minus className="w-3.5 h-3.5" />
                </button>
                <span className="px-3 text-sm font-bold">{item.soLuong}</span>
                <button
                  onClick={() => capNhatSoLuongGio(item.MaSanPham, item.soLuong + 1)}
                  className="p-2 hover:text-reu cursor-pointer"
                >
                  <Plus className="w-3.5 h-3.5" />
                </button>
              </div>
              <button
                onClick={() => xoaKhoiGio(item.MaSanPham)}
                className="p-2 text-gray-400 hover:text-red-500 cursor-pointer"
              >
                <Trash2 className="w-4 h-4" />
              </button>
            </div>
          ))}
        </div>

        {/* CỘT PHẢI: MÃ GIẢM GIÁ & THÔNG TIN GIAO HÀNG */}
        <div className="bg-white rounded-3xl border border-gray-200 p-6 h-fit space-y-5">
          <h3 className="font-extrabold text-reu text-lg">Tóm Tắt Đơn Hàng</h3>

          {/* Nhập mã giảm giá */}
          <div>
            <label className="text-xs font-bold text-xam-chu flex items-center gap-1 mb-1.5">
              <Tag className="w-3.5 h-3.5 text-reu" /> Mã giảm giá (VD: WELCOME10, DERMA50K)
            </label>
            <div className="flex gap-2">
              <input
                type="text"
                value={maCode}
                onChange={(e) => setMaCode(e.target.value)}
                placeholder="Nhập mã voucher..."
                className="flex-1 bg-kem border border-gray-200 rounded-xl px-3 py-2 text-sm uppercase"
              />
              <button
                type="button"
                onClick={apDungVoucher}
                className="bg-pastel text-reu font-bold px-4 py-2 rounded-xl text-xs hover:bg-pastel-dam cursor-pointer"
              >
                Áp dụng
              </button>
            </div>
            {loiVoucher && <p className="text-xs text-red-600 mt-1">{loiVoucher}</p>}
            {voucherHopLe && (
              <p className="text-xs text-green-700 font-semibold mt-1">
                ✓ Đã giảm {formatTien(voucherHopLe.tienGiamGia)} ({voucherHopLe.maCode})
              </p>
            )}
          </div>

          <div className="border-y border-gray-100 py-4 space-y-2 text-sm">
            <div className="flex justify-between text-xam-chu">
              <span>Tạm tính</span>
              <span>{formatTien(tongTienGio)}</span>
            </div>
            <div className="flex justify-between text-green-700">
              <span>Giảm giá Voucher</span>
              <span>-{formatTien(tienGiam)}</span>
            </div>
            <div className="flex justify-between text-xam-chu">
              <span>Phí vận chuyển</span>
              <span>{phiShip === 0 ? 'Miễn phí' : formatTien(phiShip)}</span>
            </div>
            <div className="flex justify-between text-base font-extrabold text-reu pt-2 border-t border-gray-100">
              <span>Tổng thanh toán</span>
              <span>{formatTien(thanhTien + phiShip)}</span>
            </div>
          </div>

          {/* Form địa chỉ giao hàng */}
          <form onSubmit={datHang} className="space-y-3">
            <input
              type="text"
              required
              value={form.tenNguoiNhan}
              onChange={(e) => setForm({ ...form, tenNguoiNhan: e.target.value })}
              placeholder="Họ tên người nhận *"
              className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2.5 text-sm"
            />
            <input
              type="text"
              required
              value={form.soDienThoaiNhan}
              onChange={(e) => setForm({ ...form, soDienThoaiNhan: e.target.value })}
              placeholder="Số điện thoại nhận hàng *"
              className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2.5 text-sm"
            />
            <input
              type="text"
              required
              value={form.diaChiGiaoHang}
              onChange={(e) => setForm({ ...form, diaChiGiaoHang: e.target.value })}
              placeholder="Địa chỉ giao hàng chi tiết *"
              className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2.5 text-sm"
            />
            <select
              value={form.phuongThucThanhToan}
              onChange={(e) => setForm({ ...form, phuongThucThanhToan: e.target.value })}
              className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2.5 text-sm"
            >
              <option value="COD">Thanh toán tiền mặt khi nhận hàng (COD)</option>
              <option value="CHUYEN_KHOAN">Chuyển khoản ngân hàng / VietQR</option>
            </select>
            <textarea
              rows={2}
              value={form.ghiChu}
              onChange={(e) => setForm({ ...form, ghiChu: e.target.value })}
              placeholder="Ghi chú giao hàng (tùy chọn)..."
              className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2 text-sm"
            />
            <button
              type="submit"
              disabled={dangDat}
              className="w-full bg-reu text-white py-3.5 rounded-full font-bold text-sm hover:bg-reu-dam transition cursor-pointer disabled:opacity-50"
            >
              {dangDat ? 'Đang tạo đơn hàng...' : `Đặt hàng ngay (${formatTien(thanhTien + phiShip)})`}
            </button>
          </form>
        </div>
      </div>
    </div>
  );
}