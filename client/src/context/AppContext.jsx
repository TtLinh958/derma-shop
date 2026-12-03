import { createContext, useContext, useEffect, useState } from 'react';
import api from '../services/api';

const AppContext = createContext();

export const AppProvider = ({ children }) => {
  // 1. Dữ liệu Mega Menu & Banner từ SQL Server / Redis
  const [menuData, setMenuData] = useState({
    banners: [],
    danhMuc: [],
    thuongHieu: [],
    vanDeDa: [],
    thanhPhan: [],
  });

  // 2. Tài khoản đang đăng nhập
  const [nguoiDung, setNguoiDung] = useState(() => {
    const saved = localStorage.getItem('derma_user');
    return saved ? JSON.parse(saved) : null;
  });

  // 3. Giỏ hàng lưu trong localStorage
  const [gioHang, setGioHang] = useState(() => {
    const saved = localStorage.getItem('derma_cart');
    return saved ? JSON.parse(saved) : [];
  });

  // 4. Thông báo nhanh (Toast)
  const [thongBao, setThongBao] = useState('');

  const hienThongBao = (msg) => {
    setThongBao(msg);
    setTimeout(() => setThongBao(''), 3000);
  };

  // Tải Mega Menu & Banner ngay khi mở web
  useEffect(() => {
    api
      .get('/noi-dung/menu-va-banner')
      .then((res) => {
        if (res.data?.success) setMenuData(res.data.duLieu);
      })
      .catch((err) => console.error('Lỗi tải menu:', err.message));
  }, []);

  // Tự động lưu giỏ hàng khi thay đổi
  useEffect(() => {
    localStorage.setItem('derma_cart', JSON.stringify(gioHang));
  }, [gioHang]);

  const dangNhapLuu = (token, user) => {
    localStorage.setItem('derma_token', token);
    localStorage.setItem('derma_user', JSON.stringify(user));
    setNguoiDung(user);
  };

  const dangXuat = () => {
    localStorage.removeItem('derma_token');
    localStorage.removeItem('derma_user');
    setNguoiDung(null);
    hienThongBao('Đã đăng xuất tài khoản.');
  };

  const themVaoGio = (sanPham, soLuong = 1) => {
    setGioHang((prev) => {
      const daCo = prev.find((i) => i.MaSanPham === sanPham.MaSanPham);
      if (daCo) {
        return prev.map((i) =>
          i.MaSanPham === sanPham.MaSanPham
            ? { ...i, soLuong: i.soLuong + soLuong }
            : i
        );
      }
      return [
        ...prev,
        {
          MaSanPham: sanPham.MaSanPham,
          TenSanPham: sanPham.TenSanPham,
          DuongDanSlug: sanPham.DuongDanSlug,
          GiaBan: Number(sanPham.GiaBan),
          HinhAnhUrl: sanPham.HinhAnhUrl,
          TenThuongHieu: sanPham.TenThuongHieu || '',
          soLuong,
        },
      ];
    });
    hienThongBao(`Đã thêm "${sanPham.TenSanPham}" vào giỏ hàng!`);
  };

  const capNhatSoLuongGio = (maSanPham, soLuongMoi) => {
    if (soLuongMoi <= 0) {
      setGioHang((prev) => prev.filter((i) => i.MaSanPham !== maSanPham));
      return;
    }
    setGioHang((prev) =>
      prev.map((i) => (i.MaSanPham === maSanPham ? { ...i, soLuong: soLuongMoi } : i))
    );
  };

  const xoaKhoiGio = (maSanPham) => {
    setGioHang((prev) => prev.filter((i) => i.MaSanPham !== maSanPham));
  };

  const xoaSachGio = () => setGioHang([]);

  const tongSoLuongGio = gioHang.reduce((sum, item) => sum + item.soLuong, 0);
  const tongTienGio = gioHang.reduce((sum, item) => sum + item.GiaBan * item.soLuong, 0);

  return (
    <AppContext.Provider
      value={{
        menuData,
        nguoiDung,
        setNguoiDung,
        dangNhapLuu,
        dangXuat,
        gioHang,
        themVaoGio,
        capNhatSoLuongGio,
        xoaKhoiGio,
        xoaSachGio,
        tongSoLuongGio,
        tongTienGio,
        thongBao,
        hienThongBao,
      }}
    >
      {children}
      {/* Thanh thông báo Toast nổi góc trên phải */}
      {thongBao && (
        <div className="fixed top-20 right-5 z-50 bg-reu text-white px-5 py-3 rounded-xl shadow-lg text-sm font-medium animate-bounce">
          {thongBao}
        </div>
      )}
    </AppContext.Provider>
  );
};

export const useApp = () => useContext(AppContext);