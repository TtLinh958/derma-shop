import { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import api from '../services/api';
import { useApp } from '../context/AppContext';

export default function AuthPage() {
  const [cheDo, setCheDo] = useState('login'); // 'login' | 'register'
  const [form, setForm] = useState({
    hoTen: '',
    email: '',
    matKhau: '',
    soDienThoai: '',
    loaiDa: 'Da dầu',
    vanDeDaHienTai: '',
  });
  const [loi, setLoi] = useState('');
  const [dangGui, setDangGui] = useState(false);
  const { dangNhapLuu, hienThongBao } = useApp();
  const navigate = useNavigate();

  const xuLySubmit = async (e) => {
    e.preventDefault();
    setLoi('');
    setDangGui(true);
    try {
      const endpoint = cheDo === 'login' ? '/auth/login' : '/auth/register';
      const payload =
        cheDo === 'login'
          ? { email: form.email, matKhau: form.matKhau }
          : form;

      const res = await api.post(endpoint, payload);
      if (res.data?.success) {
        dangNhapLuu(res.data.token, res.data.nguoiDung);
        hienThongBao(res.data.message);
        navigate(res.data.nguoiDung.VaiTro === 'QUAN_TRI' ? '/admin' : '/');
      }
    } catch (err) {
      setLoi(err.response?.data?.message || 'Có lỗi xảy ra, vui lòng thử lại.');
    } finally {
      setDangGui(false);
    }
  };

  return (
    <div className="max-w-md mx-auto px-4 py-14">
      <div className="bg-white rounded-3xl shadow-md border border-gray-200 p-8">
        <div className="flex bg-pastel p-1 rounded-full mb-6">
          <button
            type="button"
            onClick={() => { setCheDo('login'); setLoi(''); }}
            className={`flex-1 py-2 text-sm font-bold rounded-full transition cursor-pointer ${
              cheDo === 'login' ? 'bg-reu text-white' : 'text-reu'
            }`}
          >
            Đăng nhập
          </button>
          <button
            type="button"
            onClick={() => { setCheDo('register'); setLoi(''); }}
            className={`flex-1 py-2 text-sm font-bold rounded-full transition cursor-pointer ${
              cheDo === 'register' ? 'bg-reu text-white' : 'text-reu'
            }`}
          >
            Đăng ký
          </button>
        </div>

        {loi && (
          <div className="mb-4 bg-red-50 border border-red-200 text-red-700 text-xs rounded-xl p-3">
            {loi}
          </div>
        )}

        <form onSubmit={xuLySubmit} className="space-y-4">
          {cheDo === 'register' && (
            <>
              <div>
                <label className="block text-xs font-bold text-xam-chu mb-1">Họ và tên *</label>
                <input
                  type="text"
                  required
                  value={form.hoTen}
                  onChange={(e) => setForm({ ...form, hoTen: e.target.value })}
                  className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2.5 text-sm focus:outline-none focus:border-reu"
                  placeholder="Nguyễn Thảo Vy"
                />
              </div>
              <div>
                <label className="block text-xs font-bold text-xam-chu mb-1">Số điện thoại</label>
                <input
                  type="text"
                  value={form.soDienThoai}
                  onChange={(e) => setForm({ ...form, soDienThoai: e.target.value })}
                  className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2.5 text-sm focus:outline-none focus:border-reu"
                  placeholder="0912345678"
                />
              </div>
            </>
          )}

          <div>
            <label className="block text-xs font-bold text-xam-chu mb-1">Email *</label>
            <input
              type="email"
              required
              value={form.email}
              onChange={(e) => setForm({ ...form, email: e.target.value })}
              className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2.5 text-sm focus:outline-none focus:border-reu"
              placeholder="email@gmail.com"
            />
          </div>

          <div>
            <label className="block text-xs font-bold text-xam-chu mb-1">Mật khẩu *</label>
            <input
              type="password"
              required
              value={form.matKhau}
              onChange={(e) => setForm({ ...form, matKhau: e.target.value })}
              className="w-full bg-kem border border-gray-200 rounded-xl px-3.5 py-2.5 text-sm focus:outline-none focus:border-reu"
              placeholder="Ít nhất 6 ký tự"
            />
          </div>

          {cheDo === 'register' && (
            <div className="bg-pastel/60 rounded-2xl p-3.5 space-y-3">
              <p className="text-xs font-bold text-reu">Hồ sơ làn da (giúp AI tư vấn chính xác hơn)</p>
              <select
                value={form.loaiDa}
                onChange={(e) => setForm({ ...form, loaiDa: e.target.value })}
                className="w-full bg-white border border-gray-200 rounded-xl px-3 py-2 text-sm"
              >
                <option value="Da dầu">Da dầu</option>
                <option value="Da khô">Da khô</option>
                <option value="Da hỗn hợp">Da hỗn hợp</option>
                <option value="Da nhạy cảm">Da nhạy cảm</option>
                <option value="Da thường">Da thường</option>
              </select>
              <input
                type="text"
                value={form.vanDeDaHienTai}
                onChange={(e) => setForm({ ...form, vanDeDaHienTai: e.target.value })}
                placeholder="VD: Mụn ẩn, thâm mụn, lỗ chân lông to..."
                className="w-full bg-white border border-gray-200 rounded-xl px-3 py-2 text-sm"
              />
            </div>
          )}

          <button
            type="submit"
            disabled={dangGui}
            className="w-full bg-reu text-white py-3 rounded-full font-bold text-sm hover:bg-reu-dam transition cursor-pointer disabled:opacity-50"
          >
            {dangGui ? 'Đang xử lý...' : cheDo === 'login' ? 'Đăng nhập' : 'Tạo tài khoản'}
          </button>
        </form>

        {cheDo === 'login' && (
          <div className="mt-5 text-xs text-xam-nhat bg-kem rounded-xl p-3 space-y-1">
            <p className="font-bold text-reu">Tài khoản mẫu để test nhanh:</p>
            <p>• Admin: <code>admin@dermashop.vn</code></p>
            <p>• Khách: <code>thaovy.le@gmail.com</code></p>
            <p>• Mật khẩu mẫu: <code>secret</code> (hoặc <code>123456</code> nếu bạn đã đổi)</p>
          </div>
        )}
      </div>
    </div>
  );
}