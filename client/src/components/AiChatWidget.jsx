import { useEffect, useRef, useState } from 'react';
import { Link } from 'react-router-dom';
import { MessageCircle, X, Send, Sparkles, Trash2, ShoppingBag, BookOpen } from 'lucide-react';
import api, { formatTien } from '../services/api';
import { useApp } from '../context/AppContext';

const CAU_HOI_GOI_Y = [
  'Da dầu mụn ẩn dưới 1 triệu nên dùng sản phẩm nào?',
  'BHA 2% có dùng chung buổi tối với Retinol được không?',
  'Mẹ bầu bị mụn dùng sản phẩm nào an toàn?',
];

export default function AiChatWidget() {
  const { themVaoGio } = useApp();
  const [dangMo, setDangMo] = useState(false);
  const [tinNhanNhap, setTinNhanNhap] = useState('');
  const [dangTraLoi, setDangTraLoi] = useState(false);
  const [lichSu, setLichSu] = useState([]);
  const cuoiKhungRef = useRef(null);

  // Tạo hoặc lấy sessionId bền vững để Redis nhớ mạch trò chuyện
  const [sessionId] = useState(() => {
    const cu = localStorage.getItem('derma_chat_session');
    if (cu) return cu;
    const moi = `sess_${Date.now()}_${Math.random().toString(36).slice(2, 8)}`;
    localStorage.setItem('derma_chat_session', moi);
    return moi;
  });

  // Tải lịch sử hội thoại từ Redis khi mở khung chat lần đầu
  useEffect(() => {
    if (!dangMo) return;
    api
      .get(`/chat/lich-su/${sessionId}`)
      .then((res) => {
        if (res.data?.success && res.data.duLieu?.length > 0) {
          setLichSu(res.data.duLieu);
        }
      })
      .catch(() => {});
  }, [dangMo, sessionId]);

  useEffect(() => {
    cuoiKhungRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [lichSu, dangTraLoi]);

  const guiCauHoi = async (noiDung) => {
    const cauHoi = (noiDung ?? tinNhanNhap).trim();
    if (!cauHoi || dangTraLoi) return;

    setTinNhanNhap('');
    setLichSu((prev) => [...prev, { role: 'user', text: cauHoi }]);
    setDangTraLoi(true);

    try {
      const res = await api.post('/chat', { tinNhan: cauHoi, sessionId });
      if (res.data?.success) {
        const { cauTraLoi, sanPhamGoiY, nguonTrichDan } = res.data.duLieu;
        setLichSu((prev) => [
          ...prev,
          { role: 'assistant', text: cauTraLoi, sanPhamGoiY, nguonTrichDan },
        ]);
      }
    } catch (err) {
      const msgLoi = err.response?.data?.message || 'Trợ lý AI đang bận, bạn vui lòng thử lại sau vài giây nhé!';
      setLichSu((prev) => [...prev, { role: 'assistant', text: msgLoi }]);
    } finally {
      setDangTraLoi(false);
    }
  };

  const xoaCuocTroChuyen = async () => {
    await api.delete(`/chat/lich-su/${sessionId}`).catch(() => {});
    setLichSu([]);
  };

  return (
    <div className="fixed bottom-5 right-5 z-50">
      {/* Nút bong bóng nổi khi đang đóng */}
      {!dangMo && (
        <button
          onClick={() => setDangMo(true)}
          className="flex items-center gap-2.5 bg-reu text-white px-5 py-3.5 rounded-full shadow-2xl hover:bg-reu-dam transition cursor-pointer group"
        >
          <Sparkles className="w-5 h-5 group-hover:rotate-12 transition" />
          <span className="font-bold text-sm">Tư vấn AI Dược sĩ</span>
          <MessageCircle className="w-4 h-4 opacity-80" />
        </button>
      )}

      {/* Khung Chat khi mở */}
      {dangMo && (
        <div className="w-[92vw] sm:w-[410px] h-[590px] max-h-[82vh] bg-white rounded-3xl shadow-2xl border border-gray-200 flex flex-col overflow-hidden">
          {/* Header khung chat */}
          <div className="bg-reu text-white px-5 py-4 flex items-center justify-between">
            <div className="flex items-center gap-2.5">
              <div className="w-9 h-9 rounded-full bg-pastel text-reu flex items-center justify-center">
                <Sparkles className="w-5 h-5" />
              </div>
              <div>
                <h3 className="font-bold text-sm leading-tight">Dược Sĩ AI — Derma Shop</h3>
                <p className="text-[11px] text-kem/80">Hỗ trợ RAG • Nhớ ngữ cảnh Redis</p>
              </div>
            </div>
            <div className="flex items-center gap-1">
              <button
                onClick={xoaCuocTroChuyen}
                title="Xóa lịch sử trò chuyện"
                className="p-2 rounded-full hover:bg-white/15 transition cursor-pointer"
              >
                <Trash2 className="w-4 h-4" />
              </button>
              <button
                onClick={() => setDangMo(false)}
                title="Đóng khung chat"
                className="p-2 rounded-full hover:bg-white/15 transition cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>
          </div>

          {/* Nội dung hội thoại */}
          <div className="flex-1 overflow-y-auto p-4 space-y-4 bg-kem">
            {/* Lời chào mặc định + Câu hỏi gợi ý */}
            {lichSu.length === 0 && (
              <div className="space-y-3">
                <div className="bg-white border border-pastel-dam rounded-2xl rounded-tl-sm p-3.5 text-sm text-xam-chu shadow-2xs">
                  Xin chào! Tôi là <strong>Dược sĩ AI của Derma Shop</strong>. Bạn có thể hỏi tôi về tình trạng da, kiểm tra tương kỵ hoạt chất (BHA, Retinol, Vitamin C...), chọn sản phẩm theo ngân sách hoặc chính sách giao hàng nhé!
                </div>
                <div className="space-y-1.5">
                  <p className="text-[11px] font-bold uppercase text-xam-nhat">Gợi ý hỏi nhanh:</p>
                  {CAU_HOI_GOI_Y.map((q, i) => (
                    <button
                      key={i}
                      onClick={() => guiCauHoi(q)}
                      className="block w-full text-left text-xs bg-pastel hover:bg-pastel-dam text-reu font-medium px-3.5 py-2 rounded-xl transition cursor-pointer"
                    >
                      💬 {q}
                    </button>
                  ))}
                </div>
              </div>
            )}

            {/* Danh sách tin nhắn */}
            {lichSu.map((msg, idx) => (
              <div key={idx} className={`flex flex-col ${msg.role === 'user' ? 'items-end' : 'items-start'}`}>
                <div
                  className={`max-w-[88%] rounded-2xl px-4 py-2.5 text-sm whitespace-pre-line leading-relaxed ${
                    msg.role === 'user'
                      ? 'bg-reu text-white rounded-tr-sm'
                      : 'bg-white border border-gray-200 text-gray-800 rounded-tl-sm shadow-2xs'
                  }`}
                >
                  {msg.text}
                </div>

                {/* Hiển thị thẻ Sản phẩm gợi ý ngay dưới tin nhắn AI */}
                {msg.role === 'assistant' && msg.sanPhamGoiY?.length > 0 && (
                  <div className="w-full mt-2 space-y-2">
                    <p className="text-[11px] font-bold text-reu">Sản phẩm phù hợp đang có sẵn:</p>
                    {msg.sanPhamGoiY.map((sp) => (
                      <div
                        key={sp.maSanPham}
                        className="bg-white border border-pastel-dam rounded-xl p-2.5 flex items-center gap-3 shadow-2xs"
                      >
                        <img
                          src={sp.hinhAnhUrl}
                          alt={sp.tenSanPham}
                          className="w-12 h-12 rounded-lg object-cover bg-pastel/40 shrink-0"
                        />
                        <div className="flex-1 min-w-0">
                          <Link
                            to={`/san-pham/${sp.duongDanSlug}`}
                            onClick={() => setDangMo(false)}
                            className="text-xs font-bold text-gray-800 hover:text-reu line-clamp-1"
                          >
                            {sp.tenSanPham}
                          </Link>
                          <p className="text-xs font-extrabold text-reu mt-0.5">{formatTien(sp.giaBan)}</p>
                        </div>
                        <button
                          onClick={() =>
                            themVaoGio({
                              MaSanPham: sp.maSanPham,
                              TenSanPham: sp.tenSanPham,
                              DuongDanSlug: sp.duongDanSlug,
                              GiaBan: sp.giaBan,
                              HinhAnhUrl: sp.hinhAnhUrl,
                              TenThuongHieu: sp.tenThuongHieu,
                            })
                          }
                          className="bg-pastel hover:bg-reu text-reu hover:text-white p-2 rounded-lg transition cursor-pointer"
                          title="Thêm vào giỏ hàng"
                        >
                          <ShoppingBag className="w-4 h-4" />
                        </button>
                      </div>
                    ))}
                  </div>
                )}

                {/* Nguồn trích dẫn RAG minh bạch */}
                {msg.role === 'assistant' && msg.nguonTrichDan?.length > 0 && (
                  <div className="mt-1.5 flex flex-wrap gap-1">
                    {msg.nguonTrichDan.map((n, i) => (
                      <span
                        key={i}
                        className="inline-flex items-center gap-1 text-[10px] bg-pastel/70 text-reu px-2 py-0.5 rounded-full"
                      >
                        <BookOpen className="w-2.5 h-2.5" /> {n.loai}: {n.tieuDe.slice(0, 32)}...
                      </span>
                    ))}
                  </div>
                )}
              </div>
            ))}

            {dangTraLoi && (
              <div className="bg-white border border-pastel-dam rounded-2xl px-4 py-2.5 text-xs text-reu w-fit animate-pulse">
                ✨ Dược sĩ AI đang tra cứu kho tri thức RAG...
              </div>
            )}
            <div ref={cuoiKhungRef} />
          </div>

          {/* Ô nhập câu hỏi */}
          <form
            onSubmit={(e) => {
              e.preventDefault();
              guiCauHoi();
            }}
            className="p-3 bg-white border-t border-gray-200 flex gap-2"
          >
            <input
              type="text"
              value={tinNhanNhap}
              onChange={(e) => setTinNhanNhap(e.target.value)}
              placeholder="Hỏi về da, hoạt chất, sản phẩm..."
              className="flex-1 bg-kem border border-gray-200 rounded-full px-4 py-2 text-sm focus:outline-none focus:border-reu"
            />
            <button
              type="submit"
              disabled={dangTraLoi || !tinNhanNhap.trim()}
              className="w-10 h-10 rounded-full bg-reu text-white flex items-center justify-center hover:bg-reu-dam transition cursor-pointer disabled:opacity-40"
            >
              <Send className="w-4 h-4" />
            </button>
          </form>
        </div>
      )}
    </div>
  );
}