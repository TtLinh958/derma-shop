import { useState } from 'react';
import { Phone, Mail, MapPin, Send } from 'lucide-react';
import api from '../services/api';
import { useApp } from '../context/AppContext';

export default function ContactPage() {
  const { hienThongBao } = useApp();
  const [form, setForm] = useState({ hoTen: '', email: '', soDienThoai: '', tieuDe: '', noiDung: '' });
  const [daGui, setDaGui] = useState(false);

  const xuLyGui = async (e) => {
    e.preventDefault();
    try {
      const res = await api.post('/noi-dung/lien-he', form);
      if (res.data?.success) {
        setDaGui(true);
        hienThongBao(res.data.message);
        setForm({ hoTen: '', email: '', soDienThoai: '', tieuDe: '', noiDung: '' });
      }
    } catch (err) {
      hienThongBao(err.response?.data?.message || 'Lỗi gửi liên hệ.');
    }
  };

  return (
    <div className="max-w-5xl mx-auto px-4 sm:px-6 py-12 grid grid-cols-1 md:grid-cols-2 gap-8">
      <div className="bg-pastel rounded-3xl p-8 border border-pastel-dam space-y-5 h-fit">
        <h1 className="text-2xl font-extrabold text-reu">Liên Hệ Dược Sĩ Derma Shop</h1>
        <p className="text-sm text-xam-chu leading-relaxed">
          Bạn cần kiểm tra đơn hàng, tư vấn chuyên sâu cho làn da nhạy cảm hoặc xuất hóa đơn doanh nghiệp? Hãy để lại lời nhắn nhé!
        </p>
        <div className="space-y-3 text-sm text-reu font-medium pt-2">
          <p className="flex items-center gap-2.5"><MapPin className="w-4 h-4" /> 120 Nguyễn Huệ, Quận 1, TP. Hồ Chí Minh</p>
          <p className="flex items-center gap-2.5"><Phone className="w-4 h-4" /> Hotline: 1900 6868 (08:30 – 21:00)</p>
          <p className="flex items-center gap-2.5"><Mail className="w-4 h-4" /> duocsi@dermashop.vn</p>
        </div>
      </div>

      <form onSubmit={xuLyGui} className="bg-white rounded-3xl border border-gray-200 p-8 space-y-4">
        <h2 className="text-lg font-extrabold text-reu">Gửi Tin Nhắn</h2>
        {daGui && (
          <div className="bg-pastel text-reu text-xs font-bold p-3 rounded-xl">
            ✓ Đã gửi thành công! Dược sĩ Derma Shop sẽ liên hệ lại với bạn sớm nhất.
          </div>
        )}
        <input
          type="text" required placeholder="Họ và tên *" value={form.hoTen}
          onChange={(e) => setForm({ ...form, hoTen: e.target.value })}
          className="w-full bg-kem border border-gray-200 rounded-xl px-4 py-2.5 text-sm"
        />
        <div className="grid grid-cols-2 gap-3">
          <input
            type="text" required placeholder="Số điện thoại *" value={form.soDienThoai}
            onChange={(e) => setForm({ ...form, soDienThoai: e.target.value })}
            className="w-full bg-kem border border-gray-200 rounded-xl px-4 py-2.5 text-sm"
          />
          <input
            type="email" placeholder="Email" value={form.email}
            onChange={(e) => setForm({ ...form, email: e.target.value })}
            className="w-full bg-kem border border-gray-200 rounded-xl px-4 py-2.5 text-sm"
          />
        </div>
        <input
          type="text" placeholder="Chủ đề (VD: Tư vấn phác đồ, Đổi trả...)" value={form.tieuDe}
          onChange={(e) => setForm({ ...form, tieuDe: e.target.value })}
          className="w-full bg-kem border border-gray-200 rounded-xl px-4 py-2.5 text-sm"
        />
        <textarea
          rows={4} required placeholder="Nội dung cần hỗ trợ *" value={form.noiDung}
          onChange={(e) => setForm({ ...form, noiDung: e.target.value })}
          className="w-full bg-kem border border-gray-200 rounded-xl px-4 py-2.5 text-sm"
        />
        <button className="w-full bg-reu text-white py-3 rounded-full font-bold text-sm hover:bg-reu-dam flex items-center justify-center gap-2 cursor-pointer">
          <Send className="w-4 h-4" /> Gửi tin nhắn
        </button>
      </form>
    </div>
  );
}