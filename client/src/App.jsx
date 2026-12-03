import { BrowserRouter, Routes, Route } from 'react-router-dom';
import { AppProvider } from './context/AppContext';
import Navbar from './components/Navbar';
import Footer from './components/Footer';
import AiChatWidget from './components/AiChatWidget';
import HomePage from './pages/HomePage';
import ProductsPage from './pages/ProductsPage';
import ProductDetailPage from './pages/ProductDetailPage';
import AuthPage from './pages/AuthPage';
import CartCheckoutPage from './pages/CartCheckoutPage';
import AccountPage from './pages/AccountPage';
import SkinQuizPage from './pages/SkinQuizPage';
import RoutinePage from './pages/RoutinePage';
import BlogPage from './pages/BlogPage';
import ContactPage from './pages/ContactPage';

const AdminPlaceholder = () => (
  <div className="max-w-4xl mx-auto px-6 py-20 text-center">
    <h2 className="text-2xl font-extrabold text-reu">Trang Quản Trị Admin Dashboard</h2>
    <p className="text-xam-nhat mt-2">Chúng ta sẽ hoàn thiện ngay ở Mục 13!</p>
  </div>
);

export default function App() {
  return (
    <BrowserRouter>
      <AppProvider>
        <div className="min-h-screen flex flex-col bg-kem">
          <Navbar />
          <main className="flex-1">
            <Routes>
              <Route path="/" element={<HomePage />} />
              <Route path="/san-pham" element={<ProductsPage />} />
              <Route path="/san-pham/:slug" element={<ProductDetailPage />} />
              <Route path="/dang-nhap" element={<AuthPage />} />
              <Route path="/gio-hang" element={<CartCheckoutPage />} />
              <Route path="/tai-khoan" element={<AccountPage />} />
              <Route path="/skin-quiz" element={<SkinQuizPage />} />
              <Route path="/routine" element={<RoutinePage />} />
              <Route path="/blog" element={<BlogPage />} />
              <Route path="/blog/:slug" element={<BlogPage />} />
              <Route path="/lien-he" element={<ContactPage />} />
              <Route path="/admin" element={<AdminPlaceholder />} />
            </Routes>
          </main>
          <Footer />
          {/* Bong bóng Chatbot AI RAG nổi trên mọi trang */}
          <AiChatWidget />
        </div>
      </AppProvider>
    </BrowserRouter>
  );
}