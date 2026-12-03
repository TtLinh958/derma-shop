import { useEffect, useState } from 'react';
import { Link, useParams } from 'react-router-dom';
import { Eye, Calendar, ArrowLeft } from 'lucide-react';
import api from '../services/api';

export default function BlogPage() {
  const { slug } = useParams();
  const [baiViets, setBaiViets] = useState([]);
  const [baiVietChiTiet, setBaiVietChiTiet] = useState(null);
  const [chuyenMuc, setChuyenMuc] = useState('');

  useEffect(() => {
    if (slug) {
      api.get(`/noi-dung/bai-viet/${slug}`).then((res) => {
        if (res.data?.success) setBaiVietChiTiet(res.data.duLieu);
      });
      window.scrollTo(0, 0);
    } else {
      const q = chuyenMuc ? `?chuyenMuc=${encodeURIComponent(chuyenMuc)}` : '';
      api.get(`/noi-dung/bai-viet${q}`).then((res) => {
        if (res.data?.success) setBaiViets(res.data.duLieu);
      });
    }
  }, [slug, chuyenMuc]);

  // CHẾ ĐỘ XEM CHI TIẾT 1 BÀI VIẾT
  if (slug && baiVietChiTiet) {
    return (
      <article className="max-w-3xl mx-auto px-4 sm:px-6 py-12">
        <Link to="/blog" className="inline-flex items-center gap-1.5 text-sm font-bold text-reu hover:underline mb-6">
          <ArrowLeft className="w-4 h-4" /> Quay lại danh sách Blog
        </Link>
        <span className="block text-xs font-bold uppercase text-reu bg-pastel w-fit px-3 py-1 rounded-full">
          {baiVietChiTiet.ChuyenMuc}
        </span>
        <h1 className="text-2xl sm:text-4xl font-extrabold text-gray-800 mt-3 leading-snug">
          {baiVietChiTiet.TieuDe}
        </h1>
        <div className="flex items-center gap-4 text-xs text-xam-nhat mt-3 pb-6 border-b border-gray-200">
          <span>Tác giả: <strong>{baiVietChiTiet.TacGia || 'Dược sĩ Derma Shop'}</strong></span>
          <span className="flex items-center gap-1"><Calendar className="w-3.5 h-3.5" /> {new Date(baiVietChiTiet.NgayDang).toLocaleDateString('vi-VN')}</span>
          <span className="flex items-center gap-1"><Eye className="w-3.5 h-3.5" /> {baiVietChiTiet.LuotXem} lượt xem</span>
        </div>

        <img
          src={baiVietChiTiet.AnhBiaUrl}
          alt={baiVietChiTiet.TieuDe}
          className="w-full h-72 sm:h-96 object-cover rounded-3xl my-6 shadow-sm"
        />

        {/* Hiển thị nội dung Markdown sạch sẽ theo từng dòng */}
        <div className="bg-white rounded-3xl border border-gray-200 p-6 sm:p-8 space-y-3 text-gray-700 leading-relaxed text-sm sm:text-base">
          {baiVietChiTiet.NoiDung.split('\n').map((dong, idx) => {
            if (dong.startsWith('## ')) {
              return <h2 key={idx} className="text-lg sm:text-xl font-extrabold text-reu pt-4">{dong.replace('## ', '')}</h2>;
            }
            if (dong.startsWith('- ')) {
              return <p key={idx} className="pl-4 border-l-2 border-pastel-dam">{dong.replace('- ', '• ')}</p>;
            }
            return dong.trim() ? <p key={idx}>{dong}</p> : null;
          })}
        </div>
      </article>
    );
  }

  // CHẾ ĐỘ DANH SÁCH BÀI VIẾT BLOG
  const cacChuyenMuc = ['', 'Chăm sóc da cơ bản', 'Kiến thức thành phần', 'Chống lão hóa', 'Phục hồi da', 'Chống nắng', 'Trị thâm nám'];

  return (
    <div className="max-w-7xl mx-auto px-4 sm:px-6 py-12">
      <div className="text-center mb-10">
        <p className="text-xs font-bold uppercase tracking-widest text-reu">Cẩm nang dược mỹ phẩm</p>
        <h1 className="text-3xl font-extrabold text-reu mt-1">Blog Kiến Thức Chăm Sóc Da</h1>
        <div className="flex flex-wrap justify-center gap-2 mt-5">
          {cacChuyenMuc.map((cm) => (
            <button
              key={cm || 'all'}
              onClick={() => setChuyenMuc(cm)}
              className={`px-4 py-1.5 rounded-full text-xs font-bold transition cursor-pointer ${
                chuyenMuc === cm ? 'bg-reu text-white' : 'bg-white border border-pastel-dam text-reu hover:bg-pastel'
              }`}
            >
              {cm || 'Tất cả bài viết'}
            </button>
          ))}
        </div>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        {baiViets.map((bv) => (
          <Link
            key={bv.MaBaiViet}
            to={`/blog/${bv.DuongDanSlug}`}
            className="bg-white rounded-2xl border border-gray-200 overflow-hidden hover:shadow-lg transition flex flex-col"
          >
            <img src={bv.AnhBiaUrl} alt={bv.TieuDe} className="h-48 w-full object-cover" />
            <div className="p-5 flex-1 flex flex-col justify-between">
              <div>
                <span className="text-[11px] font-bold text-reu bg-pastel px-2.5 py-0.5 rounded-full">
                  {bv.ChuyenMuc}
                </span>
                <h3 className="font-extrabold text-gray-800 mt-2.5 line-clamp-2 hover:text-reu">
                  {bv.TieuDe}
                </h3>
                <p className="text-xs text-xam-chu mt-2 line-clamp-3 leading-relaxed">{bv.TomTat}</p>
              </div>
              <div className="mt-4 pt-3 border-t border-gray-100 flex justify-between text-[11px] text-xam-nhat">
                <span>{bv.TacGia || 'Dược sĩ Derma Shop'}</span>
                <span>{bv.LuotXem} lượt xem</span>
              </div>
            </div>
          </Link>
        ))}
      </div>
    </div>
  );
}