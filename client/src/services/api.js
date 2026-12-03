import axios from 'axios';

const api = axios.create({
  baseURL: 'http://localhost:5000/api',
  headers: {
    'Content-Type': 'application/json',
  },
});

// Tự động gắn JWT Token từ localStorage vào mỗi lần gọi API
api.interceptors.request.use((config) => {
  const token = localStorage.getItem('derma_token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Định dạng tiền VNĐ đẹp mắt: 545000 -> "545.000đ"
export const formatTien = (soTien) => {
  return `${Number(soTien || 0).toLocaleString('vi-VN')}đ`;
};

export default api;