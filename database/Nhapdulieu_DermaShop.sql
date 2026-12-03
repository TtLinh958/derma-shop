USE DermaShop;
GO

SET IDENTITY_INSERT NguoiDung ON;

INSERT INTO NguoiDung (MaNguoiDung, HoTen, Email, MatKhauMaHoa, SoDienThoai, DiaChi, VaiTro, LoaiDa, VanDeDaHienTai, TrangThaiHoatDong)
VALUES
(1,  N'Nguyễn Minh Anh',     N'admin@dermashop.vn',        N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0901234567', N'120 Nguyễn Huệ, Quận 1, TP. Hồ Chí Minh',      'QUAN_TRI',   N'Da thường',   N'Chăm sóc duy trì, chống nắng',             1),
(2,  N'Trần Quốc Bảo',       N'duocsi@dermashop.vn',       N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0902345678', N'45 Lê Lợi, Quận 1, TP. Hồ Chí Minh',            'QUAN_TRI',   N'Da hỗn hợp',  N'Chống lão hóa sớm',                         1),
(3,  N'Lê Thảo Vy',          N'thaovy.le@gmail.com',       N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0913456789', N'28 Võ Văn Tần, Quận 3, TP. Hồ Chí Minh',       'KHACH_HANG', N'Da dầu',      N'Mụn ẩn, lỗ chân lông to, bóng dầu vùng T',  1),
(4,  N'Phạm Gia Huy',        N'giahuy.pham@gmail.com',     N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0914567890', N'88 Cầu Giấy, Quận Cầu Giấy, Hà Nội',           'KHACH_HANG', N'Da dầu',      N'Mụn trứng cá, mụn viêm, thâm đỏ sau mụn',   1),
(5,  N'Hoàng Ngọc Hân',      N'ngochan.hoang@gmail.com',   N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0915678901', N'15 Nguyễn Văn Linh, Quận Hải Châu, Đà Nẵng',   'KHACH_HANG', N'Da khô',      N'Bong tróc, thiếu ẩm, nếp nhăn mảnh',        1),
(6,  N'Vũ Khánh Linh',       N'khanhlinh.vu@gmail.com',    N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0916789012', N'210 Xô Viết Nghệ Tĩnh, Bình Thạnh, TP.HCM',    'KHACH_HANG', N'Da nhạy cảm', N'Dễ đỏ rát, kích ứng sau peel da',           1),
(7,  N'Đặng Thu Trang',      N'thutrang.dang@gmail.com',   N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0917890123', N'56 Trần Duy Hưng, Cầu Giấy, Hà Nội',           'KHACH_HANG', N'Da hỗn hợp',  N'Đốm đen, thâm nám nhẹ hai gò má',           1),
(8,  N'Bùi Tuấn Kiệt',       N'tuankiet.bui@gmail.com',    N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0918901234', N'102 Quang Trung, Gò Vấp, TP. Hồ Chí Minh',     'KHACH_HANG', N'Da dầu',      N'Bít tắc lỗ chân lông, mụn đầu đen mũi',     1),
(9,  N'Ngô Phương Nhi',      N'phuongnhi.ngo@gmail.com',   N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0919012345', N'33 Hùng Vương, Ninh Kiều, Cần Thơ',            'KHACH_HANG', N'Da khô',      N'Lão hóa, vết chân chim đuôi mắt',           1),
(10, N'Đỗ Thanh Trúc',       N'thanhtruc.do@gmail.com',    N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0921234567', N'74 Phan Xích Long, Phú Nhuận, TP.HCM',         'KHACH_HANG', N'Da nhạy cảm', N'Da mất cân bằng, hàng rào bảo vệ yếu',      1),
(11, N'Lý Hoàng Nam',        N'hoangnam.ly@gmail.com',     N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0922345678', N'19 Láng Hạ, Đống Đa, Hà Nội',                  'KHACH_HANG', N'Da hỗn hợp',  N'Da xỉn màu, thường xuyên đi ngoài nắng',    1),
(12, N'Trương Mỹ Duyên',     N'myduyen.truong@gmail.com',  N'$2a$10$EixZaYVK1fsbw1ZfbX3OXePaWxn96p36WQoeG6Lruj3vjPGga31lW', '0923456789', N'85 Lê Duẩn, Quận 1, TP. Hồ Chí Minh',          'KHACH_HANG', N'Da thường',   N'Muốn dưỡng sáng da và ngăn ngừa lão hóa',   1);

SET IDENTITY_INSERT NguoiDung OFF;
GO

-- ============================================================
-- 2. LIEN HE (10 dong tin nhan thuc te tu khach hang)
-- ============================================================
INSERT INTO LienHe (HoTen, Email, SoDienThoai, TieuDe, NoiDung, TrangThaiXuLy)
VALUES
(N'Lê Thảo Vy',       N'thaovy.le@gmail.com',      '0913456789', N'Hỏi về cách kết hợp BHA và Niacinamide',       N'Shop cho mình hỏi da dầu mụn ẩn đang dùng BHA 2% Paula''s Choice thì có dùng chung với Serum Niacinamide 10% trong cùng buổi tối được không ạ?', 'DA_XU_LY'),
(N'Phạm Gia Huy',     N'giahuy.pham@gmail.com',    '0914567890', N'Tư vấn kem chống nắng cho da mụn viêm',        N'Mình hay bị lên mụn ẩn khi dùng kem chống nắng bí da, shop tư vấn giúp loại nào kiềm dầu tốt và không gây bít tắc nhé.', 'DA_XU_LY'),
(N'Hoàng Ngọc Hân',   N'ngochan.hoang@gmail.com',  '0915678901', N'Kiểm tra hạn sử dụng sản phẩm Obagi',          N'Mình muốn đặt Retinol 0.5 Obagi và Vitamin C, shop kiểm tra giúp hạn sử dụng lô hàng hiện tại còn xa không ạ?', 'DA_XU_LY'),
(N'Vũ Khánh Linh',    N'khanhlinh.vu@gmail.com',   '0916789012', N'Da bị đỏ rát sau khi tự peel tại nhà',         N'Mình vừa peel da được 2 ngày thấy hơi căng rát, nhờ dược sĩ của Derma Shop gợi ý bộ phục hồi B5 và Ceramide gấp giúp mình.', 'DA_XU_LY'),
(N'Đặng Thu Trang',   N'thutrang.dang@gmail.com',  '0917890123', N'Hỏi về chính sách đổi trả hàng',               N'Nếu nhận hàng kiểm tra thấy hộp bị móp do vận chuyển thì mình có được đổi hộp mới miễn phí không shop?', 'DA_XU_LY'),
(N'Nguyễn Hải Yến',   N'haiyen.ng@gmail.com',      '0934567891', N'Tư vấn phác đồ trị thâm nám tuổi 32',          N'Mình mới làm Skin Quiz trên web, muốn được dược sĩ tư vấn kỹ hơn giữa dòng Eucerin Thiamidol và IMAGE ILUMA cho da nám nhẹ.', 'CHUA_XU_LY'),
(N'Trần Đức Anh',     N'ducanh.tran@gmail.com',    '0935678912', N'Giao hàng hỏa tốc nội thành TP.HCM',           N'Đơn hàng trên 1 triệu ở Quận 3 có được miễn phí giao hàng hỏa tốc 2 giờ trong hôm nay không ạ?', 'CHUA_XU_LY'),
(N'Phan Mai Chi',     N'maichi.phan@gmail.com',    '0936789123', N'Phụ nữ mang thai có dùng được BHA không?',     N'Mình đang mang thai tháng thứ 4 và bị mụn nội tiết, shop tư vấn giúp sản phẩm làm sạch và giảm mụn an toàn cho mẹ bầu nhé.', 'CHUA_XU_LY'),
(N'Đoàn Minh Quân',   N'minhquan.doan@gmail.com',  '0937891234', N'Xuất hóa đơn VAT cho công ty',                 N'Bên mình muốn mua 15 bộ quà tặng dược mỹ phẩm CeraVe & La Roche-Posay cho nhân viên nữ, shop có hỗ trợ xuất hóa đơn đỏ không?', 'CHUA_XU_LY'),
(N'Võ Thị Kim Ngân',  N'kimngan.vo@gmail.com',     '0938912345', N'Hỏi về mã giảm giá thành viên mới',            N'Mình vừa đăng ký tài khoản Derma Shop nhưng nhập mã WELCOME10 báo chưa đủ điều kiện, nhờ shop kiểm tra giúp nhé.', 'CHUA_XU_LY');
GO

-- ============================================================
-- 3. BANNER (10 dong — Link anh Pexels khop dung chu de)
-- ============================================================
INSERT INTO Banner (TieuDe, MoTaNgan, HinhAnhUrl, DuongDanLienKet, ViTriDat, TrangThaiHienThi, ViTriHienThi)
VALUES
(N'Dược Mỹ Phẩm Chuẩn Y Khoa - Chăm Sóc Da Khoa Học',
 N'Khám phá các dòng sản phẩm chính hãng từ La Roche-Posay, Obagi, Paula''s Choice, IMAGE Skincare được bác sĩ da liễu khuyên dùng.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/san-pham', 'TRANG_CHU', 1, 1),

(N'Bảo Vệ Da Toàn Diện Trước Tia UVA/UVB & Ánh Sáng Xanh',
 N'Bộ sưu tập kem chống nắng phổ rộng kiềm dầu, nâng tông tự nhiên cho da dầu mụn và da nhạy cảm.',
 N'https://images.pexels.com/photos/8157145/pexels-photo-8157145.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/san-pham?danhMuc=kem-chong-nang', 'TRANG_CHU', 1, 2),

(N'Tinh Chất Đặc Trị Nồng Độ Chuẩn - Giải Quyết Mụn, Thâm, Lão Hóa',
 N'BHA 2%, Retinol, Niacinamide, Vitamin C nguyên chất — tư vấn kết hợp chuẩn khoa học không lo kích ứng.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/san-pham?danhMuc=tinh-chat-serum', 'TRANG_CHU', 1, 3),

(N'Phục Hồi Hàng Rào Bảo Vệ Da Với Vitamin B5 & Ceramide',
 N'Giải pháp cấp ẩm sâu, làm dịu tức thì cho làn da khô bong tróc, da nhạy cảm và da đang treatment.',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/san-pham?vanDeDa=phuc-hoi-da-sau-treatment', 'TRANG_CHU', 1, 4),

(N'Chăm Sóc Da Toàn Diện Bởi Các Chuyên Gia',
 N'Thiết lập quy trình chăm sóc da cơ bản và nâng cao theo đúng tình trạng da và độ tuổi của riêng bạn.',
 N'https://images.pexels.com/photos/16008945/pexels-photo-16008945.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/routine', 'ROUTINE', 1, 1),

(N'Phác Đồ Sáng & Tối Chuẩn Khoa Học Không Tương Kỵ',
 N'Phối hợp nhịp nhàng từng bước làm sạch, đặc trị, dưỡng ẩm và chống nắng để đạt hiệu quả tối ưu.',
 N'https://images.pexels.com/photos/8015790/pexels-photo-8015790.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/routine', 'ROUTINE', 1, 2),

(N'Skin Quiz - Thấu Hiểu Làn Da Chỉ Trong 2 Phút',
 N'Trả lời bộ câu hỏi trắc nghiệm chuẩn da liễu để nhận ngay phác đồ chăm sóc cá nhân hóa kết hợp tư vấn AI.',
 N'https://images.pexels.com/photos/6914554/pexels-photo-6914554.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/skin-quiz', 'SKIN_QUIZ', 1, 1),

(N'Khám Phá Làn Da Khỏe Đẹp Tự Nhiên Cùng Trợ Lý AI',
 N'Phân tích độ tuổi, loại da, mức độ nhạy cảm và đề xuất hoạt chất an toàn nhất dành cho bạn.',
 N'https://images.pexels.com/photos/35899861/pexels-photo-35899861.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/skin-quiz', 'SKIN_QUIZ', 1, 2),

(N'Cẩm Nang Kiến Thức Da Liễu & Làm Đẹp Chuẩn Khoa Học',
 N'Cập nhật bài viết chuyên sâu về cách đọc bảng thành phần, tránh tương kỵ hoạt chất và chăm sóc da bền vững.',
 N'https://images.pexels.com/photos/8157696/pexels-photo-8157696.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/blog', 'BLOG', 1, 1),

(N'Bí Quyết Chống Nắng & Ngăn Ngừa Lão Hóa Sớm Từ Chuyên Gia',
 N'Tìm hiểu chỉ số SPF, PA, PPD và cách thoa lại kem chống nắng đúng chuẩn mỗi ngày.',
 N'https://images.pexels.com/photos/13779260/pexels-photo-13779260.jpeg?auto=compress&cs=tinysrgb&w=1200',
 N'/blog', 'BLOG', 1, 2);
GO

-- ============================================================
-- 4. DANH MUC SAN PHAM (10 danh muc chuan duoc my pham)
-- ============================================================
SET IDENTITY_INSERT DanhMucSanPham ON;

INSERT INTO DanhMucSanPham (MaDanhMuc, TenDanhMuc, DuongDanSlug, MoTa, TrangThaiHienThi, ViTriHienThi)
VALUES
(1,  N'Sữa rửa mặt',              'sua-rua-mat',              N'Gel, sữa và bọt rửa mặt làm sạch sâu dịu nhẹ, duy trì độ pH tự nhiên cho da.', 1, 1),
(2,  N'Nước tẩy trang',           'nuoc-tay-trang',           N'Nước tẩy trang Micellar làm sạch bụi mịn, kem chống nắng và lớp trang điểm không gây khô căng.', 1, 2),
(3,  N'Toner & Cân bằng da',      'toner-can-bang-da',        N'Nước cân bằng cấp ẩm, làm dịu da và hỗ trợ thu nhỏ lỗ chân lông sau bước rửa mặt.', 1, 3),
(4,  N'Tẩy tế bào chết hóa học',  'tay-te-bao-chet-hoa-hoc',  N'Dung dịch chứa AHA/BHA/PHA giúp loại bỏ tế bào chết, thông thoáng lỗ chân lông.', 1, 4),
(5,  N'Tinh chất / Serum',        'tinh-chat-serum',          N'Serum đặc trị nồng độ cao giải quyết chuyên sâu mụn, thâm nám, lão hóa và thiếu ẩm.', 1, 5),
(6,  N'Kem dưỡng ẩm & Phục hồi',  'kem-duong-am-phuc-hoi',    N'Kem và gel dưỡng khóa ẩm, củng cố hàng rào bảo vệ da với Ceramide và Vitamin B5.', 1, 6),
(7,  N'Kem chống nắng',           'kem-chong-nang',           N'Kem chống nắng phổ rộng bảo vệ da trước tia UVA, UVB và ánh sáng xanh.', 1, 7),
(8,  N'Kem trị mụn chuyên biệt',  'kem-tri-mun',              N'Sản phẩm chấm mụn và điều trị mụn viêm, mụn đầu đen, ngăn ngừa thâm sau mụn.', 1, 8),
(9,  N'Mặt nạ chăm sóc da',       'mat-na-cham-soc-da',       N'Mặt nạ đất sét hút dầu thừa, mặt nạ cấp ẩm và phục hồi chuyên sâu hàng tuần.', 1, 9),
(10, N'Xịt khoáng & Làm dịu',     'xit-khoang-lam-diu',       N'Xịt khoáng nước suối nhiệt giàu khoáng chất giúp làm dịu kích ứng và cấp ẩm tức thì.', 1, 10);

SET IDENTITY_INSERT DanhMucSanPham OFF;
GO

-- ============================================================
-- 5. THUONG HIEU (10 thuong hieu duoc my pham uy tin toan cau)
-- ============================================================
SET IDENTITY_INSERT ThuongHieu ON;

INSERT INTO ThuongHieu (MaThuongHieu, TenThuongHieu, QuocGia, MoTa, LogoUrl, TrangThaiHienThi, ViTriHienThi)
VALUES
(1,  N'La Roche-Posay',  N'Pháp',        N'Thương hiệu dược mỹ phẩm số 1 được hơn 90.000 bác sĩ da liễu khuyên dùng, nổi tiếng với nước khoáng nhiệt giàu Selenium và dòng Effaclar, Cicaplast, Anthelios.',
     N'https://commons.wikimedia.org/wiki/Special:FilePath/La_Roche-Posay_(brand).svg', 1, 1),
(2,  N'Bioderma',        N'Pháp',        N'Tiên phong ứng dụng công nghệ sinh học tế bào NAOS, nổi bật với nước tẩy trang Micellar Sensibio, Sebium và kem phục hồi Cicabio.',
     N'https://commons.wikimedia.org/wiki/Special:FilePath/Bioderma_logo.svg', 1, 2),
(3,  N'CeraVe',          N'Mỹ',          N'Phát triển cùng các bác sĩ da liễu Hoa Kỳ, công thức chứa 3 loại Ceramide thiết yếu và công nghệ phóng thích ẩm MVE kéo dài 24 giờ.',
     N'https://commons.wikimedia.org/wiki/Special:FilePath/CeraVe_logo.png', 1, 3),
(4,  N'Paula''s Choice', N'Mỹ',          N'Thương hiệu chăm sóc da dựa trên bằng chứng khoa học, không hương liệu, nổi tiếng toàn cầu với dung dịch loại bỏ tế bào chết 2% BHA Liquid Exfoliant.',
     N'https://www.google.com/s2/favicons?domain=paulaschoice.com&sz=256', 1, 4),
(5,  N'Obagi Medical',   N'Mỹ',          N'Dược mỹ phẩm chuẩn y khoa chuyên sâu về treatment da liễu: Retinol, Vitamin C L-Ascorbic Acid và BHA giúp cải thiện sắc tố và lão hóa vượt trội.',
     N'https://www.google.com/s2/favicons?domain=obagi.com&sz=256', 1, 5),
(6,  N'Eucerin',         N'Đức',         N'Hơn 100 năm nghiên cứu khoa học da liễu tại Đức, sở hữu hoạt chất độc quyền Thiamidol trị nám và dòng ProAcne cho da mụn.',
     N'https://commons.wikimedia.org/wiki/Special:FilePath/Eucerin_logo.svg', 1, 6),
(7,  N'IMAGE Skincare',  N'Mỹ',          N'Thương hiệu dược mỹ phẩm lâm sàng của Mỹ do chuyên gia thẩm mỹ và bác sĩ phẫu thuật sáng lập, nổi bật với dòng VITAL C, ILUMA, CLEAR CELL, AGELESS.',
     N'https://www.google.com/s2/favicons?domain=imageskincare.com&sz=256', 1, 7),
(8,  N'Vichy',           N'Pháp',        N'Khai thác nguồn nước khoáng núi lửa Auvergne giàu 15 khoáng chất quý, nổi tiếng với tinh chất Mineral 89 và dòng Normaderm, Liftactiv.',
     N'https://commons.wikimedia.org/wiki/Special:FilePath/Vichy_Laboratoires_(logo).jpg', 1, 8),
(9,  N'Avène',           N'Pháp',        N'Chuyên gia chăm sóc làn da nhạy cảm đến siêu nhạy cảm nhờ nguồn nước khoáng thiên nhiên Avène có đặc tính làm dịu và kháng kích ứng.',
     N'https://commons.wikimedia.org/wiki/Special:FilePath/Av_new-logo-2022_eau-thermale-avene.png', 1, 9),
(10, N'MartiDerm',       N'Tây Ban Nha', N'Thương hiệu dược mỹ phẩm Tây Ban Nha tiên phong về ống tinh chất Ampoule Proteoglycans và kem chống nắng phổ rộng The Originals Proteos Screen.',
     N'https://www.google.com/s2/favicons?domain=martiderm.com&sz=256', 1, 10);

SET IDENTITY_INSERT ThuongHieu OFF;
GO

-- ============================================================
-- 6. VAN DE DA (12 tinh trang & van de da cho Mega Menu & Quiz)
-- ============================================================
SET IDENTITY_INSERT VanDeDa ON;

INSERT INTO VanDeDa (MaVanDeDa, TenVanDeDa, DuongDanSlug, MoTa, TrangThaiHienThi, ViTriHienThi)
VALUES
(1,  N'Da dầu',                                 'da-dau',                     N'Tuyến bã nhờn hoạt động mạnh, da thường xuyên bóng dầu toàn mặt đặc biệt vùng chữ T.', 1, 1),
(2,  N'Da khô',                                 'da-kho',                     N'Da thiếu dầu và thiếu ẩm, dễ cảm thấy căng rát, sần sùi và bong tróc vảy mịn.', 1, 2),
(3,  N'Da hỗn hợp',                             'da-hon-hop',                 N'Vùng chữ T (trán, mũi, cằm) tiết dầu trong khi hai bên má khô hoặc bình thường.', 1, 3),
(4,  N'Da nhạy cảm',                            'da-nhay-cam',                N'Làn da mỏng yếu, dễ ửng đỏ, châm chích khi thay đổi thời tiết hoặc dùng mỹ phẩm có hương liệu.', 1, 4),
(5,  N'Mụn trứng cá, mụn viêm',                 'mun-trung-ca-mun-viem',      N'Tình trạng mụn sưng đỏ, mụn mủ, mụn bọc do bít tắc nang lông và vi khuẩn C. acnes.', 1, 5),
(6,  N'Bít tắc lỗ chân lông, mụn ẩn',           'bit-tac-lo-chan-long',       N'Lỗ chân lông to, tích tụ bã nhờn, mụn đầu đen, mụn đầu trắng và mụn ẩn dưới da.', 1, 6),
(7,  N'Đốm đen, thâm nám, da không đều màu',    'dom-den-da-khong-deu-mau',   N'Tăng sắc tố sau mụn (PIH), tàn nhang, sạm nám và vùng da tối màu thiếu đồng đều.', 1, 7),
(8,  N'Nếp nhăn, vết chân chim, lão hóa',       'nep-nhan-lao-hoa',           N'Da suy giảm Collagen & Elastin, xuất hiện nếp nhăn mảnh, rãnh cười và kém săn chắc.', 1, 8),
(9,  N'Da mất cân bằng, thiếu ẩm',              'da-mat-can-bang',            N'Da đổ dầu bề mặt nhưng bên trong thiếu nước, dễ sạm và kém mịn màng.', 1, 9),
(10, N'Phục hồi da tổn thương, sau treatment',  'phuc-hoi-da-sau-treatment',  N'Da bị suy yếu hàng rào bảo vệ sau khi dùng Retinol/BHA liều cao, peel da hoặc laser.', 1, 10),
(11, N'Bảo vệ da khỏi ánh nắng & tia UV',       'bao-ve-da-khoi-anh-nang',    N'Chống tác hại tia UVA, UVB, ánh sáng xanh giúp ngăn sạm nám và lão hóa quang học.', 1, 11),
(12, N'Da xỉn màu, thiếu sức sống',             'da-xin-mau',                 N'Bề mặt da mệt mỏi, tích tụ tế bào sừng khiến sắc diện kém rạng rỡ.', 1, 12);

SET IDENTITY_INSERT VanDeDa OFF;
GO

-- ============================================================
-- 7. THANH PHAN HOAT CHAT (15 hoat chat kem canh bao tuong ky RAG)
-- ============================================================
SET IDENTITY_INSERT ThanhPhanHoatChat ON;

INSERT INTO ThanhPhanHoatChat (MaThanhPhan, TenThanhPhan, TenThuongGoi, CongDung, CanhBaoTuongKy, TrangThaiHienThi, ViTriHienThi)
VALUES
(1,  N'Salicylic Acid',       N'BHA',
     N'Tan trong dầu, thấm sâu vào lỗ chân lông giúp hòa tan bã nhờn, tẩy tế bào chết hóa học, trị mụn ẩn, mụn đầu đen và giảm viêm.',
     N'Không nên dùng cùng lúc trong một buổi với Retinol liều cao hoặc AHA nồng độ cao để tránh kích ứng, khô bong. Bắt buộc chống nắng ban ngày.', 1, 1),
(2,  N'Glycolic Acid',        N'AHA',
     N'Tan trong nước, loại bỏ lớp tế bào chết trên bề mặt da, làm mịn kết cấu da, mờ thâm sạm và kích thích tái tạo da sáng khỏe.',
     N'Tránh thoa chồng trực tiếp cùng lúc với Retinol hoặc Vitamin C (L-AA pH thấp) trên da nhạy cảm. Làm tăng độ nhạy cảm với ánh nắng.', 1, 2),
(3,  N'Retinol',              N'Vitamin A',
     N'Hoạt chất vàng chống lão hóa, thúc đẩy tăng sinh Collagen, làm mờ nếp nhăn, tái tạo tế bào và hỗ trợ giảm mụn trứng cá.',
     N'CHỐNG CHỈ ĐỊNH cho phụ nữ mang thai và cho con bú. Không dùng chung cùng một buổi tối với AHA/BHA nồng độ cao hoặc Benzoyl Peroxide. Chỉ dùng buổi tối.', 1, 3),
(4,  N'Niacinamide',          N'Vitamin B3',
     N'Kiểm soát dầu thừa, hỗ trợ thu nhỏ lỗ chân lông, làm sáng đều màu da, giảm đỏ viêm và củng cố hàng rào Ceramide tự nhiên.',
     N'Lành tính, dễ kết hợp với hầu hết hoạt chất (BHA, Retinol, HA). Nồng độ cao 10-20% có thể gây châm chích nhẹ với da quá nhạy cảm.', 1, 4),
(5,  N'Hyaluronic Acid',      N'HA',
     N'Phân tử giữ nước gấp 1000 lần trọng lượng, cấp ẩm tức thì, làm căng mọng bề mặt da và giảm cảm giác khô căng.',
     N'Rất an toàn, dùng được cho mọi loại da kể cả mẹ bầu. Nên thoa trên nền da còn hơi ẩm rồi khóa ẩm bằng kem dưỡng để tránh hút ẩm ngược.', 1, 5),
(6,  N'Ascorbic Acid',        N'Vitamin C',
     N'Chống oxy hóa mạnh mẽ, ức chế tổng hợp Melanin giúp mờ đốm nâu, làm sáng da và tăng cường hiệu quả bảo vệ của kem chống nắng.',
     N'Dạng L-Ascorbic Acid có độ pH thấp, tránh dùng cùng lúc với Retinol hoặc AHA/BHA nếu da mỏng yếu. Khuyên dùng buổi sáng trước kem chống nắng.', 1, 6),
(7,  N'Ceramide',             N'Ceramide 1, 3, 6-II',
     N'Lipid tự nhiên chiếm 50% cấu trúc hàng rào biểu bì, giúp khóa ẩm, ngăn mất nước qua da và phục hồi da khô kích ứng.',
     N'Hoàn toàn lành tính, tương thích với mọi hoạt chất đặc trị (rất nên kết hợp cùng Retinol, BHA, AHA để giảm kích ứng).', 1, 7),
(8,  N'Panthenol',            N'Vitamin B5',
     N'Làm dịu da ửng đỏ tức thì, cấp ẩm sâu, thúc đẩy làm lành vết thương sau nặn mụn hoặc peel da, phục hồi hàng rào da.',
     N'Cực kỳ lành tính, không tương kỵ với bất kỳ hoạt chất nào, phù hợp cả da nhạy cảm và da đang treatment mạnh.', 1, 8),
(9,  N'Azelaic Acid',         N'Azelaic',
     N'Kháng khuẩn trị mụn viêm, làm dịu đỏ da (Rosacea), ức chế sắc tố giúp mờ thâm đỏ và thâm nâu sau mụn hiệu quả.',
     N'An toàn cho cả phụ nữ mang thai. Có thể hơi ngứa râm ran nhẹ vài phút đầu mới thoa; tránh chồng quá nhiều acid mạnh cùng lúc.', 1, 9),
(10, N'Benzoyl Peroxide',     N'BPO',
     N'Tiêu diệt trực tiếp vi khuẩn gây mụn C. acnes, làm khô cồi mụn viêm, mụn mủ nhanh chóng và không gây kháng thuốc.',
     N'Không bôi trực tiếp cùng lúc với Retinol hoặc Vitamin C vì BPO có tính oxy hóa làm bất hoạt hai chất này. Có thể làm bạc màu vải gối.', 1, 10),
(11, N'Zinc PCA',             N'Kẽm PCA',
     N'Điều tiết hoạt động tuyến bã nhờn, kháng khuẩn nhẹ, giảm bóng dầu mà vẫn giữ được độ ẩm mềm mại cho da.',
     N'Rất dịu nhẹ, kết hợp tuyệt vời cùng Niacinamide và BHA trong quy trình chăm sóc da dầu mụn.', 1, 11),
(12, N'Tranexamic Acid',      N'TXA',
     N'Ức chế đường truyền tín hiệu tạo sắc tố Melanin, hỗ trợ điều trị nám mảng, tàn nhang và thâm đỏ sau mụn an toàn.',
     N'Dịu nhẹ hơn Hydroquinone, kết hợp tốt với Niacinamide và Vitamin C để tối ưu hiệu quả làm sáng da.', 1, 12),
(13, N'Thiamidol',            N'Hoạt chất trị nám độc quyền',
     N'Ức chế trực tiếp enzyme Tyrosinase ở người, làm mờ đốm nâu, sạm nám rõ rệt sau 2-4 tuần sử dụng đều đặn.',
     N'Khuyến nghị không dùng quá 4 lần/ngày các sản phẩm chứa Thiamidol trên cùng vùng da mặt. Luôn kết hợp kem chống nắng SPF 50+.', 1, 13),
(14, N'Centella Asiatica',    N'Rau má / Madecassoside',
     N'Kháng viêm, làm dịu nốt mụn sưng đỏ, kích thích tổng hợp Collagen tái tạo da sau tổn thương và giảm nguy cơ sẹo thâm.',
     N'Rất lành tính, phù hợp cho da mụn nhạy cảm và da sau điều trị thẩm mỹ, không gây tương kỵ.', 1, 14),
(15, N'Peptides',             N'Peptide chống lão hóa',
     N'Chuỗi axit amin gửi tín hiệu kích thích da sản sinh Collagen và Elastin, cải thiện độ đàn hồi và làm đầy nếp nhăn mảnh.',
     N'Tránh dùng chung trực tiếp với acid pH quá thấp (như Glycolic Acid hay L-AA nồng độ cao) trong cùng bước để không làm biến tính Peptide.', 1, 15);

SET IDENTITY_INSERT ThanhPhanHoatChat OFF;
GO

SET IDENTITY_INSERT SanPham ON;
INSERT INTO SanPham (
    MaSanPham, MaDanhMuc, MaThuongHieu, TenSanPham, DuongDanSlug,
    GiaBan, GiaGoc, SoLuongTon, DungTich, MoTaNgan,
    HuongDanSuDung, BangThanhPhanDayDu, HinhAnhUrl,
    LaBanChay, TrangThaiHienThi, ViTriHienThi
)
VALUES
-- ==================== 1. LA ROCHE-POSAY (ID 1-5) ====================
(1, 1, 1,
 N'Gel Rửa Mặt La Roche-Posay Effaclar Purifying Foaming Gel',
 'la-roche-posay-effaclar-purifying-foaming-gel-400ml',
 545000, 610000, 65, N'400ml',
 N'Gel rửa mặt tạo bọt dịu nhẹ chuyên biệt cho da dầu mụn nhạy cảm, làm sạch bã nhờn dư thừa với pH chuẩn 5.5 không gây khô căng.',
 N'Làm ướt mặt bằng nước ấm, lấy lượng gel bằng hạt đậu tạo bọt kỹ trong lòng bàn tay rồi massage nhẹ nhàng 30-60 giây, tránh vùng mắt. Rửa sạch lại với nước mát. Dùng 2 lần sáng và tối.',
 N'Aqua/Water, Sodium Laureth Sulfate, PEG-8, Coco-Betaine, Hexylene Glycol, Sodium Chloride, Zinc PCA, Sodium Hydroxide, Citric Acid, Phylobioma, La Roche-Posay Thermal Spring Water.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 1),
(2, 6, 1,
 N'Kem Dưỡng Phục Hồi La Roche-Posay Cicaplast Baume B5+',
 'la-roche-posay-cicaplast-baume-b5-plus-100ml',
 520000, 585000, 80, N'100ml',
 N'Kem dưỡng làm dịu và phục hồi hàng rào bảo vệ da với 5% Panthenol (Vitamin B5), Madecassoside và phức hợp Tribioma cho da nhạy cảm, da sau treatment hoặc peel.',
 N'Thoa một lượng vừa đủ lên vùng da sạch và khô vào bước cuối chu trình dưỡng da sáng/tối. Có thể thoa lớp dày hơn vào buổi tối cho vùng da đang khô rát, bong tróc do Retinol/BHA.',
 N'Aqua/Water, Hydrogenated Polyisobutene, Dimethicone, Glycerin, Butyrospermum Parkii Butter, Panthenol 5%, Madecassoside, Tribioma, Zinc Gluconate, Manganese Gluconate, Copper Gluconate.',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 2),
(3, 7, 1,
 N'Kem Chống Nắng La Roche-Posay Anthelios UVmune 400 Oil Control Gel-Cream SPF50+',
 'la-roche-posay-anthelios-uvmune-400-oil-control-50ml',
 495000, 560000, 90, N'50ml',
 N'Kem chống nắng phổ rộng màng lọc Mexoryl 400 bảo vệ da khỏi tia UVA dài nhất (380-400nm), công nghệ Airlicium kiểm soát bóng dầu đến 12 giờ.',
 N'Lấy lượng khoảng 2 đốt ngón tay, chấm đều lên 5 điểm trên khuôn mặt và vỗ nhẹ tán đều trước khi ra nắng 15-20 phút. Thoa lại sau mỗi 2-3 giờ nếu hoạt động ngoài trời nhiều.',
 N'Aqua/Water, Diisopropyl Sebacate, Silica, Alcohol Denat., Ethylhexyl Salicylate, Ethylhexyl Triazone, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Methoxypropylamino Cyclohexenylidene Ethoxyethylcyanoacetate (Mexoryl 400), Airlicium, Vitamin E.',
 N'https://images.pexels.com/photos/8157145/pexels-photo-8157145.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 3),
(4, 8, 1,
 N'Kem Giảm Mụn La Roche-Posay Effaclar Duo+M Anti-Imperfections',
 'la-roche-posay-effaclar-duo-plus-m-40ml',
 445000, 495000, 55, N'40ml',
 N'Kem đặc trị giảm mụn viêm, mụn đầu đen và ngăn ngừa vết thâm sau mụn nhờ hoạt chất Phylobioma kết hợp Niacinamide, Procerad và LHA/Salicylic Acid.',
 N'Sau bước làm sạch và toner, thoa một lớp mỏng lên toàn bộ vùng da mụn hoặc chấm trực tiếp lên nốt mụn vào buổi sáng và tối. Kết hợp kem chống nắng SPF50+ vào ban ngày.',
 N'Aqua/Water, Glycerin, Dimethicone, Isocetyl Stearate, Niacinamide, Salicylic Acid, Capryloyl Salicylic Acid (LHA), Zinc PCA, Procerad, Piroctone Olamine, Punica Granatum Pericarp Extract (Phylobioma).',
 N'https://images.pexels.com/photos/16008945/pexels-photo-16008945.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 4),
(5, 5, 1,
 N'Serum Cấp Ẩm Phục Hồi La Roche-Posay Hyalu B5 Pure Hyaluronic Acid',
 'la-roche-posay-hyalu-b5-serum-30ml',
 980000, 1120000, 40, N'30ml',
 N'Tinh chất dưỡng ẩm căng mọng, phục hồi da thiếu nước và làm mờ nếp nhăn mảnh nhờ 2 kích thước phân tử Hyaluronic Acid nguyên chất kết hợp Vitamin B5 và Madecassoside.',
 N'Nhỏ 3-4 giọt serum lên nền da còn hơi ẩm sau toner, vỗ nhẹ cho thẩm thấu đều rồi khóa ẩm bằng kem dưỡng. Dùng đều đặn sáng và tối, an toàn cho da nhạy cảm.',
 N'Aqua/Water, Glycerin, Alcohol Denat., Propylene Glycol, Panthenol 5%, Pentylene Glycol, Dimethicone, Hydrolyzed Hyaluronic Acid, Sodium Hyaluronate, Madecassoside, Tocopherol.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 5),
-- ==================== 2. BIODERMA (ID 6-10) ====================
(6, 2, 2,
 N'Nước Tẩy Trang Bioderma Sensibio H2O Micellar Water (Nắp Hồng)',
 'bioderma-sensibio-h2o-micellar-water-500ml',
 485000, 540000, 110, N'500ml',
 N'Nước tẩy trang sinh học huyền thoại dành cho da nhạy cảm, loại bỏ đến 99% bụi mịn và lớp trang điểm mà vẫn bảo toàn màng ẩm tự nhiên, không cần rửa lại bằng nước.',
 N'Thấm đẫm nước tẩy trang vào bông cotton, lau nhẹ nhàng khắp mặt, mắt và môi theo chiều từ trong ra ngoài cho tới khi miếng bông sạch hoàn toàn. Dùng mỗi tối trước bước sữa rửa mặt.',
 N'Aqua/Water, PEG-6 Caprylic/Capric Glycerides, Fructooligosaccharides, Mannitol, Xylitol, Rhamnose, Cucumis Sativus (Cucumber) Fruit Extract, Propylene Glycol, Cetrimonium Bromide, Disodium EDTA.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 6),
(7, 2, 2,
 N'Nước Tẩy Trang Bioderma Sébium H2O Purifying Micellar Water (Nắp Xanh)',
 'bioderma-sebium-h2o-micellar-water-500ml',
 485000, 540000, 95, N'500ml',
 N'Nước tẩy trang chuyên biệt cho da dầu, da hỗn hợp và da mụn với phức hợp Kẽm Gluconate và Đồng Sulfate giúp thanh lọc bã nhờn và hạn chế bít tắc lỗ chân lông.',
 N'Thấm ướt bông tẩy trang và lau nhẹ nhàng toàn bộ khuôn mặt để làm sạch dầu thừa, kem chống nắng. Tránh vùng mắt nhạy cảm. Tiếp tục với gel rửa mặt để làm sạch kép.',
 N'Aqua/Water, PEG-6 Caprylic/Capric Glycerides, Sodium Citrate, Zinc Gluconate, Copper Sulfate, Ginkgo Biloba Leaf Extract, Mannitol, Xylitol, Rhamnose, Fructooligosaccharides, Citric Acid.',
 N'https://images.pexels.com/photos/35899861/pexels-photo-35899861.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 7),
(8, 1, 2,
 N'Gel Rửa Mặt Bioderma Sébium Gel Moussant Cho Da Dầu Mụn',
 'bioderma-sebium-gel-moussant-200ml',
 395000, 445000, 50, N'200ml',
 N'Gel rửa mặt không chứa xà phòng dành cho da hỗn hợp, da dầu và da dễ nổi mụn, giúp làm sạch dịu nhẹ, điều tiết bã nhờn và duy trì cân bằng hệ vi sinh da.',
 N'Tạo bọt sản phẩm với nước sạch, thoa nhẹ lên da mặt ẩm trong 45 giây rồi rửa sạch kỹ bằng nước mát và thấm khô bằng khăn sạch. Sử dụng sáng và tối.',
 N'Aqua/Water, Sodium Cocoamphoacetate, Sodium Laureth Sulfate, Methylpropanediol, Zinc Sulfate, Copper Sulfate, Ginkgo Biloba Leaf Extract, Mannitol, Xylitol, Rhamnose, Lactic Acid.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 8),
(9, 6, 2,
 N'Kem Phục Hồi Da Tổn Thương Bioderma Cicabio Crème',
 'bioderma-cicabio-creme-40ml',
 360000, 410000, 48, N'40ml',
 N'Kem dưỡng phục hồi biểu bì chứa phức hợp Antalgicine, Resveratrol, Đồng-Kẽm và Rau má giúp làm dịu nhanh cảm giác đau rát, ngứa đỏ sau nặn mụn hoặc peel da.',
 N'Làm sạch và lau khô vùng da cần phục hồi, thoa một lớp mỏng đều đặn 2 lần mỗi ngày sáng và tối cho đến khi da hồi phục hoàn toàn. Không thoa lên vết thương hở đang chảy dịch.',
 N'Aqua/Water, Glycerin, Ethylhexyl Palmitate, Fructooligosaccharides, Zinc Oxide, Centella Asiatica Extract, Copper Sulfate, Zinc Sulfate, Sodium Hyaluronate, Resveratrol, Asiaticoside.',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 9),
(10, 7, 2,
 N'Kem Chống Nắng Kiềm Dầu Bioderma Photoderm AKN Mat SPF30',
 'bioderma-photoderm-akn-mat-spf30-40ml',
 465000, 520000, 42, N'40ml',
 N'Kem chống nắng bảo vệ kép dành riêng cho da dầu mụn nhờ sáng chế Fluidactiv giúp cải thiện chất lượng bã nhờn, ngăn bít tắc lỗ chân lông và giữ bề mặt khô thoáng.',
 N'Lắc nhẹ trước khi dùng, thoa đều lượng đủ lên mặt và cổ trước khi tiếp xúc ánh nắng 20 phút. Dễ tán, không để lại vệt trắng, phù hợp làm lớp lót trước trang điểm.',
 N'Aqua/Water, Dicaprylyl Carbonate, Octocrylene, Methylene Bis-Benzotriazolyl Tetramethylbutylphenol, Butyl Methoxydibenzoylmethane, Salicylic Acid, Glycolic Acid, Ginkgo Biloba Leaf Extract, Vitamin E.',
 N'https://images.pexels.com/photos/8157696/pexels-photo-8157696.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 10),
-- ==================== 3. CERAVE (ID 11-15) ====================
(11, 1, 3,
 N'Sữa Rửa Mặt CeraVe Foaming Facial Cleanser Cho Da Thường Đến Da Dầu',
 'cerave-foaming-facial-cleanser-473ml',
 455000, 510000, 105, N'473ml',
 N'Sữa rửa mặt tạo bọt dịu nhẹ không hương liệu, chứa 3 Ceramide thiết yếu, Niacinamide và Hyaluronic Acid giúp làm sạch dầu thừa mà không phá vỡ hàng rào bảo vệ da.',
 N'Làm ướt mặt, ấn 1-2 lần vòi lấy gel tạo bọt nhẹ rồi massage theo chuyển động tròn khắp mặt và cổ. Rửa sạch với nước. Dùng mỗi sáng và tối.',
 N'Aqua/Water, Cocamidopropyl Hydroxysultaine, Glycerin, Sodium Lauroyl Sarcosinate, Niacinamide, Ceramide NP, Ceramide AP, Ceramide EOP, Hyaluronic Acid, Cholesterol, Phytosphingosine.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 11),
(12, 1, 3,
 N'Sữa Rửa Mặt CeraVe Hydrating Facial Cleanser Cho Da Thường Đến Da Khô',
 'cerave-hydrating-facial-cleanser-473ml',
 455000, 510000, 88, N'473ml',
 N'Sữa rửa mặt dạng lotion không tạo bọt chuyên biệt cho da khô và da nhạy cảm, làm sạch nhẹ nhàng đồng thời cấp ẩm 24 giờ nhờ công nghệ MVE và 3 loại Ceramide.',
 N'Thoa trực tiếp sữa rửa mặt lên làn da đã làm ướt, massage nhẹ nhàng 30 giây rồi rửa sạch với nước ấm. Rất lý tưởng dùng buổi sáng cho da đang treatment Retinol.',
 N'Aqua/Water, Glycerin, Cetearyl Alcohol, PEG-40 Stearate, Stearyl Alcohol, Ceramide NP, Ceramide AP, Ceramide EOP, Sodium Hyaluronate, Cholesterol, Behentrimonium Methosulfate.',
 N'https://images.pexels.com/photos/35899861/pexels-photo-35899861.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 12),
(13, 1, 3,
 N'Sữa Rửa Mặt CeraVe SA Smoothing Cleanser Chứa Salicylic Acid',
 'cerave-sa-smoothing-cleanser-236ml',
 365000, 415000, 60, N'236ml',
 N'Gel rửa mặt tẩy tế bào chết dịu nhẹ chứa 0.5% Salicylic Acid (BHA), 3 Ceramide và Niacinamide giúp làm mềm bề mặt da sần sùi, giảm mụn ẩn và bít tắc lỗ chân lông.',
 N'Dùng 1 lần/ngày vào buổi tối (hoặc cách ngày nếu da nhạy cảm), massage nhẹ 45-60 giây ở vùng chữ T nhiều dầu rồi rửa sạch. Tránh vùng mắt.',
 N'Aqua/Water, Sodium Lauroyl Sarcosinate, Cocamidopropyl Hydroxysultaine, Glycerin, Niacinamide, Salicylic Acid, Gluconolactone, Ceramide NP, Ceramide AP, Ceramide EOP, Sodium Hyaluronate.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 13),
(14, 6, 3,
 N'Kem Dưỡng Ẩm CeraVe Moisturising Cream Cho Da Khô Đến Rất Khô',
 'cerave-moisturising-cream-340g',
 420000, 475000, 75, N'340g',
 N'Kem dưỡng ẩm giàu dưỡng chất nhưng thấm nhanh không nhờn rít, phục hồi hàng rào lipid tự nhiên với 3 loại Ceramide thiết yếu và Hyaluronic Acid, dùng được cho cả mặt và cơ thể.',
 N'Lấy lượng kem vừa đủ thoa đều lên mặt và cổ ngay sau bước serum hoặc khi da còn hơi ẩm. Dùng sáng và tối để khóa ẩm bền bỉ suốt 24 giờ.',
 N'Aqua/Water, Glycerin, Cetearyl Alcohol, Caprylic/Capric Triglyceride, Cetyl Alcohol, Ceramide NP, Ceramide AP, Ceramide EOP, Sodium Hyaluronate, Dimethicone, Petrolatum, Cholesterol.',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 14),
(15, 5, 3,
 N'Serum CeraVe Resurfacing Retinol Giảm Thâm Mụn & Tái Tạo Da',
 'cerave-resurfacing-retinol-serum-30ml',
 515000, 580000, 52, N'30ml',
 N'Tinh chất Retinol bọc phân tử dịu nhẹ dành cho người mới bắt đầu, kết hợp chiết xuất rễ cam thảo, Niacinamide và 3 Ceramide giúp làm mờ thâm sau mụn và thu nhỏ lỗ chân lông.',
 N'Chỉ dùng vào BUỔI TỐI sau bước làm sạch. Tuần đầu dùng 2-3 tối/tuần, lấy lượng bằng hạt đậu thoa đều tránh khóe mắt, khóe mũi, sau đó thoa kem dưỡng ẩm. Bắt buộc chống nắng ban ngày.',
 N'Aqua/Water, Propanediol, Dimethicone, Cetearyl Ethylhexanoate, Niacinamide, Retinol (Encapsulated), Glycyrrhiza Glabra (Licorice) Root Extract, Ceramide NP, Ceramide AP, Ceramide EOP.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 15),
-- ==================== 4. PAULA'S CHOICE (ID 16-20) ====================
(16, 4, 4,
 N'Dung Dịch Tẩy Tế Bào Chết Paula''s Choice Skin Perfecting 2% BHA Liquid Exfoliant',
 'paulas-choice-2-bha-liquid-exfoliant-118ml',
 890000, 990000, 72, N'118ml',
 N'Sản phẩm tẩy tế bào chết hóa học bán chạy số 1 thế giới với 2% Salicylic Acid (BHA) độ pH 3.2-3.8 giúp làm sạch sâu lỗ chân lông, đẩy mụn ẩn, giảm mụn đầu đen và kiểm soát dầu.',
 N'Sau rửa mặt và toner, thấm dung dịch ra bông tẩy trang hoặc đổ trực tiếp 3-4 giọt ra tay vỗ nhẹ lên mặt (không rửa lại). Mới bắt đầu dùng 2-3 lần/tuần buổi tối rồi tăng dần. Tránh dùng chung tối với Retinol.',
 N'Water (Aqua), Methylpropanediol, Butylene Glycol, Salicylic Acid 2%, Polysorbate 20, Camellia Oleifera (Green Tea) Leaf Extract, Sodium Hydroxide, Tetrasodium EDTA.',
 N'https://images.pexels.com/photos/8015790/pexels-photo-8015790.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 16),
(17, 4, 4,
 N'Gel Tẩy Tế Bào Chết Paula''s Choice Skin Perfecting 8% AHA Gel Exfoliant',
 'paulas-choice-8-aha-gel-exfoliant-100ml',
 850000, 950000, 38, N'100ml',
 N'Gel loại bỏ tế bào chết bề mặt chứa 8% Glycolic Acid kết hợp trà xanh, hoa cúc và Panthenol giúp làm mịn nền da thô ráp, cải thiện đốm nâu và nếp nhăn mảnh cho da thường đến da khô.',
 N'Thoa một lượng nhỏ bằng đồng xu lên da sạch vào buổi tối 2-3 lần/tuần, không cần rửa lại. Luôn thoa kem chống nắng phổ rộng SPF50+ vào sáng hôm sau.',
 N'Water (Aqua), Glycolic Acid 8%, Sodium Hydroxide, Chamomilla Recutita Flower Extract, Aloe Barbadensis Leaf Juice, Camellia Oleifera Leaf Extract, Sodium Hyaluronate, Panthenol.',
 N'https://images.pexels.com/photos/8015790/pexels-photo-8015790.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 17),
(18, 5, 4,
 N'Tinh Chất Paula''s Choice 10% Niacinamide Booster Se Khít Lỗ Chân Lông',
 'paulas-choice-10-niacinamide-booster-20ml',
 1350000, 1550000, 35, N'20ml',
 N'Tinh chất đậm đặc chứa 10% Niacinamide (Vitamin B3), Vitamin C và Acetyl Glucosamine giúp kiểm soát bã nhờn, thu nhỏ rõ rệt lỗ chân lông giãn nở và làm đều tông da.',
 N'Dùng 2-3 giọt thoa trực tiếp sau bước toner/BHA hoặc trộn cùng kem dưỡng ẩm vào sáng và tối. Rất dễ kết hợp với BHA và Retinol để hỗ trợ làm dịu da.',
 N'Water (Aqua), Niacinamide 10%, Acetyl Glucosamine, Ascorbyl Glucoside, Butylene Glycol, Phospholipids, Sodium Hyaluronate, Allantoin, Boerhavia Diffusa Root Extract, Panthenol.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 18),
(19, 5, 4,
 N'Tinh Chất Chống Lão Hóa Paula''s Choice Clinical 1% Retinol Treatment',
 'paulas-choice-clinical-1-retinol-treatment-30ml',
 1650000, 1890000, 28, N'30ml',
 N'Công thức đặc trị lão hóa mạnh mẽ với 1% Retinol nguyên chất kết hợp Peptides, Vitamin C và chiết xuất yến mạch giúp giảm nếp nhăn sâu, săn chắc da và mờ đốm sắc tố.',
 N'Dành cho da đã quen Retinol. Chỉ dùng BUỔI TỐI, lấy 1 lượng nhỏ bằng hạt đậu, tần suất 1-2 lần/tuần ban đầu rồi tăng tối đa 3 lần/tuần. Không dùng cho phụ nữ mang thai.',
 N'Water (Aqua), Dimethicone, Glycerin, Retinol 1%, Palmitoyl Tetrapeptide-7, Palmitoyl Hexapeptide-12, Sodium Ascorbyl Phosphate, Ceramide NG, Avena Sativa (Oat) Kernel Extract, Dipotassium Glycyrrhizate.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 19),
(20, 8, 4,
 N'Kem Giảm Mụn Mờ Thâm Paula''s Choice 10% Azelaic Acid Booster',
 'paulas-choice-10-azelaic-acid-booster-30ml',
 1050000, 1190000, 44, N'30ml',
 N'Kem tinh chất đa năng kết hợp 10% Azelaic Acid, 0.5% Salicylic Acid và chiết xuất cam thảo giúp làm dịu nhanh nốt mụn viêm đỏ, mờ thâm đỏ/thâm nâu và làm sáng đều màu da.',
 N'Thoa 1 lượng nhỏ lên vùng da mụn thâm hoặc toàn mặt sau bước toner/serum, dùng 1-2 lần mỗi ngày. An toàn cho làn da dễ kích ứng đỏ.',
 N'Water (Aqua), Azelaic Acid 10%, C12-15 Alkyl Benzoate, Caprylic/Capric Triglyceride, Salicylic Acid 0.5%, Glycyrrhiza Glabra (Licorice) Root Extract, Bisabolol, Allantoin, Adenosine.',
 N'https://images.pexels.com/photos/16008945/pexels-photo-16008945.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 20),
-- ==================== 5. OBAGI MEDICAL (ID 21-25) ====================
(21, 4, 5,
 N'Toner BHA Obagi Clenziderm M.D. Pore Therapy 2% Salicylic Acid',
 'obagi-clenziderm-md-pore-therapy-2-bha-148ml',
 890000, 1050000, 50, N'148ml',
 N'Dung dịch BHA 2% chuẩn y khoa thẩm thấu cực nhanh giúp thông thoáng lỗ chân lông, gom cồi mụn ẩn nhanh chóng và mang lại cảm giác mát lạnh sảng khoái nhờ tinh dầu bạc hà.',
 N'Ấn bông tẩy trang lên vòi pump 1-2 lần, lau nhẹ nhàng lên vùng da dầu mụn 1 lần/ngày vào buổi tối. Không rửa lại. Cần dưỡng ẩm phục hồi kỹ sau bước này vì sản phẩm có độ làm sạch sâu mạnh.',
 N'Salicylic Acid 2%, Benzyl Alcohol, Chamomilla Recutita Flower Extract, Ethoxydiglycol, Ext. Violet 2, Fragrance, Glycerin, Menthol, Menthoxypropanediol, SD Alcohol 40-B, Water.',
 N'https://images.pexels.com/photos/8015790/pexels-photo-8015790.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 21),
(22, 5, 5,
 N'Kem Chống Lão Hóa Obagi Clinical Retinol 0.5 Retexturizing Cream',
 'obagi-clinical-retinol-0-5-cream-28g',
 1490000, 1750000, 36, N'28g',
 N'Kem Retinol 0.5% ứng dụng công nghệ bọc phân tử giải phóng chậm giúp giảm thiểu bong tróc, kích thích tái tạo tế bào, làm phẳng nếp nhăn và cải thiện kết cấu da rõ rệt.',
 N'Sử dụng duy nhất vào BUỔI TỐI. Lấy lượng 1 lần ấn bằng hạt đậu, thoa mỏng đều lên da khô hoàn toàn sau khi rửa mặt 15 phút. Khởi đầu 2 tối/tuần, kết hợp kem dưỡng B5/Ceramide.',
 N'Water (Aqua), Caprylic/Capric Triglyceride, Glyceryl Stearate, Retinol 0.5%, Butyrospermum Parkii (Shea) Butter, Chamomilla Recutita Flower Extract, Camellia Sinensis Leaf Extract, Tocopherol, Ascorbic Acid.',
 N'https://images.pexels.com/photos/16008945/pexels-photo-16008945.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 22),
(23, 5, 5,
 N'Serum Làm Sáng Da Obagi Professional-C Serum 15% (Vitamin C L-AA)',
 'obagi-professional-c-serum-15-30ml',
 2250000, 2550000, 25, N'30ml',
 N'Tinh chất Vitamin C nguyên chất nồng độ 15% L-Ascorbic Acid thẩm thấu sâu vào trung bì giúp trung hòa gốc tự do, làm mờ thâm nám và kích thích tổng hợp Collagen.',
 N'Dùng vào BUỔI SÁNG sau rửa mặt. Nhỏ 5-7 giọt thoa đều lên mặt và cổ, đợi 2-3 phút thẩm thấu rồi thoa kem dưỡng và kem chống nắng SPF50+. Bảo quản trong ngăn mát tủ lạnh để tránh oxy hóa.',
 N'Propylene Glycol, Water (Aqua), L-Ascorbic Acid 15%, Alcohol, Ascorbyl Glucoside, Ethoxydiglycol, Phenoxyethanol, Sorbitol, Sodium Hyaluronate, Zinc Chloride, Calcium Hydroxide.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 23),
(24, 6, 5,
 N'Kem Dưỡng Ẩm Chuyên Sâu Obagi Hydrate Facial Moisturizer',
 'obagi-hydrate-facial-moisturizer-48g',
 1150000, 1350000, 40, N'48g',
 N'Kem dưỡng ẩm công nghệ Hydromanil độc quyền giữ ẩm liên tục 8 giờ, bổ sung bơ hạt mỡ, bơ xoài và chiết xuất quả bơ giúp làm mềm da khô bong tróc do treatment mà không gây bít tắc.',
 N'Ấn 1-2 pump thoa đều lên mặt và cổ vào buổi sáng và tối ở bước khóa ẩm cuối cùng. Phù hợp để lót đệm khi dùng Retinol Obagi.',
 N'Water (Aqua), Glycerin, Caprylic/Capric Triglyceride, Butyrospermum Parkii (Shea) Butter, Mangifera Indica (Mango) Seed Butter, Persea Gratissima (Avocado) Oil, Hydrolyzed Caesalpinia Spinosa Gum (Hydromanil), Panthenol, Tocopherol.',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 24),
(25, 8, 5,
 N'Kem Trị Mụn Viêm Obagi Clenziderm M.D. Therapeutic Lotion BPO 5%',
 'obagi-clenziderm-therapeutic-lotion-bpo-5-47ml',
 1190000, 1390000, 32, N'47ml',
 N'Lotion đặc trị mụn viêm, mụn mủ chứa 5% Benzoyl Peroxide dạng vi phân tử hóa lỏng len sâu vào nang lông tiêu diệt vi khuẩn gây mụn C. acnes nhanh chóng.',
 N'Chấm trực tiếp lên nốt mụn viêm hoặc thoa lớp rất mỏng vùng mụn 1 lần/ngày. KHÔNG dùng chung lúc với Retinol hoặc Vitamin C. Tránh dính lên quần áo/vỏ gối màu tối vì BPO có thể làm bạc màu vải.',
 N'Benzoyl Peroxide 5%, Benzyl Benzoate, BHT, Dicaprylyl Ether, Dimethyl Isosorbide, Disodium EDTA, Hydroxyethyl Acrylate/Sodium Acryloyldimethyl Taurate Copolymer, Phenoxyethanol, Squalane, Water.',
 N'https://images.pexels.com/photos/16008945/pexels-photo-16008945.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 25),
 -- ==================== 6. EUCERIN (ID 26-30) ====================
(26, 5, 6,
 N'Tinh Chất Giảm Thâm Nám Eucerin Spotless Brightening Booster Serum',
 'eucerin-spotless-brightening-booster-serum-30ml',
 1190000, 1350000, 58, N'30ml',
 N'Tinh chất dưỡng sáng và làm mờ đốm nâu, thâm nám chuyên sâu nhờ hoạt chất độc quyền Thiamidol kết hợp Hyaluronic Acid đậm đặc, thấy rõ hiệu quả sau 2 tuần sử dụng.',
 N'Thoa đều lên da mặt sạch sau toner, dùng tối đa 2 lần/ngày sáng và tối (không dùng quá 4 lần sản phẩm chứa Thiamidol mỗi ngày). Bắt buộc kết hợp kem chống nắng SPF50+ ban ngày.',
 N'Aqua, Alcohol Denat., Butylene Glycol, Glycerin, Octocrylene, Isopropyl Palmitate, Cetearyl Isononanoate, Distarch Phosphate, Isobutylamido Thiazolyl Resorcinol (Thiamidol), Sodium Hyaluronate, Sodium Ascorbyl Phosphate, Tocopherol.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 26),
(27, 7, 6,
 N'Kem Chống Nắng Kiềm Dầu Eucerin Sun Dry Touch Oil Control SPF50+',
 'eucerin-sun-dry-touch-oil-control-spf50-50ml',
 480000, 549000, 95, N'50ml',
 N'Kem chống nắng phổ rộng công nghệ quang phổ tiên tiến cho da dầu mụn, chứa L-Carnitine và các hạt sắc tố hấp thụ lipid giúp kiềm dầu khô thoáng đến 8 giờ không gây bít tắc.',
 N'Ấn 2-3 pump thoa đều lên mặt và cổ trước khi ra ngoài 20 phút. Kết cấu gel-cream thấm nhanh, ráo mịn, không vón cục khi đánh phấn phủ hoặc trang điểm.',
 N'Aqua, Homosalate, Polymethylsilsesquioxane, Butyl Methoxydibenzoylmethane, Ethylhexyl Salicylate, Octocrylene, Tapioca Starch, L-Carnitine, Licochalcone A, Glycyrrhetinic Acid, Silica Dimethyl Silylate.',
 N'https://images.pexels.com/photos/8157145/pexels-photo-8157145.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 27),
(28, 1, 6,
 N'Gel Rửa Mặt Eucerin ProAcne Solution Cleansing Gel Cho Da Dầu Mụn',
 'eucerin-proacne-solution-cleansing-gel-400ml',
 445000, 499000, 70, N'400ml',
 N'Gel rửa mặt không xà phòng, không hương liệu chứa 6% Ampho-Tensides giúp loại bỏ nhẹ nhàng dầu thừa, bụi bẩn và vi khuẩn gây mụn mà không làm khô rát da.',
 N'Làm ướt mặt, tạo bọt với một lượng gel bằng đồng xu rồi massage nhẹ nhàng 45 giây. Rửa sạch với nước ấm. Dùng sáng và tối, an toàn cho da đang điều trị mụn y khoa.',
 N'Aqua, Sodium Cocoamphoacetate, Propylene Glycol, Sodium Laureth Sulfate, Sodium Chloride, Citric Acid, Sodium Benzoate, Salicylic Acid.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 28),
(29, 8, 6,
 N'Tinh Chất Giảm Mụn Eucerin ProAcne A.I. Clearing Treatment',
 'eucerin-proacne-ai-clearing-treatment-40ml',
 495000, 560000, 45, N'40ml',
 N'Kem tinh chất đặc trị mụn đầu đen, mụn ẩn và mụn viêm nhờ phức hợp 10% Hydroxy Complex (AHA, BHA, PHA) kết hợp Licochalcone A giúp thông thoáng lỗ chân lông và làm dịu nốt mụn đỏ.',
 N'Chỉ sử dụng 1 lần mỗi ngày vào BUỔI TỐI sau bước làm sạch. Thoa lớp mỏng lên toàn bộ vùng da mụn. Có thể hơi châm chích nhẹ vài phút đầu; nhớ dùng kem chống nắng ban ngày.',
 N'Aqua, Glycolic Acid, Dimethicone, Glycerin, Tapioca Starch, Cetearyl Alcohol, Glyceryl Stearate, Sodium Hydroxide, Gluconolactone (PHA), Salicylic Acid (BHA), Glycyrrhiza Inflata Root Extract (Licochalcone A), Panthenol.',
 N'https://images.pexels.com/photos/16008945/pexels-photo-16008945.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 29),
(30, 3, 6,
 N'Nước Hoa Hồng Cân Bằng Da Eucerin ProAcne Solution Toner',
 'eucerin-proacne-solution-toner-200ml',
 360000, 410000, 62, N'200ml',
 N'Toner chứa 2% Lactic Acid giúp làm sạch sâu vùng chữ T nhiều dầu, ngăn ngừa bít tắc lỗ chân lông và chuẩn bị bề mặt da thông thoáng trước các bước serum trị mụn.',
 N'Thấm nước hoa hồng vào bông tẩy trang, lau nhẹ khắp mặt đặc biệt vùng trán, mũi, cằm sau bước rửa mặt sáng và tối. Không cần rửa lại bằng nước.',
 N'Aqua, Alcohol Denat., Butylene Glycol, Poloxamer 124, Lactic Acid 2%, PEG-40 Hydrogenated Castor Oil, Sodium Hydroxide, Glyceryl Caprylate, Phenoxyethanol.',
 N'https://images.pexels.com/photos/8015790/pexels-photo-8015790.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 30),
-- ==================== 7. IMAGE SKINCARE (ID 31-35) ====================
(31, 5, 7,
 N'Serum Chống Oxy Hóa IMAGE Skincare VITAL C Hydrating Anti-Aging Serum',
 'image-skincare-vital-c-hydrating-anti-aging-serum-50ml',
 2150000, 2450000, 34, N'50ml',
 N'Tinh chất Vitamin C đa dạng bán chạy nhất của IMAGE Skincare, kết hợp 15% Vitamin C ổn định, Hyaluronic Acid, Peptides và trà xanh giúp cấp ẩm sâu, làm sáng da xỉn màu và giảm nếp nhăn mảnh.',
 N'Lấy 2-3 pump thoa đều lên mặt và cổ vào buổi sáng và tối sau bước làm sạch. Kết cấu dạng nhũ tương mịn nhẹ, đặc biệt êm dịu cho cả làn da khô và da nhạy cảm.',
 N'Aqua/Water, Tetrahexyldecyl Ascorbate, Magnesium Ascorbyl Phosphate, Sodium Ascorbyl Phosphate, Hyaluronic Acid, Palmitoyl Oligopeptide, Camellia Sinensis Leaf Extract, Vitis Vinifera Seed Extract, Vitamin E, Ceramide 3.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 31),
(32, 5, 7,
 N'Tinh Chất Làm Sáng Mờ Nám IMAGE Skincare ILUMA Intense Facial Illuminator',
 'image-skincare-iluma-intense-facial-illuminator-30ml',
 1890000, 2150000, 30, N'30ml',
 N'Serum đặc trị đốm nâu, nám mảng và tăng sắc tố sau mụn với phức hợp Tranexamic Acid, Glycolic Acid, Vitamin C và Niacinamide giúp da đều màu, rạng rỡ chuẩn lâm sàng.',
 N'Nhỏ 3-5 giọt lên da sạch vào sáng và tối trước kem dưỡng ẩm. Ban ngày bắt buộc kết hợp kem chống nắng phổ rộng SPF30 trở lên để ngăn sắc tố quay lại.',
 N'Aqua/Water, Tranexamic Acid, Niacinamide, Glycolic Acid, 3-O-Ethyl Ascorbic Acid, Acetyl Tetrapeptide-2, Glycyrrhiza Glabra (Licorice) Root Extract, Panax Ginseng Root Extract, Sodium Hyaluronate.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 32),
(33, 7, 7,
 N'Kem Chống Nắng IMAGE Skincare PREVENTION+ Daily Matte Moisturizer SPF30',
 'image-skincare-prevention-daily-matte-moisturizer-spf30-91g',
 1290000, 1480000, 44, N'91g',
 N'Kem chống nắng lai vật lý phổ rộng chứa Zinc Oxide 9.3% kết hợp công nghệ vi bọt biển hút dầu thừa giúp bề mặt da mịn lì suốt ngày dài, thích hợp cho da dầu, da mụn và da sau peel.',
 N'Thoa lượng đủ lên toàn mặt và cổ 15 phút trước khi ra nắng. Thoa lại sau mỗi 2 giờ nếu hoạt động ngoài trời hoặc ra mồ hôi nhiều.',
 N'Zinc Oxide 9.3%, Homosalate 10%, Tetrahexyldecyl Ascorbate (Vitamin C), Microsponge Technology, Arabidopsis Thaliana Extract, Panthenol, Tocopherol, Aloe Barbadensis Leaf Juice.',
 N'https://images.pexels.com/photos/8157696/pexels-photo-8157696.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 33),
(34, 1, 7,
 N'Gel Rửa Mặt Giảm Mụn IMAGE Skincare CLEAR CELL Salicylic Gel Cleanser',
 'image-skincare-clear-cell-salicylic-gel-cleanser-177ml',
 1050000, 1190000, 38, N'177ml',
 N'Sữa rửa mặt tạo bọt chứa 2% Salicylic Acid (BHA), chiết xuất lá neem, tràm trà và bạc hà giúp làm sạch sâu bã nhờn, tẩy nhẹ tế bào chết và giảm sưng đỏ mụn trứng cá.',
 N'Dùng 1-2 lần/ngày, tạo bọt với nước ấm, massage nhẹ 60 giây rồi rửa sạch với nước mát. Với da nhạy cảm chỉ nên dùng buổi tối để tránh khô căng.',
 N'Salicylic Acid 2%, Aqua/Water, Ammonium Lauryl Sulfate, Glycerin, Arnica Montana Flower Extract, Melia Azadirachta (Neem) Leaf Extract, Camellia Sinensis Leaf Extract, Mentha Viridis Leaf Oil, Tea Tree Oil.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 34),
(35, 6, 7,
 N'Kem Chống Lão Hóa IMAGE Skincare AGELESS Total Repair Crème',
 'image-skincare-ageless-total-repair-creme-56g',
 2290000, 2590000, 22, N'56.7g',
 N'Kem dưỡng ban đêm chuyên sâu kết hợp Glycolic Acid (AHA) và Retinol bọc giải phóng chậm cùng Hyaluronic Acid giúp tái tạo bề mặt da lão hóa, làm đầy nếp nhăn và cải thiện độ săn chắc.',
 N'Chỉ dùng vào BUỔI TỐI. Thoa lớp mỏng đều lên mặt và cổ 2-3 tối/tuần khi mới bắt đầu rồi tăng dần theo sức chịu đựng của da. Không dùng cho phụ nữ mang thai.',
 N'Aqua/Water, Glycolic Acid, Retinol, Sodium Hyaluronate, Ceramide 3, Tocopheryl Acetate, Ascorbyl Palmitate, Butyrospermum Parkii (Shea) Butter, Camellia Sinensis Leaf Extract, Cucumis Sativus Extract.',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 35),
-- ==================== 8. VICHY (ID 36-40) ====================
(36, 5, 8,
 N'Tinh Chất Khoáng Phục Hồi Vichy Minéral 89 Fortifying & Plumping Booster',
 'vichy-mineral-89-booster-50ml',
 895000, 1050000, 82, N'50ml',
 N'Tinh chất cấp ẩm phục hồi biểu tượng chứa 89% Nước Khoáng Núi Lửa Vichy cô đặc giàu 15 khoáng chất kết hợp Hyaluronic Acid tự nhiên giúp củng cố hàng rào da căng mướt, khỏe mạnh.',
 N'Ấn 2 giọt thoa đều lên da ẩm ngay sau bước rửa mặt hoặc toner vào sáng và tối. Thấm cực nhanh, không dính rít, lý tưởng dùng làm bước đệm trước Retinol/BHA.',
 N'Aqua/Water (89% Vichy Volcanic Water), PEG/PPG/Polybutylene Glycol-8/5/3 Glycerin, Glycerin, Butylene Glycol, Methyl Gluceth-20, Carbomer, Sodium Hyaluronate, Phenoxyethanol, Caprylyl Glycol, Citric Acid.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 36),
(37, 5, 8,
 N'Serum Giảm Thâm Nám Vichy Liftactiv Specialist B3 Dark Spots Serum',
 'vichy-liftactiv-specialist-b3-dark-spots-serum-30ml',
 1150000, 1290000, 46, N'30ml',
 N'Tinh chất đặc trị đốm nâu và nếp nhăn chứa 5% Niacinamide (B3), 8% Glycolic Acid + hoạt chất peeling, Tranexamic Acid và Peptides giúp làm mờ thâm nám đa tầng rõ rệt.',
 N'Nhỏ 3-4 giọt thoa đều lên mặt khô sạch vào sáng và tối, tránh vùng mí mắt. Kết hợp kem chống nắng SPF50+ mỗi sáng để bảo vệ da toàn diện.',
 N'Aqua/Water, Butylene Glycol, Niacinamide 5%, Hydroxyethylpiperazine Ethane Sulfonic Acid, Glycerin, Glycolic Acid, Tranexamic Acid, Allantoin, Vitamin CG, Bio-Peptides, Vichy Volcanic Water.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 37),
(38, 1, 8,
 N'Gel Rửa Mặt Giảm Dầu Mụn Vichy Normaderm Phytosolution Intensive Gel',
 'vichy-normaderm-phytosolution-purifying-gel-400ml',
 540000, 620000, 64, N'400ml',
 N'Gel rửa mặt giàu khoáng chất dành cho da dầu mụn với Kẽm, Đồng, Salicylic Acid và Probiotic Bifidus giúp làm sạch bụi mịn, giảm bã nhờn và cải thiện lỗ chân lông mà không gây khô da.',
 N'Tạo bọt nhẹ trên tay với nước, massage đều khắp mặt sáng và tối rồi rửa sạch. Độ pH sinh lý 5.5 giúp da mềm mại sau khi rửa.',
 N'Aqua/Water, Coco-Betaine, Propanediol, PEG-120 Methyl Glucose Dioleate, Sodium Chloride, Sodium Cocoyl Glycinate, Dipropylene Glycol, Zinc Gluconate, Salicylic Acid, Bifida Ferment Lysate, Copper Gluconate.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 38),
(39, 7, 8,
 N'Kem Chống Nắng Chống Lão Hóa Vichy Capital Soleil UV-Age Daily SPF50+',
 'vichy-capital-soleil-uv-age-daily-spf50-40ml',
 595000, 680000, 76, N'40ml',
 N'Sữa chống nắng kết cấu siêu lỏng công nghệ Netlock tạo màng bảo vệ mỏng nhẹ vô hình, bổ sung 2% Niacinamide, 4% Peptides và lợi khuẩn giúp ngăn ngừa đốm nâu và nếp nhăn do tia UV.',
 N'Lắc kỹ trước khi dùng. Lấy 5-6 pump thoa đều toàn mặt và cổ vào bước cuối chu trình buổi sáng, thấm tệp vào da không để lại vệt trắng.',
 N'Aqua/Water, Alcohol Denat., Diisopropyl Sebacate, Silica, Isopropyl Myristate, Ethylhexyl Salicylate, Ethylhexyl Triazone, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Niacinamide 2%, Hydrolyzed Rice Protein (Peptides), Vichy Volcanic Water.',
 N'https://images.pexels.com/photos/13779260/pexels-photo-13779260.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 39),
(40, 10, 8,
 N'Xịt Khoáng Núi Lửa Vichy Mineralizing Thermal Water Làm Dịu Da',
 'vichy-mineralizing-thermal-water-300ml',
 365000, 420000, 90, N'300ml',
 N'Xịt khoáng 100% nước khoáng núi lửa nguyên chất từ vùng Auvergne (Pháp) chứa 15 khoáng chất thiết yếu giúp cân bằng độ pH, làm dịu da kích ứng và giữ lớp trang điểm bền đẹp.',
 N'Giữ chai cách mặt 20-30cm, nhắm mắt và xịt đều vòng tròn khắp mặt. Để thẩm thấu 20-30 giây rồi thấm nhẹ phần nước dư bằng bông sạch. Dùng nhiều lần trong ngày.',
 N'100% Vichy Volcanic Mineralizing Thermal Water (giàu Canxi, Kali, Mangan, Sắt, Magie, Silic, Lưu huỳnh, Bicarbonate). Không chất bảo quản, không hương liệu.',
 N'https://images.pexels.com/photos/35899861/pexels-photo-35899861.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 40),
-- ==================== 9. AVENE (ID 41-45) ====================
(41, 10, 9,
 N'Xịt Khoáng Làm Dịu Da Nhạy Cảm Eau Thermale Avène Thermal Spring Water',
 'avene-thermal-spring-water-300ml',
 355000, 410000, 100, N'300ml',
 N'Xịt khoáng nước suối nhiệt Avène tinh khiết có hàm lượng khoáng thấp dịu nhẹ tuyệt đối, giúp làm dịu tức thì làn da nhạy cảm, da đỏ rát cháy nắng hoặc da sau laser/peel.',
 N'Xịt một lớp sương mịn lên toàn bộ khuôn mặt cách 20cm bất cứ khi nào da cảm thấy khô căng, nóng rát, sau khi tẩy trang hoặc trước bước serum HA.',
 N'Avene Thermal Spring Water (Avene Aqua) 100%, Nitrogen (khí đẩy trơ an toàn). pH trung tính 7.5, vô trùng trực tiếp từ nguồn.',
 N'https://images.pexels.com/photos/35899861/pexels-photo-35899861.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 41),
(42, 6, 9,
 N'Kem Dưỡng Phục Hồi Avène Cicalfate+ Restorative Protective Cream',
 'avene-cicalfate-plus-restorative-cream-100ml',
 495000, 560000, 68, N'100ml',
 N'Kem phục hồi da tổn thương chứa hoạt chất hậu sinh học [C+-Restore] độc quyền kết hợp Đồng-Kẽm Sulfate và nước khoáng Avène giúp tái tạo biểu bì nhanh hơn và ngăn nhiễm khuẩn.',
 N'Thoa 1-2 lần/ngày lên vùng da khô nứt, đỏ rát, da sau nặn mụn hoặc sau thủ thuật da liễu. Dùng được cho cả người lớn và trẻ em có làn da siêu nhạy cảm.',
 N'Avene Thermal Spring Water, Caprylic/Capric Triglyceride, Mineral Oil, Glycerin, Hydrogenated Vegetable Oil, Zinc Oxide, Propylene Glycol, Aquaphilus Dolomiae Ferment Filtrate ([C+-Restore]), Copper Sulfate, Zinc Sulfate.',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 42),
(43, 1, 9,
 N'Gel Rửa Mặt Dịu Nhẹ Avène Cleanance Cleansing Gel Cho Da Dầu Mụn',
 'avene-cleanance-cleansing-gel-400ml',
 485000, 550000, 54, N'400ml',
 N'Gel rửa mặt không xà phòng chứa hoạt chất Comedoclastin từ hạt kế sữa kết hợp nước khoáng Avène giúp giảm bóng nhờn, làm sạch mụn đầu đen mà vẫn êm dịu cho da mụn nhạy cảm.',
 N'Lấy một lượng nhỏ tạo bọt trên da ẩm vào sáng và tối, massage nhẹ 30-45 giây rồi rửa sạch với nước mát. Dùng được cho cả mặt và vùng lưng bị mụn.',
 N'Avene Thermal Spring Water, Water (Aqua), Zinc Coceth Sulfate, Lauryl Betaine, Decyl Glucoside, Ceteareth-60 Myristyl Glycol, Polysorbate 20, Silybum Marianum Fruit Extract (Comedoclastin), Zinc Gluconate.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 43),
(44, 3, 9,
 N'Nước Cân Bằng Làm Dịu Da Nhạy Cảm Avène Gentle Toning Lotion',
 'avene-gentle-toning-lotion-200ml',
 490000, 555000, 42, N'200ml',
 N'Lotion cân bằng 2 lớp giàu nước khoáng Avène và hạt Silicate tự nhiên giúp làm mềm da, tạo lớp màng bảo vệ dịu nhẹ cho làn da khô và da nhạy cảm không cồn.',
 N'Lắc đều chai trước mỗi lần sử dụng để trộn đều lớp khoáng Silicate dưới đáy. Thấm ra bông cotton lau nhẹ khắp mặt và cổ sau bước làm sạch sáng/tối.',
 N'Avene Thermal Spring Water (98%), Fragrance (Parfum), Hydrogenated Starch Hydrolysate, PEG-7 Glyceryl Cocoate, Phenoxyethanol, Stearalkonium Hectorite, Trisodium EDTA, Silica.',
 N'https://images.pexels.com/photos/8015790/pexels-photo-8015790.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 44),
(45, 9, 9,
 N'Mặt Nạ Cấp Ẩm Làm Dịu Da Avène Soothing Radiance Mask',
 'avene-soothing-radiance-mask-50ml',
 590000, 660000, 36, N'50ml',
 N'Mặt nạ kem giàu chiết xuất trái cây đỏ chống oxy hóa, Vitamin E và nước khoáng Avène giúp hồi sinh tức thì làn da mệt mỏi, xỉn màu và thiếu ẩm chỉ sau 10-15 phút.',
 N'Thoa một lớp dày đều lên mặt và cổ đã làm sạch, thư giãn 10-15 phút rồi lau nhẹ phần dư bằng bông ẩm hoặc xịt khoáng Avène. Dùng 1-2 lần/tuần.',
 N'Avene Thermal Spring Water, Mineral Oil, Caprylic/Capric Triglyceride, Water, Carthamus Tinctorius (Safflower) Seed Oil, Glycerin, Ribes Rubrum Fruit Extract, Rubus Idaeus Fruit Extract, Vaccinium Myrtillus Fruit Extract, Tocopheryl Glucoside.',
 N'https://images.pexels.com/photos/6914554/pexels-photo-6914554.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 45),
-- ==================== 10. MARTIDERM (ID 46-50) ====================
(46, 7, 10,
 N'Kem Chống Nắng Phổ Rộng MartiDerm The Originals Proteos Screen SPF50+',
 'martiderm-the-originals-proteos-screen-spf50-40ml',
 990000, 1350000, 85, N'40ml',
 N'Kem chống nắng phổ rộng cao cấp bảo vệ da khỏi tia UVA, UVB, tia hồng ngoại (IR) và ánh sáng xanh (HEV), bổ sung Proteoglycans và Hyaluronic Acid giúp chống lão hóa, khô ráo mịn mượt.',
 N'Thoa đều lượng đủ lên mặt, cổ và đường viền cổ vào bước cuối chu trình buổi sáng trước khi ra nắng 20 phút. Kết cấu cream-to-powder ráo mịn tức thì, phù hợp mọi loại da kể cả da dầu mụn.',
 N'Aqua, Butylene Glycol, Propylene Glycol, Ethylhexyl Methoxycinnamate, Homosalate, Ethylhexyl Salicylate, Bis-Ethylhexyloxyphenol Methoxyphenyl Triazine, Proteoglycans, Sodium Hyaluronate, Silicon Complex, Cocoa Extract (HEV protection).',
 N'https://images.pexels.com/photos/8157145/pexels-photo-8157145.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 46),
(47, 5, 10,
 N'Tinh Chất Ampoule MartiDerm Platinum Photo-Age HA+ (15% Vitamin C)',
 'martiderm-platinum-photo-age-ha-plus-10-ampoules',
 890000, 1080000, 48, N'10 ống x 2ml',
 N'Ống tinh chất chống lão hóa quang học đậm đặc chứa 15% Vitamin C-Tech nguyên chất, 3% Proteum 89+ và Hyaluronic Acid phân tử thấp giúp làm sáng da rạng rỡ, săn chắc và mờ nếp nhăn rõ rệt.',
 N'Lắc nhẹ ống trước khi mở, dùng 1/2 ống cho mỗi lần thoa vào buổi sáng trước kem chống nắng (1 ống dùng tối đa trong 2 ngày, đậy nắp bảo quản ngăn mát tủ lạnh để giữ độ tươi của Vitamin C).',
 N'Aqua, Ascorbic Acid 15% (Vitamin C-Tech), Proteum 89+ (3%), Sodium Hyaluronate, Vitamin A, Vitamin E, Vitamin F, Bifida Ferment Lysate (Repair Complex), Propanediol.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 1, 1, 47),
(48, 5, 10,
 N'Tinh Chất Ampoule MartiDerm Pigment Zero DSP-Bright Giảm Đốm Sắc Tố',
 'martiderm-pigment-zero-dsp-bright-10-ampoules',
 820000, 990000, 40, N'10 ống x 2ml',
 N'Ống tinh chất chuyên biệt giảm nám, tàn nhang và thâm mụn với phức hợp DSP-TX Complex (Tranexamic Acid, Hexylresorcinol, Phytic Acid) và 5% Vitamin C-Tech chỉ tác động đúng vùng da có đốm sắc tố.',
 N'Sử dụng 1/2 ống vào buổi sáng và/hoặc tối trên nền da sạch khô, tập trung vỗ nhẹ vùng có thâm nám. Kết hợp kem chống nắng phổ rộng MartiDerm ban ngày để đạt hiệu quả cao nhất.',
 N'Aqua, Tranexamic Acid, 5% Vitamin C-Tech, Hexylresorcinol, Phytic Acid, Bellis Perennis (Daisy) Flower Extract, Lepidium Sativum Sprout Extract (Genistein), Lactokine.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 48),
(49, 9, 10,
 N'Mặt Nạ Đất Sét Làm Sạch Sâu MartiDerm Essentials Pure Mask',
 'martiderm-essentials-pure-mask-75ml',
 650000, 780000, 45, N'75ml',
 N'Mặt nạ đất sét trắng Kaolin kết hợp 2% Salicylic Acid (BHA), chiết xuất cây phỉ, hương thảo và Proteoglycans giúp hút sạch dầu thừa, se khít lỗ chân lông và làm dịu da mụn mà không gây khô căng.',
 N'Thoa lớp đều lên toàn mặt sạch (tránh vùng mắt và môi), để yên 10-15 phút cho đến khi mặt nạ hơi se lại rồi rửa sạch bằng nước ấm. Dùng 1-2 lần/tuần cho da dầu, da hỗn hợp.',
 N'Aqua, Kaolin 20%, Salicylic Acid 2%, Proteoglycans, Hamamelis Virginiana (Witch Hazel) Leaf Extract, Rosmarinus Officinalis (Rosemary) Leaf Extract, Centella Asiatica Extract, Niacinamide.',
 N'https://images.pexels.com/photos/6914554/pexels-photo-6914554.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 49),
(50, 3, 10,
 N'Nước Hoa Hồng Kiềm Dầu MartiDerm Essentials Balancing Toner',
 'martiderm-essentials-balancing-toner-200ml',
 590000, 690000, 52, N'200ml',
 N'Toner cân bằng dành riêng cho da dầu và da hỗn hợp chứa 1% Salicylic Acid, 1% Vitamin C, Proteoglycans và Prebiotics giúp làm sạch sâu lỗ chân lông, điều tiết dầu nhờn và cân bằng hệ vi sinh da.',
 N'Thấm ướt bông tẩy trang, lau nhẹ khắp mặt và cổ sau bước sữa rửa mặt vào sáng và tối. Không rửa lại với nước, tiếp tục các bước tinh chất và dưỡng ẩm.',
 N'Aqua, Propanediol, Salicylic Acid 1%, Proteoglycans, Ascorbyl Glucoside (Vitamin C), Prebiotics (Lactitol & Xylitol), Calendula Officinalis Flower Extract, Bamboo Extract, Witch Hazel.',
 N'https://images.pexels.com/photos/8015790/pexels-photo-8015790.jpeg?auto=compress&cs=tinysrgb&w=800',
 0, 1, 50);
SET IDENTITY_INSERT SanPham OFF;
GO

INSERT INTO SanPham_ThanhPhan (MaSanPham, MaThanhPhan, NongDo)
VALUES
-- La Roche-Posay (ID 1-5)
(1,  11, N'0.5% Zinc PCA'),
(2,  8,  N'5% Panthenol'),
(2,  14, N'Madecassoside'),
(2,  11, N'Phức hợp Đồng-Kẽm'),
(4,  4,  N'Niacinamide'),
(4,  1,  N'Salicylic Acid & LHA'),
(4,  11, N'Zinc PCA'),
(5,  5,  N'2 dạng Hyaluronic Acid'),
(5,  8,  N'5% Vitamin B5'),
(5,  14, N'Madecassoside'),
-- Bioderma (ID 6-10)
(7,  11, N'Zinc Gluconate'),
(8,  11, N'Zinc Sulfate'),
(9,  14, N'Centella Asiatica'),
(9,  5,  N'Sodium Hyaluronate'),
(9,  11, N'Zinc Oxide & Sulfate'),
(10, 1,  N'Salicylic Acid'),
(10, 2,  N'Glycolic Acid'),
-- CeraVe (ID 11-15)
(11, 7,  N'3 Ceramide thiết yếu'),
(11, 4,  N'Niacinamide'),
(11, 5,  N'Hyaluronic Acid'),
(12, 7,  N'3 Ceramide thiết yếu'),
(12, 5,  N'Hyaluronic Acid'),
(13, 1,  N'0.5% Salicylic Acid'),
(13, 4,  N'Niacinamide'),
(13, 7,  N'3 Ceramide thiết yếu'),
(13, 5,  N'Hyaluronic Acid'),
(14, 7,  N'3 Ceramide thiết yếu'),
(14, 5,  N'Hyaluronic Acid'),
(15, 3,  N'Retinol bọc phân tử'),
(15, 4,  N'Niacinamide'),
(15, 7,  N'3 Ceramide thiết yếu'),
-- Paula's Choice (ID 16-20)
(16, 1,  N'2% Salicylic Acid'),
(17, 2,  N'8% Glycolic Acid'),
(17, 5,  N'Sodium Hyaluronate'),
(17, 8,  N'Panthenol'),
(18, 4,  N'10% Niacinamide'),
(18, 6,  N'Ascorbyl Glucoside'),
(18, 5,  N'Sodium Hyaluronate'),
(18, 8,  N'Panthenol'),
(19, 3,  N'1% Retinol nguyên chất'),
(19, 15, N'Phức hợp Peptides'),
(19, 6,  N'Sodium Ascorbyl Phosphate'),
(19, 7,  N'Ceramide NG'),
(20, 9,  N'10% Azelaic Acid'),
(20, 1,  N'0.5% Salicylic Acid'),
-- Obagi Medical (ID 21-25)
(21, 1,  N'2% Salicylic Acid'),
(22, 3,  N'0.5% Retinol'),
(22, 6,  N'Ascorbic Acid'),
(23, 6,  N'15% L-Ascorbic Acid'),
(23, 5,  N'Sodium Hyaluronate'),
(24, 8,  N'Panthenol'),
(25, 10, N'5% Benzoyl Peroxide'),
-- Eucerin (ID 26-30)
(26, 13, N'Thiamidol độc quyền'),
(26, 5,  N'Hyaluronic Acid cô đặc'),
(26, 6,  N'Vitamin C dẫn xuất'),
(28, 1,  N'Salicylic Acid dịu nhẹ'),
(29, 2,  N'Glycolic Acid (10% Hydroxy)'),
(29, 1,  N'Salicylic Acid'),
(29, 8,  N'Panthenol'),
-- IMAGE Skincare (ID 31-35)
(31, 6,  N'15% Phức hợp Vitamin C'),
(31, 5,  N'Hyaluronic Acid'),
(31, 15, N'Palmitoyl Oligopeptide'),
(31, 7,  N'Ceramide 3'),
(32, 12, N'Tranexamic Acid'),
(32, 4,  N'Niacinamide'),
(32, 2,  N'Glycolic Acid'),
(32, 6,  N'3-O-Ethyl Ascorbic Acid'),
(32, 15, N'Acetyl Tetrapeptide-2'),
(32, 5,  N'Sodium Hyaluronate'),
(33, 6,  N'Tetrahexyldecyl Ascorbate'),
(33, 8,  N'Panthenol'),
(34, 1,  N'2% Salicylic Acid'),
(35, 2,  N'Glycolic Acid'),
(35, 3,  N'Retinol giải phóng chậm'),
(35, 5,  N'Sodium Hyaluronate'),
(35, 7,  N'Ceramide 3'),
(35, 6,  N'Ascorbyl Palmitate'),
-- Vichy (ID 36-40)
(36, 5,  N'Hyaluronic Acid tự nhiên'),
(37, 4,  N'5% Niacinamide'),
(37, 2,  N'Glycolic Acid'),
(37, 12, N'Tranexamic Acid'),
(37, 6,  N'Vitamin CG'),
(37, 15, N'Bio-Peptides'),
(38, 1,  N'0.5% Salicylic Acid'),
(38, 11, N'Zinc Gluconate'),
(39, 4,  N'2% Niacinamide'),
(39, 15, N'4% Peptides'),
-- Avene (ID 41-45)
(42, 11, N'Zinc Oxide & Zinc Sulfate'),
(43, 11, N'Zinc Gluconate'),
-- MartiDerm (ID 46-50)
(46, 5,  N'Hyaluronic Acid & Proteoglycans'),
(47, 6,  N'15% Vitamin C-Tech'),
(47, 5,  N'Hyaluronic Acid phân tử thấp'),
(47, 3,  N'Vitamin A chống lão hóa'),
(48, 12, N'Tranexamic Acid (DSP-TX)'),
(48, 6,  N'5% Vitamin C-Tech'),
(49, 1,  N'2% Salicylic Acid'),
(49, 14, N'Centella Asiatica'),
(49, 4,  N'Niacinamide'),
(50, 1,  N'1% Salicylic Acid'),
(50, 6,  N'1% Vitamin C');
GO
-- ============================================================
-- 2. BANG SANPHAM_VANDEDA (145 dong phu deu 50 SP & 12 van de da)
-- MaVanDeDa:
-- 1:Da dau | 2:Da kho | 3:Da hon hop | 4:Da nhay cam
-- 5:Mun trung ca/viem | 6:Bit tac/mun an | 7:Dom den/tham nam
-- 8:Nep nhan/lao hoa | 9:Thieu am | 10:Phuc hoi sau treatment
-- 11:Bao ve tia UV | 12:Da xin mau
-- ============================================================
INSERT INTO SanPham_VanDeDa (MaSanPham, MaVanDeDa)
VALUES
-- SP 1-5 (La Roche-Posay)
(1, 1), (1, 3), (1, 5), (1, 6),
(2, 2), (2, 4), (2, 9), (2, 10),
(3, 1), (3, 3), (3, 5), (3, 11),
(4, 1), (4, 5), (4, 6), (4, 7),
(5, 2), (5, 4), (5, 8), (5, 9), (5, 10),
-- SP 6-10 (Bioderma)
(6, 4), (6, 2), (6, 10),
(7, 1), (7, 3), (7, 5), (7, 6),
(8, 1), (8, 3), (8, 5),
(9, 4), (9, 10),
(10, 1), (10, 5), (10, 6), (10, 11),
-- SP 11-15 (CeraVe)
(11, 1), (11, 3), (11, 6),
(12, 2), (12, 4), (12, 9), (12, 10),
(13, 1), (13, 6),
(14, 2), (14, 4), (14, 9), (14, 10),
(15, 7), (15, 8), (15, 6),
-- SP 16-20 (Paula's Choice)
(16, 1), (16, 3), (16, 6),
(17, 2), (17, 7), (17, 8), (17, 12),
(18, 1), (18, 3), (18, 6), (18, 7),
(19, 8), (19, 7),
(20, 4), (20, 5), (20, 7),
-- SP 21-25 (Obagi Medical)
(21, 1), (21, 5), (21, 6),
(22, 8), (22, 7),
(23, 7), (23, 8), (23, 12),
(24, 2), (24, 9), (24, 10),
(25, 1), (25, 5),
-- SP 26-30 (Eucerin)
(26, 7), (26, 12),
(27, 1), (27, 3), (27, 11),
(28, 1), (28, 3), (28, 5), (28, 6),
(29, 1), (29, 5), (29, 6),
(30, 1), (30, 3), (30, 6),
-- SP 31-35 (IMAGE Skincare)
(31, 2), (31, 4), (31, 7), (31, 8), (31, 9), (31, 12),
(32, 7), (32, 12),
(33, 1), (33, 3), (33, 11),
(34, 1), (34, 5), (34, 6),
(35, 2), (35, 8),
-- SP 36-40 (Vichy)
(36, 2), (36, 4), (36, 9), (36, 10),
(37, 7), (37, 8), (37, 12),
(38, 1), (38, 3), (38, 5), (38, 6),
(39, 3), (39, 8), (39, 11),
(40, 4), (40, 9), (40, 10),
-- SP 41-45 (Avene)
(41, 2), (41, 4), (41, 9), (41, 10),
(42, 2), (42, 4), (42, 10),
(43, 1), (43, 3), (43, 4), (43, 5),
(44, 2), (44, 4), (44, 9),
(45, 2), (45, 4), (45, 9), (45, 12),
-- SP 46-50 (MartiDerm)
(46, 3), (46, 8), (46, 11),
(47, 2), (47, 7), (47, 8), (47, 12),
(48, 7), (48, 12),
(49, 1), (49, 3), (49, 6),
(50, 1), (50, 3), (50, 6);
GO

SET IDENTITY_INSERT PhacDoChamSoc ON;

INSERT INTO PhacDoChamSoc (
    MaPhacDo, TenPhacDo, DuongDanSlug, MaVanDeDa, DoTuoiPhuHop,
    CapDo, MoTa, HinhAnhUrl, TrangThaiHienThi, ViTriHienThi
)
VALUES
(1, N'Phác Đồ Kiềm Dầu & Thông Thoáng Lỗ Chân Lông Cơ Bản',
 'phac-do-kiem-dau-giam-mun-an-co-ban', 6, N'Tuổi dậy thì - 24 tuổi', 'CO_BAN',
 N'Quy trình 4 bước tối giản nhưng hiệu quả cao dành cho da dầu, bít tắc lỗ chân lông và mụn ẩn mới bắt đầu làm quen BHA 2%. Tập trung làm sạch kép, đẩy nhân mụn ẩn êm dịu và chống nắng ráo mịn.',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 1),

(2, N'Phác Đồ Đặc Trị Mụn Viêm & Ngừa Thâm Chuẩn Y Khoa',
 'phac-do-dac-tri-mun-viem-ngua-tham', 5, N'18 - 34 tuổi', 'NANG_CAO',
 N'Phác đồ 5 bước nhắm thẳng vào vi khuẩn gây mụn C. acnes nhờ sự kết hợp khoa học giữa gel rửa mặt dịu nhẹ, Effaclar Duo+M ban ngày và chấm mụn BPO 5% buổi tối giúp gom cồi nhanh, hạn chế thâm sẹo.',
 N'https://images.pexels.com/photos/16008945/pexels-photo-16008945.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 2),

(3, N'Phác Đồ Phục Hồi Hàng Rào Da Sau Peel & Treatment',
 'phac-do-phuc-hoi-da-sau-treatment', 10, N'Mọi độ tuổi', 'CO_BAN',
 N'Giải pháp cấp cứu cho làn da đang đỏ rát, bong tróc hoặc suy yếu hàng rào lipid sau khi peel da, laser hay dùng Retinol/BHA quá liều. Bổ sung 5% Vitamin B5, Ceramide và nước khoáng làm dịu tức thì.',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 3),

(4, N'Phác Đồ Mờ Thâm Nám & Làm Sáng Đều Màu Da Chuyên Sâu',
 'phac-do-mo-tham-nam-sang-da-chuyen-sau', 7, N'25 - 45+ tuổi', 'NANG_CAO',
 N'Phối hợp đa cơ chế ức chế sắc tố Melanin với Thiamidol độc quyền buổi sáng và phức hợp Tranexamic Acid + Niacinamide buổi tối, khóa chặt bằng kem chống nắng phổ rộng chống tia UVA dài và ánh sáng xanh.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 4),

(5, N'Phác Đồ Chống Lão Hóa Kinh Điển: Sáng Vitamin C – Tối Retinol',
 'phac-do-chong-lao-hoa-vitamin-c-retinol', 8, N'Từ 25 tuổi trở lên', 'NANG_CAO',
 N'Chu trình vàng chống lão hóa được giới da liễu công nhận: chống oxy hóa và bảo vệ Collagen ban ngày bằng 15% Vitamin C L-AA, kết hợp tái tạo bề mặt và làm mờ nếp nhăn ban đêm bằng Retinol 0.5%.',
 N'https://images.pexels.com/photos/8015790/pexels-photo-8015790.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 5),

(6, N'Phác Đồ Làm Dịu & Củng Cố Da Siêu Nhạy Cảm',
 'phac-do-lam-diu-da-sieu-nhay-cam', 4, N'Mọi độ tuổi', 'CO_BAN',
 N'Tối giản tối đa thành phần không cồn, không hương liệu cho làn da mỏng yếu, dễ châm chích khi thay đổi thời tiết. Tập trung làm sạch bằng Micellar sinh học, nước khoáng núi lửa và kem phục hồi Cicalfate+.',
 N'https://images.pexels.com/photos/6914554/pexels-photo-6914554.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 6),

(7, N'Phác Đồ Cấp Ẩm Sâu Khóa Ẩm 24H Cho Da Khô Bong Tróc',
 'phac-do-cap-am-sau-cho-da-kho', 2, N'Mọi độ tuổi', 'CO_BAN',
 N'Cung cấp độ ẩm đa tầng cho làn da thiếu dầu thiếu nước bằng sữa rửa mặt không tạo bọt, tinh chất Vitamin C cấp ẩm dạng nhũ tương và kem dưỡng 3 loại Ceramide thiết yếu.',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 7),

(8, N'Phác Đồ Se Khít Lỗ Chân Lông & Kiểm Soát Bã Nhờn Toàn Diện',
 'phac-do-se-khit-lo-chan-long-kiem-dau', 1, N'18 - 34 tuổi', 'NANG_CAO',
 N'Kết hợp bộ đôi vàng Niacinamide 10% + Salicylic Acid 1% giúp điều tiết tuyến bã nhờn bền vững, giảm bóng dầu vùng chữ T kết hợp mặt nạ đất sét Kaolin làm sạch sâu hàng tuần.',
 N'https://images.pexels.com/photos/35899861/pexels-photo-35899861.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 8),

(9, N'Phác Đồ Tái Tạo Bề Mặt & Bật Tông Da Xỉn Màu (AHA + Vitamin C)',
 'phac-do-tai-tao-da-xin-mau-aha-vitc', 12, N'25 - 44 tuổi', 'NANG_CAO',
 N'Đánh thức làn da mệt mỏi, sần sùi thiếu sức sống bằng 8% AHA loại bỏ tế bào sừng buổi tối và ống tinh chất Ampoule 15% Vitamin C buổi sáng mang lại bề mặt căng bóng rạng rỡ.',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 9),

(10, N'Phác Đồ Cân Bằng Da Hỗn Hợp & Mờ Thâm Đỏ Cho Người Mới',
 'phac-do-can-bang-da-hon-hop-mo-tham', 3, N'18 - 34 tuổi', 'CO_BAN',
 N'Thiết kế riêng cho da hỗn hợp thiên dầu có thâm sau mụn mới bắt đầu treatment: cấp khoáng cân bằng, mờ thâm đỏ bằng Azelaic Acid 10% ban ngày và Retinol bọc dịu nhẹ buổi tối.',
 N'https://images.pexels.com/photos/8157145/pexels-photo-8157145.jpeg?auto=compress&cs=tinysrgb&w=1000', 1, 10);

SET IDENTITY_INSERT PhacDoChamSoc OFF;
GO

-- ============================================================
-- 2. BANG BUOCPHACDO (45 buoc gan voi SanPham ID 1..50)
-- ============================================================
INSERT INTO BuocPhacDo (MaPhacDo, MaSanPham, BuoiSuDung, TenBuoc, HuongDanBuoc, TrangThaiHienThi, ViTriHienThi)
VALUES
-- Phac do 1: Kiem dau & mun an co ban (4 buoc)
(1, 7,  'TOI',     N'Bước 1: Tẩy trang làm sạch dầu thừa',        N'Thấm Bioderma Sébium H2O ra bông lau sạch kem chống nắng và bụi mịn mỗi tối.', 1, 1),
(1, 1,  'CA_NGAY', N'Bước 2: Rửa mặt dịu nhẹ pH 5.5',             N'Tạo bọt kỹ Gel La Roche-Posay Effaclar, massage 45 giây rồi rửa sạch sáng và tối.', 1, 2),
(1, 16, 'TOI',     N'Bước 3: Tẩy tế bào chết hóa học 2% BHA',     N'Vỗ nhẹ Paula''s Choice 2% BHA 2-3 tối/tuần giúp thông thoáng lỗ chân lông, đẩy mụn ẩn.', 1, 3),
(1, 3,  'SANG',    N'Bước 4: Chống nắng kiềm dầu SPF50+',         N'Thoa đủ 2 đốt ngón tay La Roche-Posay UVmune 400 Oil Control mỗi sáng trước khi ra ngoài.', 1, 4),

-- Phac do 2: Dac tri mun viem & ngua tham (5 buoc)
(2, 28, 'CA_NGAY', N'Bước 1: Làm sạch sâu kháng khuẩn',           N'Rửa mặt sáng tối với Eucerin ProAcne Cleansing Gel để loại bỏ dầu thừa không gây khô rát.', 1, 1),
(2, 30, 'CA_NGAY', N'Bước 2: Cân bằng và làm thông thoáng da',    N'Lau nhẹ vùng chữ T bằng Eucerin ProAcne Toner chứa 2% Lactic Acid.', 1, 2),
(2, 4,  'SANG',    N'Bước 3: Kem giảm mụn & ngừa thâm ban ngày',  N'Thoa lớp mỏng La Roche-Posay Effaclar Duo+M lên vùng da mụn vào buổi sáng.', 1, 3),
(2, 25, 'TOI',     N'Bước 4: Chấm diệt khuẩn nốt mụn viêm tối',   N'Chấm trực tiếp Obagi BPO 5% lên đầu mụn sưng viêm vào buổi tối (không dùng chung Vitamin C/Retinol).', 1, 4),
(2, 27, 'SANG',    N'Bước 5: Chống nắng ráo mịn không bít tắc',   N'Thoa Eucerin Sun Dry Touch Oil Control SPF50+ bảo vệ vùng mụn khỏi thâm sạm do tia UV.', 1, 5),

-- Phac do 3: Phuc hoi hang rao da sau treatment (5 buoc)
(3, 6,  'TOI',     N'Bước 1: Tẩy trang sinh học siêu dịu nhẹ',    N'Lau nhẹ nhàng bằng Bioderma Sensibio H2O nắp hồng, tuyệt đối không chà xát mạnh.', 1, 1),
(3, 12, 'CA_NGAY', N'Bước 2: Rửa mặt không bọt bảo toàn màng ẩm', N'Massage nhẹ CeraVe Hydrating Cleanser với nước mát để không làm mất lipid tự nhiên.', 1, 2),
(3, 41, 'CA_NGAY', N'Bước 3: Xịt khoáng làm dịu nóng rát',        N'Xịt một lớp sương mịn nước khoáng Avène giúp hạ nhiệt và cấp ẩm nền trước serum.', 1, 3),
(3, 5,  'CA_NGAY', N'Bước 4: Serum HA & Vitamin B5 cấp nước sâu', N'Vỗ nhẹ 3 giọt La Roche-Posay Hyalu B5 lên nền da còn ẩm để thúc đẩy tái tạo biểu bì.', 1, 4),
(3, 2,  'CA_NGAY', N'Bước 5: Khóa ẩm & phục hồi hàng rào da',     N'Thoa La Roche-Posay Cicaplast Baume B5+ khóa ẩm toàn mặt, bôi dày hơn ở vùng bong tróc.', 1, 5),

-- Phac do 4: Mo tham nam & sang da chuyen sau (4 buoc)
(4, 11, 'CA_NGAY', N'Bước 1: Làm sạch dịu nhẹ giữ ẩm Ceramide',   N'Rửa mặt sáng tối với CeraVe Foaming Facial Cleanser cho bề mặt da thông thoáng.', 1, 1),
(4, 26, 'SANG',    N'Bước 2: Tinh chất Thiamidol ức chế nám sáng',N'Thoa Eucerin Spotless Brightening Booster Serum buổi sáng giúp ngăn tổng hợp Melanin.', 1, 2),
(4, 32, 'TOI',     N'Bước 3: Tinh chất Tranexamic Acid buổi tối', N'Nhỏ 4 giọt IMAGE ILUMA Intense Facial Illuminator buổi tối để mờ đốm nâu đa tầng.', 1, 3),
(4, 46, 'SANG',    N'Bước 4: Chống nắng phổ rộng chống ánh sáng xanh', N'Thoa MartiDerm Proteos Screen SPF50+ đều đặn mỗi sáng để bảo vệ thành quả trị nám.', 1, 4),

-- Phac do 5: Chong lao hoa Sang Vitamin C - Toi Retinol (5 buoc)
(5, 12, 'CA_NGAY', N'Bước 1: Làm sạch êm dịu không khô căng',     N'Dùng CeraVe Hydrating Facial Cleanser buổi sáng và tối để hạn chế bong tróc khi dùng Retinol.', 1, 1),
(5, 23, 'SANG',    N'Bước 2: Chống oxy hóa 15% Vitamin C sáng',   N'Nhỏ 5 giọt Obagi Professional-C 15% buổi sáng giúp sáng da và nhân đôi bảo vệ chống nắng.', 1, 2),
(5, 22, 'TOI',     N'Bước 3: Tái tạo chống lão hóa Retinol 0.5%', N'Thoa lượng bằng hạt đậu Obagi Retinol 0.5% vào 2-3 tối/tuần trên da khô hoàn toàn.', 1, 3),
(5, 24, 'CA_NGAY', N'Bước 4: Dưỡng ẩm chuyên sâu 8 giờ',          N'Thoa Obagi Hydrate Moisturizer sau serum sáng/tối để làm mềm và giảm kích ứng Retinol.', 1, 4),
(5, 39, 'SANG',    N'Bước 5: Chống nắng ngừa nếp nhăn SPF50+',    N'Dùng Vichy Capital Soleil UV-Age Daily mỗi sáng chứa Peptides chống lão hóa quang học.', 1, 5),

-- Phac do 6: Lam diu da sieu nhay cam (4 buoc)
(6, 6,  'TOI',     N'Bước 1: Làm sạch bụi bẩn bằng Micellar hồng',N'Làm sạch nhẹ nhàng với Bioderma Sensibio H2O không cồn, không hương liệu.', 1, 1),
(6, 41, 'CA_NGAY', N'Bước 2: Cấp ẩm làm dịu tức thì với nước khoáng', N'Xịt khoáng Avène Thermal Spring Water bất cứ khi nào da căng rát và trước bước serum.', 1, 2),
(6, 36, 'CA_NGAY', N'Bước 3: Củng cố hàng rào da với 89% khoáng', N'Ấn 2 giọt Vichy Minéral 89 vỗ nhẹ sáng tối tăng cường sức đề kháng biểu bì.', 1, 3),
(6, 42, 'TOI',     N'Bước 4: Kem dưỡng phục hồi kháng khuẩn',     N'Thoa lớp mỏng Avène Cicalfate+ vào buổi tối giúp làm dịu vùng da đỏ kích ứng.', 1, 4),

-- Phac do 7: Cap am sau cho da kho bong troc (4 buoc)
(7, 12, 'CA_NGAY', N'Bước 1: Rửa mặt cấp ẩm không tạo bọt',       N'Làm sạch êm dịu bằng CeraVe Hydrating Facial Cleanser sáng và tối.', 1, 1),
(7, 44, 'CA_NGAY', N'Bước 2: Cân bằng mềm mượt da khô',           N'Lắc đều Avène Gentle Toning Lotion, thấm bông lau nhẹ giúp làm mềm lớp sừng khô.', 1, 2),
(7, 31, 'CA_NGAY', N'Bước 3: Tinh chất Vitamin C cấp ẩm sâu',     N'Thoa 2 pump IMAGE VITAL C Hydrating Serum giàu HA và Ceramide nuôi dưỡng da căng mướt.', 1, 3),
(7, 14, 'CA_NGAY', N'Bước 4: Khóa ẩm 24H với 3 loại Ceramide',    N'Thoa đều CeraVe Moisturising Cream sáng và tối ngăn mất nước qua biểu bì.', 1, 4),

-- Phac do 8: Se khit lo chan long & kiem soat ba nhon (5 buoc)
(8, 11, 'CA_NGAY', N'Bước 1: Rửa mặt sạch sâu cân bằng dầu',      N'Dùng CeraVe Foaming Facial Cleanser làm sạch bã nhờn dư thừa sáng và tối.', 1, 1),
(8, 50, 'CA_NGAY', N'Bước 2: Toner kiềm dầu chứa 1% BHA',         N'Lau nhẹ toàn mặt bằng MartiDerm Balancing Toner giúp thông thoáng lỗ chân lông.', 1, 2),
(8, 18, 'CA_NGAY', N'Bước 3: Tinh chất 10% Niacinamide se khít LCL', N'Nhỏ 3 giọt Paula''s Choice 10% Niacinamide Booster sáng và tối để giảm tiết dầu.', 1, 3),
(8, 49, 'TOI',     N'Bước 4: Đắp mặt nạ đất sét hút bã nhờn',     N'Đắp MartiDerm Pure Mask 10-15 phút 1-2 lần/tuần vào buổi tối rồi rửa sạch bằng nước ấm.', 1, 4),
(8, 33, 'SANG',    N'Bước 5: Chống nắng mịn lì vi bọt biển',      N'Thoa IMAGE PREVENTION+ Daily Matte SPF30 mỗi sáng giữ da ráo mịn không bóng nhờn.', 1, 5),

-- Phac do 9: Tai tao da xin mau AHA + Vitamin C (4 buoc)
(9, 38, 'CA_NGAY', N'Bước 1: Rửa mặt thanh lọc da sáng khỏe',     N'Làm sạch da sáng và tối bằng Vichy Normaderm Phytosolution Gel.', 1, 1),
(9, 47, 'SANG',    N'Bước 2: Ampoule 15% Vitamin C bật tông sáng',N'Thoa 1/2 ống MartiDerm Photo-Age HA+ mỗi sáng giúp da rạng rỡ và chống oxy hóa mạnh.', 1, 2),
(9, 17, 'TOI',     N'Bước 3: Tẩy tế bào chết bề mặt 8% AHA tối',  N'Thoa Paula''s Choice 8% AHA Gel 2-3 tối/tuần giúp làm mịn nền da thô ráp, xỉn màu.', 1, 3),
(9, 46, 'SANG',    N'Bước 4: Chống nắng phổ rộng bắt buộc',       N'Thoa MartiDerm Proteos Screen SPF50+ bảo vệ lớp da non mới tái tạo khỏi tia UV.', 1, 4),

-- Phac do 10: Can bang da hon hop & mo tham cho nguoi moi (5 buoc)
(10, 43, 'CA_NGAY', N'Bước 1: Gel rửa mặt dịu nhẹ cân bằng vùng T',N'Rửa mặt sáng và tối bằng Avène Cleanance Cleansing Gel giảm bóng vùng T không khô má.', 1, 1),
(10, 36, 'CA_NGAY', N'Bước 2: Cấp nước nền bằng khoáng núi lửa',   N'Thoa Vichy Minéral 89 ngay sau khi rửa mặt giúp da căng mọng đủ nước.', 1, 2),
(10, 20, 'SANG',    N'Bước 3: Mờ thâm đỏ với 10% Azelaic buổi sáng', N'Thoa lớp mỏng Paula''s Choice 10% Azelaic Acid Booster ban ngày giúp làm dịu vết thâm đỏ.', 1, 3),
(10, 15, 'TOI',     N'Bước 4: Tái tạo dịu nhẹ Retinol bọc buổi tối', N'Dùng CeraVe Resurfacing Retinol Serum 3 tối/tuần để cải thiện kết cấu da và vết thâm.', 1, 4),
(10, 3,  'SANG',    N'Bước 5: Chống nắng kiềm dầu phổ rộng',       N'Hoàn tất buổi sáng với La Roche-Posay UVmune 400 Oil Control SPF50+.', 1, 5);
GO

-- ============================================================
-- 3. BANG CAUHOISKINQUIZ (10 cau hoi trac nghiem lan da)
-- ============================================================
SET IDENTITY_INSERT CauHoiSkinQuiz ON;

INSERT INTO CauHoiSkinQuiz (MaCauHoi, NoiDungCauHoi, MoTaThem, LoaiCauHoi, TrangThaiHienThi, ViTriHienThi)
VALUES
(1,  N'Độ tuổi hiện tại của bạn là bao nhiêu?',
     N'Tùy thuộc vào từng độ tuổi, tốc độ tái tạo tế bào và nhu cầu chống lão hóa của da sẽ khác nhau.', 'CHON_MOT', 1, 1),
(2,  N'Sau khi rửa mặt sạch 2 tiếng mà không thoa gì, làn da bạn cảm thấy thế nào?',
     N'Câu hỏi quan trọng nhất để xác định chính xác loại da cơ bản của bạn.', 'CHON_MOT', 1, 2),
(3,  N'Vấn đề về da nào khiến bạn quan tâm và muốn cải thiện nhất hiện nay?',
     N'Bạn có thể chọn một hoặc nhiều vấn đề đang gặp phải.', 'CHON_NHIEU', 1, 3),
(4,  N'Mức độ nhạy cảm của làn da bạn khi thay đổi thời tiết hoặc thử sản phẩm mới?',
     N'Giúp hệ thống chọn nồng độ hoạt chất an toàn, tránh nguy cơ kích ứng.', 'CHON_MOT', 1, 4),
(5,  N'Tình trạng lỗ chân lông và mụn đầu đen trên khuôn mặt bạn ra sao?',
     N'Hãy quan sát kỹ vùng mũi, hai bên cánh mũi và cằm.', 'CHON_MOT', 1, 5),
(6,  N'Tình trạng sắc tố, đốm nâu hoặc vết thâm sau mụn của bạn như thế nào?',
     N'Giúp xác định nhu cầu sử dụng Vitamin C, Thiamidol, Tranexamic Acid hay Azelaic Acid.', 'CHON_MOT', 1, 6),
(7,  N'Bạn đã từng sử dụng các hoạt chất treatment (BHA, AHA, Retinol, Vitamin C) trước đây chưa?',
     N'Người mới bắt đầu sẽ cần phác đồ nồng độ dịu nhẹ hơn so với da đã quen treatment.', 'CHON_MOT', 1, 7),
(8,  N'Môi trường làm việc và tần suất tiếp xúc ánh nắng hàng ngày của bạn?',
     N'Yếu tố môi trường quyết định kết cấu kem chống nắng và mức độ cấp ẩm cần thiết.', 'CHON_MOT', 1, 8),
(9,  N'Mục tiêu ưu tiên hàng đầu của bạn trong 3 tháng chăm sóc da tới là gì?',
     N'Chúng tôi sẽ thiết kế trọng tâm phác đồ xoay quanh mục tiêu này.', 'CHON_MOT', 1, 9),
(10, N'Bạn mong muốn chu trình chăm sóc da hàng ngày có độ phức tạp như thế nào?',
     N'Phác đồ tốt nhất là phác đồ phù hợp với thời gian và thói quen duy trì đều đặn của bạn.', 'CHON_MOT', 1, 10);

SET IDENTITY_INSERT CauHoiSkinQuiz OFF;
GO

-- ============================================================
-- 4. BANG DAPANSKINQUIZ (41 dap an lien ket VanDeDa & Tag)
-- ============================================================
INSERT INTO DapAnSkinQuiz (MaCauHoi, NoiDungDapAn, MaVanDeDaLienKet, GiaTriTag, TrangThaiHienThi, ViTriHienThi)
VALUES
-- Cau 1: Do tuoi
(1, N'Tuổi dậy thì (Dưới 18 tuổi)',    5,    'TUOI_DAY_THI',   1, 1),
(1, N'18 - 24 tuổi',                   6,    'TUOI_18_24',     1, 2),
(1, N'25 - 34 tuổi',                   7,    'TUOI_25_34',     1, 3),
(1, N'35 - 44 tuổi',                   8,    'TUOI_35_44',     1, 4),
(1, N'Trên 45 tuổi',                   8,    'TUOI_TREN_45',   1, 5),

-- Cau 2: Loai da
(2, N'Bóng dầu toàn mặt, đặc biệt rất nhiều dầu ở trán và mũi',            1, 'DA_DAU',      1, 1),
(2, N'Khô căng, sần sùi, dễ bong tróc vảy mịn ở hai bên má',               2, 'DA_KHO',      1, 2),
(2, N'Đổ dầu vùng chữ T (trán, mũi, cằm) nhưng hai bên má bình thường/khô',3, 'DA_HON_HOP',  1, 3),
(2, N'Dễ ửng đỏ, hơi châm chích hoặc nóng rát khi rửa mặt',                4, 'DA_NHAY_CAM', 1, 4),

-- Cau 3: Van de da chinh (chon nhieu)
(3, N'Mụn trứng cá, mụn sưng viêm, mụn mủ',                                5,  'MUN_VIEM',     1, 1),
(3, N'Mụn ẩn dưới da, mụn đầu đen, bít tắc lỗ chân lông',                  6,  'MUN_AN',       1, 2),
(3, N'Đốm đen, thâm sau mụn, nám mảng, da không đều màu',                  7,  'THAM_NAM',     1, 3),
(3, N'Nếp nhăn mảnh, vết chân chim, da chảy xệ kém săn chắc',              8,  'LAO_HOA',      1, 4),
(3, N'Da yếu, bong tróc, đỏ rát sau peel da hoặc dùng treatment mạnh',     10, 'PHUC_HOI',     1, 5),
(3, N'Da xỉn màu, mệt mỏi, thiếu sức sống và thiếu nước',                  12, 'DA_XIN_MAU',   1, 6),

-- Cau 4: Muc do nhay cam
(4, N'Rất nhạy cảm, dễ đỏ bừng và kích ứng với sản phẩm có hương liệu',    4,    'NHAY_CAM_CAO',  1, 1),
(4, N'Đang bị tổn thương, châm chích sau khi dùng BHA/Retinol/Peel',       10,   'SAU_TREATMENT', 1, 2),
(4, N'Thỉnh thoảng hơi khô căng khi thời tiết hanh khô hoặc ngồi điều hòa',9,    'NHAY_CAM_VUA',  1, 3),
(4, N'Da khỏe, rất ít khi bị kích ứng với mỹ phẩm',                        NULL, 'DA_KHOE',       1, 4),

-- Cau 5: Lo chan long
(5, N'Lỗ chân lông rất to toàn vùng chữ T, nhiều mụn đầu đen và sợi bã nhờn', 6, 'LCL_TO',        1, 1),
(5, N'Chỉ hơi to nhẹ ở vùng cánh mũi',                                        3, 'LCL_TRUNG_BINH',1, 2),
(5, N'Lỗ chân lông nhỏ mịn, gần như không thấy rõ',                           2, 'LCL_NHO',       1, 3),

-- Cau 6: Sac to & tham nam
(6, N'Có nhiều vết thâm đỏ hoặc thâm nâu để lại sau mụn',                     7,    'THAM_SAU_MUN',  1, 1),
(6, N'Xuất hiện đốm nâu, nám mảng hoặc tàn nhang hai bên gò má',              7,    'NAM_TAN_NHANG', 1, 2),
(6, N'Tổng thể da xỉn màu, kém rạng rỡ nhưng ít đốm nâu rõ rệt',              12,   'DA_TOI_MAU',    1, 3),
(6, N'Da đều màu, không có vấn đề về sắc tố',                                 NULL, 'KHONG_SAC_TO',  1, 4),

-- Cau 7: Kinh nghiem treatment
(7, N'Chưa từng dùng bao giờ (Người mới hoàn toàn)',                          NULL, 'TREATMENT_MOI',      1, 1),
(7, N'Đã từng dùng nồng độ thấp hoặc dùng ngắt quãng',                        NULL, 'TREATMENT_CO_BAN',   1, 2),
(7, N'Đã quen dùng BHA/AHA/Retinol đều đặn, muốn nâng cấp hiệu quả',          NULL, 'TREATMENT_NANG_CAO', 1, 3),

-- Cau 8: Moi truong & anh nang
(8, N'Thường xuyên di chuyển ngoài trời, tiếp xúc ánh nắng gắt',              11, 'NANG_NHIEU',      1, 1),
(8, N'Làm việc văn phòng ngồi điều hòa và máy tính trên 8 tiếng/ngày',        9,  'VAN_PHONG_DIEU_HOA', 1, 2),
(8, N'Ít ra nắng nhưng sống ở đô thị nhiều khói bụi ô nhiễm',                 11, 'O_NHIEM_DO_THI',  1, 3),
(8, N'Ở trong nhà là chủ yếu, môi trường thoáng mát',                         NULL, 'TRONG_NHA',     1, 4),

-- Cau 9: Muc tieu 3 thang toi
(9, N'Giảm mụn, kiềm dầu và làm sạch thoáng lỗ chân lông',                    5,  'MUC_TIEU_TRI_MUN',     1, 1),
(9, N'Làm mờ thâm nám và dưỡng da sáng khỏe đều màu',                         7,  'MUC_TIEU_SANG_DA',     1, 2),
(9, N'Chống lão hóa, làm đầy nếp nhăn và tăng độ đàn hồi',                    8,  'MUC_TIEU_CHONG_LAO_HOA', 1, 3),
(9, N'Phục hồi hàng rào da khỏe mạnh, cấp ẩm êm dịu hết đỏ rát',              10, 'MUC_TIEU_PHUC_HOI',    1, 4),

-- Cau 10: Do phuc tap phac do
(10, N'Cơ bản, tối giản 3-4 bước nhanh gọn mỗi ngày (Ngân sách tiết kiệm)',   NULL, 'CAP_DO_CO_BAN',   1, 1),
(10, N'Tiêu chuẩn 4-5 bước khoa học Sáng/Tối (Cân bằng hiệu quả & chi phí)',  NULL, 'CAP_DO_TIEU_CHUAN', 1, 2),
(10, N'Chuyên sâu chuẩn phòng khám da liễu (Ưu tiên hiệu quả tối đa)',        NULL, 'CAP_DO_NANG_CAO', 1, 3);
GO

-- ============================================================
-- 5. BANG KETQUASKINQUIZ (10 ket qua mau gom khach & vang lai)
-- ============================================================
INSERT INTO KetQuaSkinQuiz (MaNguoiDung, SoDienThoai, ChiTietTraLoiJson, MaPhacDoGoiY, LoiKhuyenAI)
VALUES
(3, '0913456789',
 N'{"doTuoi":"18 - 24 tuổi","loaiDa":"Da dầu","vanDeDa":["Mụn ẩn","Lỗ chân lông to"],"kinhNghiem":"Chưa từng dùng"}',
 1,
 N'Làn da dầu có mụn ẩn mới bắt đầu treatment nên ưu tiên làm sạch kép bằng Bioderma Sébium H2O kết hợp Gel La Roche-Posay Effaclar. Dùng Paula''s Choice 2% BHA 2 tối/tuần trong 2 tuần đầu để da làm quen, tuyệt đối không cạy nặn mụn đẩy và luôn chống nắng SPF50+ ban ngày.'),

(4, '0914567890',
 N'{"doTuoi":"18 - 24 tuổi","loaiDa":"Da dầu","vanDeDa":["Mụn trứng cá, mụn viêm"],"kinhNghiem":"Đã dùng cơ bản"}',
 2,
 N'Với tình trạng mụn viêm hoạt động, bạn nên tách rõ thời điểm hoạt chất: dùng Effaclar Duo+M ban ngày để kháng viêm ngừa thâm, và chấm Obagi BPO 5% riêng vào buổi tối lên đúng nốt mụn sưng. Tránh kết hợp thêm Retinol hoặc Vitamin C cùng buổi với BPO để không gây kích ứng.'),

(5, '0915678901',
 N'{"doTuoi":"25 - 34 tuổi","loaiDa":"Da khô","vanDeDa":["Da khô bong tróc","Thiếu ẩm"],"kinhNghiem":"Đã dùng cơ bản"}',
 7,
 N'Da khô thiếu cả dầu lẫn nước nên tránh sữa rửa mặt tạo bọt mạnh. Chuyển sang CeraVe Hydrating Cleanser không bọt, bổ sung IMAGE VITAL C Serum giàu HA & Ceramide rồi khóa chặt độ ẩm bằng CeraVe Moisturising Cream để phục hồi màng ẩm mềm mượt suốt 24 giờ.'),

(6, '0916789012',
 N'{"doTuoi":"25 - 34 tuổi","loaiDa":"Da nhạy cảm","vanDeDa":["Phục hồi sau peel/treatment"],"kinhNghiem":"Đã dùng nâng cao"}',
 3,
 N'Bạn cần tạm ngưng toàn bộ acid (AHA/BHA) và Retinol ít nhất 7-10 ngày. Tập trung cấp ẩm phục hồi bằng bộ đôi Hyalu B5 Serum và Cicaplast Baume B5+ kèm xịt khoáng Avène làm dịu tức thì cho đến khi da hết cảm giác châm chích.'),

(7, '0917890123',
 N'{"doTuoi":"35 - 44 tuổi","loaiDa":"Da hỗn hợp","vanDeDa":["Đốm đen, thâm nám"],"kinhNghiem":"Đã dùng nâng cao"}',
 4,
 N'Phác đồ kết hợp Eucerin Thiamidol buổi sáng và IMAGE ILUMA (Tranexamic Acid + Niacinamide) buổi tối tác động kép lên quá trình hình thành sắc tố. Lưu ý dùng tổng sản phẩm chứa Thiamidol không quá 4 lần/ngày và thoa lại kem chống nắng MartiDerm sau mỗi 3 tiếng.'),

(8, '0918901234',
 N'{"doTuoi":"18 - 24 tuổi","loaiDa":"Da dầu","vanDeDa":["Bít tắc lỗ chân lông","Da dầu"],"kinhNghiem":"Đã dùng cơ bản"}',
 8,
 N'Để thu nhỏ lỗ chân lông bền vững, hãy kết hợp MartiDerm Balancing Toner (1% BHA) làm sạch cổ nang lông cùng Paula''s Choice 10% Niacinamide Booster điều tiết bã nhờn. Duy trì đắp mặt nạ đất sét MartiDerm Pure Mask 1 lần/tuần vào cuối tuần.'),

(9, '0919012345',
 N'{"doTuoi":"35 - 44 tuổi","loaiDa":"Da khô","vanDeDa":["Nếp nhăn, lão hóa"],"kinhNghiem":"Đã dùng nâng cao"}',
 5,
 N'Chu trình Sáng Obagi Vitamin C 15% – Tối Obagi Retinol 0.5% là tiêu chuẩn vàng giúp tăng sinh Collagen mạnh mẽ. Hãy bảo quản lọ Vitamin C trong ngăn mát tủ lạnh, và luôn thoa kem dưỡng Obagi Hydrate đệm trước hoặc sau Retinol để da không bong tróc.'),

(10, '0921234567',
 N'{"doTuoi":"25 - 34 tuổi","loaiDa":"Da nhạy cảm","vanDeDa":["Da nhạy cảm","Da mất cân bằng"],"kinhNghiem":"Chưa từng dùng"}',
 6,
 N'Làn da siêu nhạy cảm nên bắt đầu từ chu trình 4 bước cực tối giản không hương liệu: Bioderma Sensibio H2O, xịt khoáng Avène, Vichy Minéral 89 tăng sức đề kháng và Avène Cicalfate+ khóa ẩm ban đêm.'),

(NULL, '0939112233',
 N'{"doTuoi":"25 - 34 tuổi","loaiDa":"Da hỗn hợp","vanDeDa":["Da xỉn màu"],"kinhNghiem":"Đã dùng cơ bản"}',
 9,
 N'Khách vãng lai có làn da xỉn màu, bề mặt kém mịn nên áp dụng phác đồ tái tạo bề mặt: dùng 1/2 ống MartiDerm Photo-Age HA+ mỗi sáng trước kem chống nắng và thoa Paula''s Choice 8% AHA Gel vào 2-3 tối/tuần để loại bỏ tế bào sừng già cỗi.'),

(NULL, NULL,
 N'{"doTuoi":"18 - 24 tuổi","loaiDa":"Da hỗn hợp","vanDeDa":["Thâm đỏ sau mụn","Da hỗn hợp"],"kinhNghiem":"Chưa từng dùng"}',
 10,
 N'Khách bỏ qua bước nhập số điện thoại. Với da hỗn hợp có vết thâm đỏ sau mụn và mới tập dùng Retinol, phác đồ kết hợp Paula''s Choice 10% Azelaic Acid buổi sáng và CeraVe Resurfacing Retinol bọc dịu nhẹ 3 tối/tuần sẽ giúp sáng vết thâm rất êm ái.');
GO

INSERT INTO BaiViet (
    TieuDe, DuongDanSlug, ChuyenMuc, AnhBiaUrl, TomTat, NoiDung,
    LuotXem, MaTacGia, DaNapRAG, TrangThaiHienThi, ViTriHienThi
)
VALUES
-- BAI VIET 1
(N'Cách Phân Biệt 5 Loại Da Cơ Bản Tại Nhà Chuẩn Khoa Học Chỉ Trong 2 Giờ',
 'cach-phan-biet-5-loai-da-co-ban-tai-nha',
 N'Chăm sóc da cơ bản',
 N'https://images.pexels.com/photos/6914554/pexels-photo-6914554.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'Xác định sai loại da là nguyên nhân hàng đầu khiến skincare mãi không đẹp. Cùng dược sĩ Derma Shop thực hiện bài kiểm tra 2 giờ không mỹ phẩm cực chính xác ngay tại nhà.',
 N'## 1. Vì sao cần xác định đúng loại da trước khi mua mỹ phẩm?
Nhiều người bỏ ra hàng triệu đồng mua tinh chất đắt tiền nhưng da vẫn đổ dầu, bít tắc hoặc bong tróc. Nguyên nhân phổ biến nhất là chọn sai kết cấu sản phẩm so với loại da thật của mình. Loại da được quyết định bởi yếu tố di truyền và mức độ hoạt động của tuyến bã nhờn, khác với tình trạng da (mụn, nám, thiếu nước) vốn có thể thay đổi theo thời tiết.
## 2. Phương pháp kiểm tra 2 giờ không mỹ phẩm (Bare-Faced Method)
- **Bước 1:** Rửa mặt sạch bằng sữa rửa mặt dịu nhẹ có độ pH trung tính (như CeraVe hoặc La Roche-Posay Effaclar) rồi thấm khô bằng khăn mềm.
- **Bước 2:** Không thoa bất kỳ sản phẩm dưỡng ẩm, toner hay serum nào. Chờ đúng **2 giờ** trong môi trường phòng bình thường (tránh ngồi ngay luồng gió máy lạnh).
- **Bước 3:** Quan sát trước gương có ánh sáng tự nhiên và dùng giấy thấm dầu áp nhẹ lên 4 vùng: trán, mũi, cằm và hai bên má.
## 3. Cách đọc kết quả 5 loại da cơ bản
- **Da dầu (Oily Skin):** Cả 4 vùng giấy thấm dầu đều đẫm dầu, bề mặt bóng nhờn, lỗ chân lông vùng má và mũi to rõ. Nên ưu tiên kết cấu dạng gel, fluid thấm nhanh và hoạt chất Salicylic Acid, Niacinamide, Zinc PCA.
- **Da khô (Dry Skin):** Không có vết dầu trên giấy thấm, da căng rát, kém đàn hồi, dễ thấy vảy bong mịn ở cánh mũi và khóe miệng. Cần sữa rửa mặt không bọt (CeraVe Hydrating Cleanser) và kem giàu Ceramide, Hyaluronic Acid.
- **Da hỗn hợp (Combination Skin):** Dầu tập trung rõ rệt ở vùng chữ T (trán, mũi, cằm) trong khi hai bên má khô hoặc bình thường. Đây là loại da phổ biến nhất ở người Việt Nam, cần cân bằng ẩm bằng Vichy Minéral 89 và kiềm dầu cục bộ vùng T.
- **Da nhạy cảm (Sensitive Skin):** Dễ ửng đỏ, nóng rát hoặc châm chích ngay cả khi mới rửa mặt xong. Bắt buộc chọn sản phẩm không hương liệu, không cồn khô như Bioderma Sensibio H2O, xịt khoáng Avène và Cicaplast Baume B5+.
- **Da thường (Normal Skin):** Bề mặt mềm mịn, lỗ chân lông nhỏ, lượng dầu rất ít ở mũi, cảm giác dễ chịu thoải mái.
## 4. Lời khuyên từ dược sĩ Derma Shop
Nếu bạn vẫn phân vân giữa da dầu thiếu nước và da hỗn hợp, hãy thử công cụ **Skin Quiz** trên website Derma Shop hoặc nhắn trực tiếp cho Trợ lý AI để được phân tích kỹ hơn theo từng triệu chứng cụ thể.',
 1280, 2, 0, 1, 1),
-- BAI VIET 2
(N'BHA (Salicylic Acid) Là Gì? Hướng Dẫn Dùng BHA 2% Trị Mụn Ẩn An Toàn Không Kích Ứng',
 'huong-dan-dung-bha-2-phan-tram-tri-mun-an-an-toan',
 N'Kiến thức thành phần',
 N'https://images.pexels.com/photos/8015790/pexels-photo-8015790.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'BHA 2% là hoạt chất vàng cho da dầu mụn ẩn và lỗ chân lông to. Bài viết hướng dẫn chi tiết cách chọn sản phẩm, tần suất sử dụng và phân biệt đẩy mụn (purging) với kích ứng (breakout).',
 N'## 1. Cơ chế hoạt động đặc biệt của BHA (Salicylic Acid)
Khác với AHA chỉ tan trong nước và hoạt động trên bề mặt, **BHA (Beta Hydroxy Acid - Salicylic Acid)** có đặc tính **tan trong dầu**. Nhờ đó, phân tử BHA dễ dàng đi xuyên qua lớp bã nhờn, thấm sâu vào bên trong lỗ chân lông để phá vỡ liên kết giữa các tế bào chết và dầu thừa tích tụ — nguyên nhân gốc rễ sinh ra mụn đầu đen, sợi bã nhờn và mụn ẩn.
## 2. Cách chọn sản phẩm BHA 2% phù hợp với nền da
- **Da dầu mụn nhạy cảm, mới bắt đầu:** Chọn **Paula''s Choice Skin Perfecting 2% BHA Liquid Exfoliant** (nền không cồn khô, có chiết xuất trà xanh làm dịu, pH chuẩn 3.2 - 3.8).
- **Da dầu khỏe, nhiều mụn ẩn cứng đầu:** Chọn **Obagi Clenziderm M.D. Pore Therapy 2% Salicylic Acid** giúp thấm cực nhanh, khô thoáng và gom cồi mụn nhanh hơn (lưu ý dưỡng ẩm phục hồi kỹ vì nền sản phẩm có cồn dung môi và menthol).
- **Da quá mỏng yếu muốn làm quen siêu nhẹ:** Dùng sữa rửa mặt chứa 0.5% BHA như **CeraVe SA Smoothing Cleanser** hoặc toner 1% BHA **MartiDerm Essentials Balancing Toner**.
## 3. Lộ trình tần suất dùng BHA 2% cho người mới
- **Tuần 1 - 2:** Dùng **2 lần/tuần** vào buổi tối sau bước rửa mặt và toner. Đợi 5-10 phút rồi thoa serum HA/B5 và kem dưỡng phục hồi.
- **Tuần 3 - 4:** Tăng lên cách ngày (**3 lần/tuần**) nếu da không có dấu hiệu đỏ rát hay bong tróc nhiều.
- **Từ tháng thứ 2:** Duy trì đều đặn cách ngày hoặc tối đa 1 lần/ngày tùy sức khỏe hàng rào da.
## 4. Phân biệt đẩy mụn (Purging) và kích ứng (Breakout)
- **Đẩy mụn bình thường (Purging):** Mụn trồi lên nhanh ở đúng những vùng vốn đã có mụn ẩn li ti, nhân mụn nhanh chín và khô cồi sau 4-6 tuần, da dần phẳng mịn hơn.
- **Kích ứng/bùng mụn (Breakout):** Nổi mụn viêm sưng to ở cả những vùng trước đây hoàn toàn láng mịn kèm ngứa rát, đỏ căng kéo dài quá 6 tuần. Khi gặp dấu hiệu này, cần ngưng BHA ngay và chuyển sang phục hồi với La Roche-Posay Cicaplast Baume B5+.
## 5. Lưu ý bắt buộc khi dùng BHA
- Không dùng BHA 2% cùng một buổi tối với Retinol liều cao hoặc AHA nồng độ cao.
- Luôn thoa kem chống nắng phổ rộng SPF50+ vào ban ngày để bảo vệ lớp tế bào non mới tái tạo.',
 2150, 2, 0, 1, 2),
-- BAI VIET 3
(N'Hướng Dẫn Nhập Môn Retinol Cho Người Mới: Chọn Nồng Độ 0.1%, 0.5% Hay 1%?',
 'huong-dan-nhap-mon-retinol-cho-nguoi-moi',
 N'Chống lão hóa',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'Retinol giúp mờ nếp nhăn, tăng sinh Collagen và giảm mụn vượt trội, nhưng dùng sai nồng độ rất dễ bong tróc đỏ rát. Xem ngay lộ trình nhập môn Retinol an toàn từ chuyên gia.',
 N'## 1. Retinol mang lại lợi ích gì cho làn da?
Retinol là một dẫn xuất của Vitamin A thuộc nhóm Retinoids. Khi thấm vào da, Retinol chuyển hóa thành Retinoic Acid giúp thúc đẩy chu kỳ thay mới tế bào biểu bì, kích thích nguyên bào sợi tăng sinh Collagen & Elastin, từ đó làm mờ nếp nhăn mảnh, thu nhỏ lỗ chân lông, làm mờ vết thâm và hỗ trợ kiểm soát mụn trứng cá.
## 2. Cách chọn nồng độ Retinol theo kinh nghiệm của làn da
- **Người mới bắt đầu hoặc da nhạy cảm (0.1% - 0.3% bọc phân tử):** Khuyên dùng **CeraVe Resurfacing Retinol Serum**. Công nghệ bọc giải phóng chậm kết hợp 3 Ceramide và Niacinamide giúp da làm quen êm ái, hạn chế tối đa bong tróc.
- **Mức trung bình - Tiêu chuẩn vàng chống lão hóa (0.5%):** Khuyên dùng **Obagi Clinical Retinol 0.5 Retexturizing Cream**. Phù hợp với người từ 25 tuổi trở lên đã quen Retinol nhẹ và muốn cải thiện rõ rệt kết cấu da, nếp nhăn sớm.
- **Mức chuyên sâu cho da khỏe đã quen treatment (1%):** Khuyên dùng **Paula''s Choice Clinical 1% Retinol Treatment** kết hợp Peptides, chỉ áp dụng khi da đã sử dụng ổn định mức 0.5% trong ít nhất 3-6 tháng.
## 3. Kỹ thuật "Kẹp bánh mì" (Sandwich Method) hạn chế bong tróc
1. Rửa mặt sạch bằng sữa rửa mặt dịu nhẹ, thấm khô và **chờ 10-15 phút** cho da khô hoàn toàn (da ẩm khiến Retinol thấm quá nhanh dễ gây rát).
2. Thoa một lớp mỏng kem dưỡng ẩm phục hồi trước (ví dụ CeraVe Moisturising Cream hoặc Obagi Hydrate).
3. Lấy lượng Retinol đúng bằng **1 hạt đậu xanh**, chấm đều 5 điểm và tán mỏng khắp mặt, **tránh sát mí mắt, khóe mũi và khóe miệng**.
4. Khóa lại thêm một lớp kem dưỡng ẩm B5 hoặc Ceramide phía trên.
## 4. Ba quy tắc vàng KHÔNG ĐƯỢC QUÊN với Retinol
- **Chỉ dùng vào BUỔI TỐI** vì Retinol rất nhạy cảm với ánh sáng mặt trời.
- **CHỐNG CHỈ ĐỊNH tuyệt đối cho phụ nữ đang mang thai và cho con bú.**
- Khởi đầu với tần suất 2 tối/tuần trong tháng đầu, không dùng chung tối với BHA 2%, AHA hoặc Benzoyl Peroxide.',
 1940, 2, 0, 1, 3),
-- BAI VIET 4
(N'Cẩm Nang Kết Hợp & Tránh Tương Kỵ Hoạt Chất Skincare Chuẩn Da Liễu',
 'cam-nang-ket-hop-va-tranh-tuong-ky-hoat-chat-skincare',
 N'Kiến thức thành phần',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'BHA dùng chung với Niacinamide có được không? Vì sao không nên bôi Retinol cùng lúc với Benzoyl Peroxide hay Vitamin C? Đây là bảng phối hợp hoạt chất chuẩn khoa học bạn cần thuộc lòng.',
 N'## 1. Những cặp hoạt chất "CỘNG HƯỞNG" cực kỳ tốt cho da
- **BHA + Niacinamide:** Cặp đôi hoàn hảo cho da dầu mụn lỗ chân lông to. BHA dọn sạch bã nhờn sâu trong nang lông, Niacinamide ngay sau đó giúp làm dịu da, kiểm soát dầu và hỗ trợ se khít lỗ chân lông. (Ví dụ: Paula''s Choice 2% BHA + Paula''s Choice 10% Niacinamide Booster).
- **Vitamin C + Kem chống nắng (Buổi sáng):** Vitamin C trung hòa gốc tự do do tia UV tạo ra, nhân đôi khả năng bảo vệ da khỏi lão hóa và sạm nám khi thoa dưới lớp kem chống nắng SPF50+.
- **Retinol + Ceramide / Vitamin B5 / Hyaluronic Acid:** Bộ dưỡng phục hồi giúp giảm 80% cảm giác khô rát, củng cố hàng rào bảo vệ để da hấp thu Retinol bền bỉ mà không bị bỏng rát.
- **Tranexamic Acid + Niacinamide / Vitamin C:** Phối hợp đa đường truyền ức chế sắc tố Melanin cực an toàn trong điều trị thâm nám.
## 2. Những cặp hoạt chất "TƯƠNG KỴ" cần tránh bôi cùng một lúc
- **Retinol + AHA / BHA nồng độ cao:** Cả hai đều có tính tẩy tế bào chết và thúc đẩy sừng hóa mạnh. Thoa chồng lên nhau trong cùng một buổi tối rất dễ phá vỡ hàng rào da gây đỏ rát, bong tróc diện rộng. **Giải pháp:** Dùng cách ngày (Tối 2-4-6 dùng BHA/AHA, Tối 3-5-7 dùng Retinol).
- **Retinol + Benzoyl Peroxide (BPO):** BPO có tính oxy hóa mạnh có thể làm mất hoạt tính của Retinol thường, đồng thời nhân đôi nguy cơ kích ứng da khô nứt. **Giải pháp:** Chấm BPO vào buổi sáng hoặc tách hẳn ngày khác nhau.
- **Vitamin C (L-Ascorbic Acid pH thấp) + Retinol:** Hai chất hoạt động ở môi trường pH khác nhau, dùng chung dễ gây châm chích. **Giải pháp chuẩn nhất:** Vitamin C dùng **Buổi Sáng**, Retinol dùng **Buổi Tối**.
- **Peptides + Acid pH quá thấp (AHA/L-AA đậm đặc):** Môi trường quá axit có thể thủy phân làm giảm hiệu quả của chuỗi Peptides. Nên tách buổi sáng/tối hoặc chờ ít nhất 20 phút.
## 3. Nguyên tắc vàng khi phối hợp nhiều sản phẩm
Luôn thoa từ kết cấu **lỏng đến đặc** (Toner → Essence/Serum → Kem dưỡng → Kem chống nắng), và khi thêm một hoạt chất đặc trị mới, chỉ thêm **từng món một cách nhau 2 tuần** để biết chính xác da mình hợp hay kích ứng với món nào.',
 3420, 2, 0, 1, 4),
-- BAI VIET 5
(N'Phác Đồ Phục Hồi Hàng Rào Bảo Vệ Da Đỏ Rát, Bong Tróc Sau Peel & Treatment',
 'phac-do-phuc-hoi-hang-rao-bao-ve-da-sau-peel-treatment',
 N'Phục hồi da',
 N'https://images.pexels.com/photos/9748522/pexels-photo-9748522.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'Da bị căng rát, đỏ bừng, châm chích thậm chí thoa nước lọc cũng xót sau khi peel hoặc dùng Retinol quá tay? Áp dụng ngay quy trình phục hồi 7 ngày chuẩn y khoa này.',
 N'## 1. Dấu hiệu nhận biết hàng rào bảo vệ da đã bị tổn thương
Hàng rào biểu bì (Skin Barrier) giống như bức tường gạch giữ ẩm bên trong và chặn vi khuẩn bên ngoài. Khi bạn lạm dụng BHA, AHA, Retinol hoặc peel nồng độ cao, lớp lipid tự nhiên bị bào mòn dẫn đến:
- Da đỏ ửng kéo dài, cảm giác nóng rát hoặc châm chích khi thoa bất kỳ mỹ phẩm nào.
- Bề mặt bong vảy trắng từng mảng, sờ vào thấy thô ráp căng tức.
- Da đột ngột tiết dầu bù trừ nhiều hơn nhưng bên trong cực kỳ khô, dễ nổi mụn nước nhỏ li ti.
## 2. Việc cần làm NGAY LẬP TỨC trong 7-14 ngày
- **Tạm ngưng 100%** tất cả sản phẩm đặc trị (Retinol, BHA, AHA, Vitamin C nồng độ cao, tẩy tế bào chết vật lý, mặt nạ đất sét).
- Ngưng dùng máy rửa mặt và tuyệt đối không rửa mặt bằng nước nóng.
## 3. Quy trình 4 bước phục hồi cấp tốc chuẩn dược mỹ phẩm
- **Làm sạch tối giản:** Buổi sáng chỉ rửa bằng nước mát hoặc sữa rửa mặt không bọt **CeraVe Hydrating Facial Cleanser**. Buổi tối tẩy trang siêu êm bằng **Bioderma Sensibio H2O nắp hồng**.
- **Làm dịu tức thì:** Xịt khoáng **Avène Thermal Spring Water** giúp hạ nhiệt vùng da đang đỏ rát và tạo độ ẩm nền.
- **Cấp nước & tái tạo biểu bì:** Thoa **La Roche-Posay Hyalu B5 Serum** hoặc **Vichy Minéral 89** chứa Hyaluronic Acid và 5% Vitamin B5.
- **Khóa ẩm & vá hàng rào lipid:** Thoa dày **La Roche-Posay Cicaplast Baume B5+** (chứa 5% Panthenol + Madecassoside) hoặc **Avène Cicalfate+** để làm lành vi tổn thương nhanh chóng.
## 4. Khi nào có thể quay lại dùng treatment?
Chỉ quay lại treatment khi da đã hoàn toàn hết đỏ, hết rát khi rửa mặt ít nhất **5 ngày liên tiếp**, và nhớ bắt đầu lại với tần suất thấp hơn trước (1-2 lần/tuần).',
 1670, 2, 0, 1, 5),
-- BAI VIET 6
(N'Hiểu Đúng Về Chỉ Số SPF, PA, PPD Và Cách Chọn Kem Chống Nắng Cho Da Dầu Mụn',
 'hieu-dung-spf-pa-ppd-chon-kem-chong-nang-da-dau-mun',
 N'Chống nắng',
 N'https://images.pexels.com/photos/8157145/pexels-photo-8157145.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'Mọi bước dưỡng trắng hay trị nám đều vô nghĩa nếu bạn chọn sai hoặc bôi thiếu kem chống nắng. Tìm hiểu ý nghĩa thật sự của SPF, PA, UVA dài và top kem chống nắng ráo mịn cho da dầu.',
 N'## 1. Giải mã nhanh các chỉ số trên tuýp kem chống nắng
- **SPF (Sun Protection Factor):** Đo khả năng chống tia **UVB** (gây cháy nắng, bỏng rát bề mặt). SPF 30 chặn khoảng 97% tia UVB, SPF 50 chặn khoảng 98% tia UVB.
- **PA (Protection Grade of UVA) & PPD:** Đo khả năng chống tia **UVA** (xuyên qua mây và cửa kính, phá hủy Collagen gây nếp nhăn và nám sạm). Nên chọn **PA++++** hoặc PPD từ 16 trở lên, đặc biệt các màng lọc mới như **Mexoryl 400** bảo vệ được cả dải tia UVA dài nhất (380-400nm).
- **HEV (Ánh sáng xanh) & IR (Hồng ngoại):** Các dòng dược mỹ phẩm cao cấp như **MartiDerm Proteos Screen SPF50+** bổ sung khả năng chống ánh sáng xanh từ màn hình máy tính, điện thoại.
## 2. Tiêu chí chọn kem chống nắng cho da dầu mụn không bị bí da
- Tìm chữ **Oil Control / Dry Touch / Matte / Non-comedogenic** (không gây nhân mụn).
- Ưu tiên kết cấu Gel-Cream hoặc Fluid thấm nhanh như **La Roche-Posay Anthelios UVmune 400 Oil Control**, **Eucerin Sun Dry Touch Oil Control SPF50+** hoặc **IMAGE PREVENTION+ Daily Matte SPF30**.
## 3. Liều lượng và cách thoa lại đúng chuẩn da liễu
- Liều lượng chuẩn là **2mg/cm2 da**, tương đương khoảng **2 đốt ngón tay đầy** (hoặc 1/4 thìa cà phê) cho toàn bộ khuôn mặt. Bôi quá mỏng sẽ làm giảm hiệu quả bảo vệ xuống chỉ còn tương đương SPF 10-15!
- Thoa trước khi ra nắng 15-20 phút và **thoa lại sau mỗi 2-3 giờ** nếu hoạt động ngoài trời hoặc ra nhiều mồ hôi. Cuối ngày bắt buộc tẩy trang kỹ để lỗ chân lông luôn thông thoáng.',
 2490, 1, 0, 1, 6),
-- BAI VIET 7
(N'Phân Biệt Thâm Đỏ (PIE) Và Thâm Nâu (PIH) Sau Mụn Để Chọn Đúng Hoạt Chất Đặc Trị',
 'phan-biet-tham-do-pie-va-tham-nau-pih-sau-mun',
 N'Trị thâm nám',
 N'https://images.pexels.com/photos/16008945/pexels-photo-16008945.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'Tại sao bôi Vitamin C hay Hydroquinone mãi mà nốt thâm đỏ sau mụn vẫn không mờ? Câu trả lời nằm ở việc bạn đang bị thâm đỏ PIE (tổn thương mao mạch) chứ không phải thâm nâu PIH!',
 N'## 1. Cách phân biệt Thâm Đỏ (PIE) và Thâm Nâu (PIH) trong 5 giây
Hãy lấy một miếng kính trong suốt (hoặc dùng ngón tay) ấn nhẹ lên vết thâm rồi thả ra:
- **Thâm Đỏ (PIE - Post-Inflammatory Erythema):** Có màu hồng, đỏ tươi hoặc tím đỏ. Khi ấn nhẹ vào, vết đỏ **tạm thời nhạt màu/trắng đi** rồi hồng trở lại. Nguyên nhân là do **giãn và tổn thương mao mạch máu** dưới da sau viêm mụn, KHÔNG phải do hắc sắc tố Melanin.
- **Thâm Nâu (PIH - Post-Inflammatory Hyperpigmentation):** Có màu nâu nhạt, nâu đậm hoặc xám đen. Khi ấn vào, màu sắc **không thay đổi**. Nguyên nhân là do tế bào Melanocyte tăng sinh dư thừa **Melanin** sau viêm hoặc do tiếp xúc tia UV.
## 2. Hoạt chất đặc trị chuẩn xác cho Thâm Đỏ (PIE)
Với PIE, mục tiêu là **kháng viêm, làm dịu mạch máu và phục hồi cấu trúc biểu bì**:
- **Azelaic Acid 10%:** Kháng viêm, giảm đỏ cực nhanh (gợi ý: **Paula''s Choice 10% Azelaic Acid Booster**).
- **Niacinamide & Vitamin B5 / Rau má:** Củng cố hàng rào da, giảm ban đỏ (gợi ý: **La Roche-Posay Cicaplast B5+** hoặc **Vichy Liftactiv B3**).
- **Tranexamic Acid:** Hỗ trợ giảm cả ban đỏ mao mạch lẫn nguy cơ chuyển hóa sang thâm nâu.
## 3. Hoạt chất đặc trị chuẩn xác cho Thâm Nâu (PIH)
Với PIH, mục tiêu là **ức chế tổng hợp Melanin và tăng tốc độ thay mới lớp sừng**:
- **Vitamin C nguyên chất (15% L-AA):** Chống oxy hóa, làm sáng mạnh (**Obagi Professional-C 15%** hoặc **MartiDerm Photo-Age HA+**).
- **Thiamidol / Tranexamic Acid:** Ức chế enzyme sinh sắc tố trực tiếp (**Eucerin Spotless Brightening Serum**, **IMAGE ILUMA Illuminator**).
- **AHA 8% / Retinol dịu nhẹ:** Đẩy nhanh quá trình đào thải tế bào chứa sắc tố đen lên bề mặt (**CeraVe Resurfacing Retinol Serum**).',
 2890, 2, 0, 1, 7),
-- BAI VIET 8
(N'Niacinamide (Vitamin B3): Hoạt Chất Toàn Năng Cho Lỗ Chân Lông To & Da Dầu Mụn',
 'niacinamide-vitamin-b3-hoat-chat-toan-nang-cho-da-dau-mun',
 N'Kiến thức thành phần',
 N'https://images.pexels.com/photos/35899861/pexels-photo-35899861.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'Niacinamide là một trong số ít hoạt chất lành tính có thể dùng được sáng tối, hợp với mọi loại da và kết hợp mượt mà cùng cả BHA lẫn Retinol. Khám phá cách chọn nồng độ 2%, 5% hay 10%.',
 N'## 1. Bốn công dụng đã được chứng minh lâm sàng của Niacinamide
- **Kiểm soát dầu thừa & se khít lỗ chân lông:** Giảm tốc độ bài tiết bã nhờn, giúp thành lỗ chân lông săn chắc hơn và hạn chế bít tắc.
- **Củng cố hàng rào bảo vệ da:** Kích thích da tự tổng hợp Ceramide và acid béo tự do, giảm mất nước qua biểu bì.
- **Làm sáng đều màu da:** Ngăn chặn quá trình vận chuyển túi sắc tố Melanosome lên tế bào sừng bề mặt, giúp mờ vết thâm nhẹ nhàng.
- **Kháng viêm, giảm đỏ:** Phù hợp tuyệt vời cho làn da mụn trứng cá và da đang làm quen treatment.
## 2. Nên chọn nồng độ Niacinamide bao nhiêu là hợp lý?
Không phải cứ nồng độ càng cao càng tốt! Các nghiên cứu da liễu chỉ ra hiệu quả rõ rệt nhất nằm ở khoảng **2% - 5%**:
- **2% - 5% (Dịu nhẹ, phù hợp da nhạy cảm & dùng hàng ngày):** Có trong **Vichy Liftactiv Specialist B3 (5%)**, **Vichy UV-Age Daily (2%)**, **CeraVe Foaming Cleanser**.
- **10% (Chuyên sâu cho da dầu lỗ chân lông to):** Tiêu biểu là **Paula''s Choice 10% Niacinamide Booster** giúp thấy rõ hiệu quả giảm bóng dầu và mịn bề mặt da sau 4 tuần.
## 3. Lưu ý nhỏ khi sử dụng Niacinamide
- Nếu da bạn bị châm chích nhẹ hoặc nổi mẩn li ti khi mới dùng nồng độ 10%, hãy trộn 1-2 giọt booster chung với kem dưỡng ẩm (như CeraVe Moisturising Cream) để giảm nồng độ tiếp xúc trong 2 tuần đầu.
- Niacinamide hoàn toàn có thể dùng kết hợp với BHA 2%, Hyaluronic Acid, Vitamin B5 và Retinol mà không lo tương kỵ.',
 1530, 1, 0, 1, 8),
-- BAI VIET 9
(N'Quy Trình Làm Sạch Kép (Double Cleansing) Chuẩn Y Khoa Cho Da Đẹp Từ Gốc',
 'quy-trinh-lam-sach-kep-double-cleansing-chuan-y-khoa',
 N'Chăm sóc da cơ bản',
 N'https://images.pexels.com/photos/7019497/pexels-photo-7019497.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'Chỉ dùng sữa rửa mặt liệu có rửa trôi hết kem chống nắng kháng nước và bụi mịn PM2.5? Tìm hiểu quy trình Double Cleansing 2 bước giúp ngăn ngừa 70% nguy cơ sinh mụn ẩn.',
 N'## 1. Double Cleansing (Làm sạch kép) là gì?
Làm sạch kép là quy trình làm sạch da mặt gồm **2 bước liên tiếp vào buổi tối**:
- **Bước 1 (Tẩy trang):** Sử dụng nước tẩy trang Micellar hoặc dầu/sáp tẩy trang để hòa tan lớp màng lọc kem chống nắng, bã nhờn oxy hóa, bụi mịn và lớp trang điểm.
- **Bước 2 (Sữa rửa mặt):** Sử dụng gel hoặc sữa rửa mặt dịu nhẹ có độ pH sinh lý (5.0 - 5.5) để rửa trôi hoàn toàn cặn bẩn còn sót lại, để lại bề mặt da thông thoáng sẵn sàng hấp thụ serum.
## 2. Tại sao chỉ dùng kem chống nắng vẫn PHẢI tẩy trang?
Các dòng kem chống nắng phổ rộng hiện đại (như La Roche-Posay UVmune 400, MartiDerm Proteos Screen) có màng lọc bám chặt trên da để kháng nước và mồ hôi. Sữa rửa mặt dịu nhẹ thông thường không thể hòa tan hết màng lọc này, dẫn đến tích tụ lâu ngày gây bít tắc cổ nang lông và hình thành mụn ẩn.
## 3. Gợi ý cặp đôi làm sạch kép chuẩn theo từng loại da
- **Da dầu, da hỗn hợp thiên dầu, da mụn:** Nước tẩy trang **Bioderma Sébium H2O (Nắp Xanh)** + Gel rửa mặt **La Roche-Posay Effaclar** hoặc **Eucerin ProAcne Cleansing Gel**.
- **Da khô, da nhạy cảm, da sau treatment:** Nước tẩy trang **Bioderma Sensibio H2O (Nắp Hồng)** + Sữa rửa mặt không bọt **CeraVe Hydrating Facial Cleanser**.
## 4. Lưu ý để không làm sạch quá mức (Over-cleansing)
- Chỉ cần áp dụng Double Cleansing vào **buổi tối**. Buổi sáng chỉ cần rửa mặt bằng sữa rửa mặt dịu nhẹ (hoặc nước sạch với da quá khô).
- Khi lau bông tẩy trang, thao tác thật nhẹ nhàng theo chiều nâng cơ, không miết mạnh gây ma sát tổn thương hàng rào da.',
 1820, 1, 0, 1, 9),
-- BAI VIET 10
(N'So Sánh Thiamidol, Tranexamic Acid Và Vitamin C Trong Điều Trị Thâm Nám & Đốm Nâu',
 'so-sanh-thiamidol-tranexamic-acid-va-vitamin-c-tri-nam',
 N'Trị thâm nám',
 N'https://images.pexels.com/photos/33794143/pexels-photo-33794143.jpeg?auto=compress&cs=tinysrgb&w=1000',
 N'Nám mảng, tàn nhang và đốm nâu sau tuổi 25 rất khó tự hết. Đặt lên bàn cân 3 hoạt chất làm sáng da an toàn hàng đầu hiện nay để chọn đúng tinh chất cho làn da của bạn.',
 N'## 1. Vitamin C (L-Ascorbic Acid & các dẫn xuất ổn định)
- **Cơ chế:** Chống oxy hóa mạnh, trung hòa gốc tự do từ tia UV và làm chậm quá trình oxy hóa tạo sắc tố Melanin, đồng thời kích thích tổng hợp Collagen.
- **Điểm mạnh:** Làm bừng sáng tổng thể làn da xỉn màu cực nhanh, nhân đôi hiệu quả khi dùng buổi sáng dưới kem chống nắng.
- **Sản phẩm tiêu biểu:** **Obagi Professional-C Serum 15%** (da khỏe, hiệu quả nhanh), **IMAGE VITAL C Hydrating Serum** (êm dịu cho da khô/nhạy cảm), **MartiDerm Photo-Age HA+** (đóng ống ampoule tươi mới tránh oxy hóa).
## 2. Thiamidol (Hoạt chất độc quyền từ Đức)
- **Cơ chế:** Được sàng lọc từ hơn 50.000 hợp chất để ức chế trực tiếp và mạnh mẽ nhất enzyme **Tyrosinase ở người** (khác với nhiều hoạt chất trước đây chỉ thử trên enzyme nấm).
- **Điểm mạnh:** Làm mờ các đốm nâu đậm màu và nám lâu năm rất rõ chỉ sau 2-4 tuần mà không gây hiện tượng mất sắc tố hay kích ứng mạnh như Hydroquinone.
- **Sản phẩm tiêu biểu:** **Eucerin Spotless Brightening Booster Serum**. Lưu ý dùng tối đa 4 lần/ngày cho tổng các sản phẩm chứa Thiamidol.
## 3. Tranexamic Acid (TXA)
- **Cơ chế:** Ngắt tín hiệu viêm Plasmin kích thích tế bào sinh sắc tố, cực kỳ hiệu quả với **nám mảng do nắng, nám nội tiết và thâm đỏ chuyển nâu**.
- **Điểm mạnh:** Cực kỳ êm dịu, ít gây châm chích, rất dễ phối hợp với Niacinamide và Vitamin C.
- **Sản phẩm tiêu biểu:** **IMAGE Skincare ILUMA Intense Facial Illuminator**, **Vichy Liftactiv B3 Dark Spots Serum**, **MartiDerm Pigment Zero DSP-Bright**.
## 4. Phác đồ phối hợp tối ưu nhất cho làn da nám sau tuổi 25
Thay vì chỉ dựa vào 1 cơ chế đơn lẻ, bác sĩ da liễu thường khuyên kết hợp: **Buổi sáng dùng Vitamin C hoặc Thiamidol + Kem chống nắng phổ rộng SPF50+**, **Buổi tối dùng Tranexamic Acid + Niacinamide** để đánh chặn sắc tố từ nhiều hướng mà vẫn an toàn tuyệt đối.',
 2310, 2, 0, 1, 10);
GO

INSERT INTO TaiLieuTriThucAI (TieuDe, LoaiTaiLieu, NoiDung, DaNapRAG, TrangThaiHienThi)
VALUES
-- TAI LIEU 1
(N'Ma Trận Tương Kỵ Hoạt Chất Skincare & Cách Tách Buổi An Toàn',
 'TUONG_KY',
 N'QUY TẮC TƯƠNG KỴ HOẠT CHẤT BẮT BUỘC LƯU Ý KHI TƯ VẤN KHÁCH HÀNG DERMA SHOP:
1. BHA (Salicylic Acid 2%) + Retinol (0.5% - 1%): KHÔNG bôi chồng cùng một buổi tối vì dễ làm mỏng hàng rào da, gây đỏ rát và bong tróc mạnh. Cách dùng đúng: Tách cách ngày (ví dụ tối Thứ 2-4-6 dùng BHA Paula''s Choice/Obagi, tối Thứ 3-5-7 dùng Retinol Obagi/CeraVe, Chủ Nhật chỉ dưỡng phục hồi B5/Ceramide).
2. AHA (Glycolic Acid 8%) + Retinol: KHÔNG dùng cùng một buổi tối do trùng cơ chế đẩy nhanh tái tạo sừng gây kích ứng. Giải pháp: Tách ngày chẵn - ngày lẻ.
3. Benzoyl Peroxide (BPO 5% Obagi) + Retinol: KHÔNG bôi cùng lúc vì BPO có tính oxy hóa mạnh làm giảm hiệu lực của Retinol và gây khô nứt nặng. Giải pháp: Chấm BPO vào buổi sáng (hoặc ngày riêng), dùng Retinol vào buổi tối khác ngày.
4. Benzoyl Peroxide (BPO 5%) + Vitamin C (L-AA): KHÔNG dùng cùng lúc vì BPO oxy hóa trực tiếp Vitamin C làm mất tác dụng dưỡng sáng. Giải pháp: Dùng Vitamin C buổi sáng, chấm BPO buổi tối.
5. Vitamin C nguyên chất (L-Ascorbic Acid 15% pH thấp) + Retinol: Không khuyến nghị dùng chung buổi tối do chênh lệch pH dễ gây châm chích. Chuẩn vàng da liễu: Vitamin C dùng BUỔI SÁNG trước kem chống nắng, Retinol dùng BUỔI TỐI.
6. Peptides + Acid pH thấp (AHA 8%, BHA 2%, L-AA 15%): Nên tách sáng/tối hoặc chờ tối thiểu 20 phút giữa hai bước để tránh làm biến tính chuỗi Peptides.
7. Thiamidol (Eucerin Spotless Brightening): An toàn với HA và Vitamin C nhưng khuyến nghị KHÔNG sử dụng quá 4 lần/ngày cho tổng tất cả sản phẩm chứa Thiamidol trên da mặt.
8. Các cặp CỘNG HƯỞNG RẤT TỐT (an toàn dùng chung): BHA + Niacinamide; Retinol + Ceramide/B5/HA; Vitamin C + Kem chống nắng SPF50+; Tranexamic Acid + Niacinamide.',
 0, 1),
-- TAI LIEU 2
(N'Hướng Dẫn An Toàn Dược Mỹ Phẩm Cho Phụ Nữ Mang Thai & Cho Con Bú',
 'TUONG_KY',
 N'NGUYÊN TẮC TƯ VẤN AN TOÀN CHO MẸ BẦU VÀ PHỤ NỮ ĐANG CHO CON BÚ TẠI DERMA SHOP:
1. HOẠT CHẤT CHỐNG CHỈ ĐỊNH TUYỆT ĐỐI (KHÔNG ĐƯỢC DÙNG):
- Retinol, Retinaldehyde, Tretinoin, Adapalene (tất cả dẫn xuất Vitamin A/Retinoids bôi ngoài da). Các sản phẩm KHÔNG dùng cho mẹ bầu: CeraVe Resurfacing Retinol Serum, Paula''s Choice Clinical 1% Retinol, Obagi Clinical Retinol 0.5, IMAGE AGELESS Total Repair Crème, MartiDerm Photo-Age HA+ (có chứa Vitamin A).
- Salicylic Acid (BHA) nồng độ từ 2% trở lên bôi diện rộng hoặc peel da hóa học (tránh Paula''s Choice 2% BHA, Obagi BHA 2%, MartiDerm Pure Mask 2% BHA).
- Hydroquinone và Arbutin liều cao.
2. HOẠT CHẤT AN TOÀN ĐƯỢC BÁC SĨ DA LIỄU KHUYÊN DÙNG CHO MẸ BẦU:
- Trị mụn & mờ thâm an toàn: Azelaic Acid 10% (Paula''s Choice 10% Azelaic Acid Booster — lưu ý chọn sản phẩm Azelaic thuần hoặc tham khảo bác sĩ nếu có 0.5% BHA), Niacinamide (Vichy Liftactiv B3, Paula''s Choice 10% Niacinamide), Kẽm PCA.
- Làm sạch & cấp ẩm phục hồi an toàn: Bioderma Sensibio H2O, CeraVe Foaming/Hydrating Cleanser, CeraVe Moisturising Cream, La Roche-Posay Cicaplast Baume B5+, Hyalu B5 Serum, Vichy Minéral 89, Xịt khoáng Avène, Avène Cicalfate+.
- Chống nắng & dưỡng sáng an toàn: Vitamin C (IMAGE VITAL C Serum), Kem chống nắng thuần vật lý/lai an toàn chứa Zinc Oxide (IMAGE PREVENTION+ SPF30).
Luôn nhắc khách hàng mang thai nên tham khảo thêm ý kiến bác sĩ sản khoa/da liễu trước khi sử dụng hoạt chất đặc trị.',
 0, 1),
-- TAI LIEU 3
(N'Thứ Tự Các Bước Skincare Chuẩn Da Liễu (Buổi Sáng & Buổi Tối)',
 'HUONG_DAN',
 N'QUY TẮC THỨ TỰ THOA MỸ PHẨM CHUẨN TẠI DERMA SHOP:
Nguyên tắc cốt lõi: Thoa từ kết cấu LỎNG đến ĐẶC (Nước → Gel/Serum lỏng → Nhũ tương/Lotion → Kem đặc → Dầu/Kem chống nắng) và hoạt chất pH thấp trước pH trung tính.
1. CHU TRÌNH BUỔI SÁNG (Tập trung: Làm sạch nhẹ – Chống oxy hóa – Bảo vệ tia UV):
- Bước 1: Sữa rửa mặt dịu nhẹ (hoặc rửa nước mát với da quá khô).
- Bước 2: Toner / Xịt khoáng cân bằng độ pH.
- Bước 3: Tinh chất chống oxy hóa hoặc dưỡng ẩm (Vitamin C, Niacinamide, HA/B5, Thiamidol).
- Bước 4: Kem dưỡng ẩm (da quá dầu có thể bỏ qua nếu kem chống nắng đã đủ ẩm).
- Bước 5 (BẮT BUỘC): Kem chống nắng phổ rộng SPF30 - SPF50+ với lượng đủ 2 đốt ngón tay, thoa trước khi ra ngoài 15-20 phút.
2. CHU TRÌNH BUỔI TỐI (Tập trung: Làm sạch sâu – Đặc trị tái tạo – Phục hồi khóa ẩm):
- Bước 1: Nước tẩy trang Micellar (làm sạch kem chống nắng, bụi mịn, makeup).
- Bước 2: Sữa rửa mặt (hoàn tất Double Cleansing).
- Bước 3: Toner cân bằng da.
- Bước 4: Tẩy tế bào chết hóa học (BHA 2% hoặc AHA 8%, chỉ dùng 2-3 tối/tuần, chờ 5-10 phút).
- Bước 5: Tinh chất đặc trị (Niacinamide, Tranexamic Acid, HA/B5 hoặc Retinol vào các tối KHÔNG dùng AHA/BHA).
- Bước 6: Kem chấm mụn (nếu có nốt mụn viêm, ví dụ Obagi BPO 5% hoặc Effaclar Duo+M).
- Bước 7: Kem dưỡng ẩm khóa ẩm và phục hồi hàng rào da (Cicaplast B5+, CeraVe Cream, Obagi Hydrate).',
 0, 1),
-- TAI LIEU 4
(N'Bảng Tra Cứu Chọn Nồng Độ Hoạt Chất Theo Kinh Nghiệm Làn Da',
 'HUONG_DAN',
 N'HƯỚNG DẪN CHỌN ĐÚNG NỒNG ĐỘ HOẠT CHẤT TRÁNH KÍCH ỨNG:
1. BHA (Salicylic Acid):
- Mới bắt đầu / da mỏng nhạy cảm: 0.5% trong sữa rửa mặt (CeraVe SA Smoothing Cleanser, Vichy Normaderm) hoặc 1% trong toner (MartiDerm Balancing Toner).
- Da dầu mụn ẩn trung bình: 2% nền êm dịu không cồn khô (Paula''s Choice 2% BHA Liquid Exfoliant), dùng 2-3 tối/tuần.
- Da dầu khỏe, dày sừng, mụn ẩn nặng: 2% thẩm thấu mạnh (Obagi Clenziderm Pore Therapy 2% BHA).
2. Retinol:
- Người mới hoàn toàn (0.1% - 0.3% bọc phân tử): CeraVe Resurfacing Retinol Serum (2-3 tối/tuần).
- Đã quen Retinol, chống lão hóa từ 25 tuổi (0.5%): Obagi Clinical Retinol 0.5 Cream.
- Da khỏe đã dùng 0.5% ổn định trên 3 tháng (1%): Paula''s Choice Clinical 1% Retinol Treatment.
3. Vitamin C:
- Da khô, nhạy cảm, mới dùng: Dẫn xuất ổn định pH trung tính như IMAGE VITAL C Hydrating Serum (15% phức hợp dịu nhẹ) hoặc Vichy Liftactiv B3.
- Da khỏe muốn sáng da, mờ thâm nhanh: 15% L-Ascorbic Acid nguyên chất như Obagi Professional-C 15% hoặc Ampoule MartiDerm Photo-Age HA+.
4. Niacinamide (Vitamin B3):
- Da nhạy cảm, phục hồi hàng rào: 2% - 5% (Vichy Liftactiv B3, CeraVe Cleanser).
- Da dầu nhiều, lỗ chân lông to rõ: 10% (Paula''s Choice 10% Niacinamide Booster).',
 0, 1),
-- TAI LIEU 5
(N'Gợi Ý Phối Bộ Sản Phẩm Theo Ngân Sách Tại Derma Shop',
 'HUONG_DAN',
 N'HƯỚNG DẪN GỢI Ý BỘ SẢN PHẨM THEO MỨC NGÂN SÁCH CỦA KHÁCH HÀNG:
1. NGÂN SÁCH TIẾT KIỆM (DƯỚI 1.000.000 VNĐ — 2 ĐẾN 3 MÓN CỐT LÕI):
- Da dầu mụn cơ bản (~925.000đ): Gel rửa mặt Eucerin ProAcne 400ml (445.000đ) + Kem chống nắng Eucerin Oil Control SPF50+ (480.000đ). Hoặc Gel rửa mặt Bioderma Sébium 200ml (395.000đ) + Effaclar Duo+M (445.000đ) = 840.000đ.
- Da khô/nhạy cảm phục hồi (~875.000đ): Sữa rửa mặt CeraVe Hydrating 473ml (455.000đ) + Kem dưỡng CeraVe Moisturising Cream 340g (420.000đ). Hoặc Xịt khoáng Avène 300ml (355.000đ) + Kem phục hồi La Roche-Posay Cicaplast B5+ 100ml (520.000đ) = 875.000đ.
2. NGÂN SÁCH TIÊU CHUẨN (1.000.000 - 2.000.000 VNĐ — 3 ĐẾN 4 MÓN ĐỦ SÁNG TỐI):
- Da dầu mụn ẩn (~1.925.000đ): Tẩy trang Bioderma xanh 500ml (485.000đ) + SRM CeraVe Foaming 473ml (455.000đ) + KCN La Roche-Posay UVmune 400 (495.000đ) + Kem giảm mụn Effaclar Duo+M (445.000đ).
- Da hỗn hợp mờ thâm cho người mới (~1.950.000đ): SRM CeraVe Foaming (455.000đ) + CeraVe Resurfacing Retinol (515.000đ) + KCN La Roche-Posay UVmune 400 (495.000đ) + Tẩy trang Bioderma hồng (485.000đ).
3. NGÂN SÁCH CHUYÊN SÂU (TRÊN 2.500.000 VNĐ — ĐẶC TRỊ CHUẨN PHÒNG KHÁM):
- Đặc trị thâm nám (~4.070.000đ): Eucerin Spotless Brightening Serum Thiamidol (1.190.000đ) + IMAGE ILUMA Illuminator (1.890.000đ) + KCN MartiDerm Proteos Screen SPF50+ (990.000đ).
- Chống lão hóa toàn diện (~4.335.000đ): Obagi Professional-C 15% (2.250.000đ) + Obagi Clinical Retinol 0.5 (1.490.000đ) + KCN Vichy UV-Age Daily (595.000đ).',
 0, 1),
-- TAI LIEU 6
(N'Quy Trình Xử Lý Khẩn Cấp Khi Da Kích Ứng, Bỏng Rát Hoặc Dị Ứng Mỹ Phẩm',
 'HUONG_DAN',
 N'HƯỚNG DẪN XỬ LÝ KHI KHÁCH HÀNG PHẢN HỒI DA BỊ ĐỎ RÁT, CHÂM CHÍCH HOẶC NỔI MẨN:
1. Bước 1 - Đánh giá mức độ:
- Kích ứng nhẹ (hơi khô căng, bong vảy mịn li ti ở cánh mũi khi mới dùng Retinol/BHA 1-2 tuần đầu): Đây là hiện tượng thích nghi bình thường. Hướng dẫn khách giảm tần suất xuống 1-2 lần/tuần và tăng cường bôi đệm kem dưỡng phục hồi B5/Ceramide.
- Kích ứng nặng / Dị ứng (đỏ bừng toàn mặt, sưng nề, ngứa dữ dội, nổi mẩn nước li ti, rát khi rửa nước lọc): Yêu cầu khách NGƯNG NGAY LẬP TỨC toàn bộ sản phẩm nghi ngờ gây kích ứng.
2. Bước 2 - Sơ cứu tại nhà trong 3-7 ngày:
- Rửa sạch nhẹ nhàng bằng nước mát hoặc nước muối sinh lý, sau đó xịt khoáng Avène Thermal Spring Water làm dịu tức thì.
- Chỉ dùng duy nhất kem phục hồi lành tính không hương liệu như La Roche-Posay Cicaplast Baume B5+ hoặc Avène Cicalfate+ 2 lần/ngày.
- Che chắn vật lý kỹ (mũ rộng vành, khẩu trang chống UV) khi ra ngoài, tránh nắng tuyệt đối.
3. Bước 3 - Khi nào cần gặp Bác sĩ Da liễu:
- Nếu sau 48 giờ ngưng sản phẩm mà tình trạng sưng đỏ, ngứa rát hoặc mụn nước không giảm, hoặc có dấu hiệu phù nề vùng mắt/môi, AI PHẢI khuyên khách hàng đến ngay bệnh viện hoặc phòng khám chuyên khoa Da liễu gần nhất để bác sĩ thăm khám trực tiếp, không tự ý bôi kem trộn hay thuốc chứa Corticoid không kê đơn.',
 0, 1),
-- TAI LIEU 7
(N'Chính Sách Giao Hàng, Phí Vận Chuyển & Giao Hỏa Tốc 2H - Derma Shop',
 'CHINH_SACH',
 N'CHÍNH SÁCH VẬN CHUYỂN CHÍNH THỨC TẠI DERMA SHOP:
1. Phạm vi giao hàng: Giao hàng toàn quốc 63 tỉnh thành Việt Nam thông qua các đơn vị uy tín (GHN, GHTK, Viettel Post, GrabExpress/Ahamove).
2. Phí vận chuyển tiêu chuẩn:
- MIỄN PHÍ GIAO HÀNG (Freeship) cho tất cả đơn hàng có giá trị thanh toán từ 500.000 VNĐ trở lên trên toàn quốc.
- Đơn hàng dưới 500.000 VNĐ: Đồng giá 25.000 VNĐ nội thành TP.HCM và Hà Nội; 35.000 VNĐ các tỉnh thành khác.
3. Dịch vụ Giao Hỏa Tốc 2 Giờ:
- Áp dụng tại khu vực nội thành TP. Hồ Chí Minh và Hà Nội trong khung giờ 08:30 - 20:00 hàng ngày (kể cả Thứ 7, Chủ Nhật).
- Miễn phí giao hỏa tốc cho đơn hàng từ 1.200.000 VNĐ; đơn dưới 1.200.000 VNĐ hỗ trợ đồng giá chỉ 30.000 VNĐ.
4. Thời gian giao hàng tiêu chuẩn:
- Nội thành TP.HCM & Hà Nội: 1 - 2 ngày làm việc.
- Các tỉnh thành khác: 2 - 4 ngày làm việc.
5. Quyền lợi đồng kiểm: Khách hàng tại Derma Shop được quyền mở hộp kiểm tra ngoại quan, tem chống giả và đúng sản phẩm trước khi thanh toán cho shipper.',
 0, 1),
-- TAI LIEU 8
(N'Chính Sách Đổi Trả 14 Ngày & Cam Kết Hàng Chính Hãng 100% - Derma Shop',
 'CHINH_SACH',
 N'CHÍNH SÁCH ĐỔI TRẢ VÀ BẢO HÀNH CHÍNH HÃNG TẠI DERMA SHOP:
1. Cam kết chính hãng 100%:
- 100% sản phẩm tại Derma Shop là dược mỹ phẩm chính hãng nhập khẩu chính ngạch từ nhà phân phối ủy quyền tại Việt Nam, đầy đủ tem phụ tiếng Việt, hóa đơn VAT và hạn sử dụng xa (tối thiểu trên 12 tháng).
- Cam kết HOÀN TIỀN 200% giá trị đơn hàng nếu khách hàng phát hiện bất kỳ sản phẩm giả, hàng nhái hoặc hàng cận date không báo trước.
2. Điều kiện đổi trả miễn phí trong 14 ngày kể từ ngày nhận hàng:
- Sản phẩm bị móp méo, nứt vỡ, rò rỉ dung dịch trong quá trình vận chuyển (khách hàng vui lòng quay video lúc mở hộp để được xử lý ngay trong 2 giờ).
- Shop giao sai sản phẩm, sai dung tích hoặc thiếu số lượng so với đơn đặt hàng.
- Sản phẩm gặp lỗi từ nhà sản xuất (vòi pump hỏng, kết cấu biến chất bất thường dù còn nguyên seal).
3. Trường hợp khách muốn đổi sang sản phẩm khác theo nhu cầu cá nhân:
- Hỗ trợ đổi trong 7 ngày với điều kiện sản phẩm còn nguyên tem niêm phong (seal), chưa mở nắp sử dụng và còn đủ hộp. Khách hàng hỗ trợ phí ship 2 chiều.
4. Hỗ trợ kích ứng: Nếu khách mua theo tư vấn từ dược sĩ/AI của Derma Shop nhưng không may bị kích ứng nặng (có hình ảnh xác nhận), Derma Shop hỗ trợ thu hồi hoàn voucher 50% giá trị sản phẩm đó trong vòng 10 ngày.',
 0, 1),
-- TAI LIEU 9
(N'Chính Sách Thanh Toán, Mã Giảm Giá (Voucher) & Xuất Hóa Đơn VAT',
 'CHINH_SACH',
 N'QUY ĐỊNH THANH TOÁN VÀ SỬ DỤNG MÃ GIẢM GIÁ TẠI DERMA SHOP:
1. Phương thức thanh toán được hỗ trợ:
- Thanh toán tiền mặt khi nhận hàng (COD) trên toàn quốc.
- Chuyển khoản ngân hàng / Quét mã VietQR nhanh 24/7 (xác nhận đơn hàng tự động trong 5 phút).
2. Quy định áp dụng Mã giảm giá (Voucher):
- Mỗi đơn hàng được áp dụng tối đa 01 mã giảm giá ưu đãi nhất.
- Mã giảm giá chỉ có hiệu lực khi đơn hàng đạt giá trị tối thiểu (DonToiThieu), còn lượt sử dụng và chưa quá ngày hết hạn.
- Một số mã giảm giá tiêu biểu hiện có tại Derma Shop: WELCOME10 (giảm 10% cho đơn từ 400.000đ), DERMA50K (giảm trực tiếp 50.000đ cho đơn từ 600.000đ), FREESHIP30 (giảm 30.000đ cho đơn từ 300.000đ), ROUTINE15 (giảm 15% cho đơn mua bộ phác đồ từ 1.500.000đ).
3. Chính sách xuất hóa đơn đỏ (VAT):
- Derma Shop hỗ trợ xuất hóa đơn VAT điện tử cho cả khách hàng cá nhân và doanh nghiệp (không tính thêm phụ phí). Khách hàng chỉ cần ghi chú Tên công ty, Mã số thuế, Địa chỉ và Email nhận hóa đơn trong phần Ghi chú đơn hàng hoặc gửi qua mục Liên hệ.',
 0, 1),
-- TAI LIEU 10
(N'Hướng Dẫn Bảo Quản Dược Mỹ Phẩm Đặc Trị (Vitamin C, Retinol, Ampoule) Đúng Chuẩn',
 'HUONG_DAN',
 N'CÁCH BẢO QUẢN DƯỢC MỸ PHẨM ĐỂ KHÔNG BỊ OXY HÓA VÀ MẤT TÁC DỤNG:
1. Serum Vitamin C nguyên chất (Obagi Professional-C 15%, MartiDerm Photo-Age HA+):
- Vitamin C dạng L-Ascorbic Acid rất nhạy cảm với nhiệt độ cao, ánh sáng và không khí.
- Cách bảo quản tốt nhất: Đậy chặt nắp ngay sau khi nhỏ giọt và bảo quản trong NGĂN MÁT TỦ LẠNH (4 - 8 độ C). Riêng ống thủy tinh Ampoule MartiDerm, sau khi bẻ ống nên dùng hết trong vòng 48 giờ (2 ngày) để hoạt chất đạt độ tươi tối đa.
- Dấu hiệu nhận biết oxy hóa: Dung dịch mới mở có màu trong suốt hoặc vàng rơm rất nhạt là bình thường. Nếu chuyển sang màu nâu cánh gián đậm, có mùi kim loại gắt hoặc đóng cặn thì Vitamin C đã bị oxy hóa, KHÔNG nên tiếp tục thoa lên mặt vì có thể gây xỉn màu hoặc kích ứng.
2. Sản phẩm chứa Retinol (Obagi Retinol 0.5, Paula''s Choice 1% Retinol, CeraVe Retinol):
- Bảo quản nơi khô ráo, thoáng mát, tránh ánh nắng trực tiếp và tránh để trong nhà tắm ẩm ướt. Luôn ấn kín nắp vòi pump airless sau khi dùng.
3. Kem chống nắng & Kem dưỡng ẩm:
- Không để kem chống nắng trong cốp xe máy hoặc trên taplo ô tô nắng nóng trên 40 độ C vì nhiệt độ cao làm tách lớp dầu nước và phá vỡ màng lọc chống tia UV.
4. Hạn sử dụng sau mở nắp (ký hiệu PAO hình chiếc hộp mở nắp 6M / 12M):
- Dù hạn sử dụng in dưới đáy hộp còn 2 năm, nhưng sau khi đã mở nắp chỉ nên dùng trong vòng 6 tháng (6M) với Vitamin C/Retinol và 12 tháng (12M) với sữa rửa mặt/kem dưỡng/kem chống nắng.',
 0, 1);
GO

SET IDENTITY_INSERT MaGiamGia ON;

INSERT INTO MaGiamGia (
    MaGiamGiaId, MaCode, LoaiGiam, GiaTriGiam, DonToiThieu,
    SoLuotToiDa, SoLuotDaDung, NgayHetHan, TrangThaiHienThi
)
VALUES
(1,  'WELCOME10',    'PHAN_TRAM', 10,     400000,  500, 42,  '2027-12-31T23:59:59', 1),
(2,  'DERMA50K',     'TIEN_MAT',  50000,  600000,  300, 28,  '2027-06-30T23:59:59', 1),
(3,  'FREESHIP30',   'TIEN_MAT',  30000,  300000,  1000,115, '2027-12-31T23:59:59', 1),
(4,  'ROUTINE15',    'PHAN_TRAM', 15,     1500000, 200, 19,  '2027-09-30T23:59:59', 1),
(5,  'SKINCARE100K', 'TIEN_MAT',  100000, 1200000, 250, 31,  '2027-08-31T23:59:59', 1),
(6,  'SUMMERUV12',   'PHAN_TRAM', 12,     800000,  150, 14,  '2027-07-31T23:59:59', 1),
(7,  'RETINOL200K',  'TIEN_MAT',  200000, 2500000, 100, 12,  '2027-12-31T23:59:59', 1),
(8,  'MEMBERVIP20',  'PHAN_TRAM', 20,     3000000, 80,  6,   '2027-12-31T23:59:59', 1),
(9,  'QUATANG80K',   'TIEN_MAT',  80000,  1000000, 200, 24,  '2027-10-31T23:59:59', 1),
(10, 'FLASHOLD2025', 'PHAN_TRAM', 25,     500000,  50,  50,  '2025-12-31T23:59:59', 0); -- Ma cu da het han de test

SET IDENTITY_INSERT MaGiamGia OFF;
GO

-- ============================================================
-- 2. BANG DONHANG (15 don hang trai deu nhieu thang trong 2026)
-- ============================================================
SET IDENTITY_INSERT DonHang ON;

INSERT INTO DonHang (
    MaDonHang, MaCodeDonHang, MaNguoiDung, MaGiamGiaId,
    TongTienHang, TienGiamGia, ThanhTien,
    TrangThaiDonHang, PhuongThucThanhToan, TrangThaiThanhToan,
    TenNguoiNhan, SoDienThoaiNhan, DiaChiGiaoHang, GhiChu, NgayDatHang
)
VALUES
(1,  'DS-20260712-001', 3,  1,    2415000, 241500, 2173500, 'HOAN_THANH',   'CHUYEN_KHOAN', 'DA_THANH_TOAN',
 N'Lê Thảo Vy',      '0913456789', N'28 Võ Văn Tần, Quận 3, TP. Hồ Chí Minh',     N'Giao giờ hành chính giúp mình',             '2026-07-12T09:15:00'),
(2,  'DS-20260725-002', 4,  2,    1730000, 50000,  1680000, 'HOAN_THANH',   'COD',          'DA_THANH_TOAN',
 N'Phạm Gia Huy',    '0914567890', N'88 Cầu Giấy, Quận Cầu Giấy, Hà Nội',         N'Gọi trước 15 phút khi tới',                 '2026-07-25T14:30:00'),
(3,  'DS-20260808-003', 5,  4,    3515000, 527250, 2987750, 'HOAN_THANH',   'CHUYEN_KHOAN', 'DA_THANH_TOAN',
 N'Hoàng Ngọc Hân',  '0915678901', N'15 Nguyễn Văn Linh, Quận Hải Châu, Đà Nẵng', N'Đóng gói chống sốc kỹ chai thủy tinh',      '2026-08-08T11:00:00'),
(4,  'DS-20260819-004', 6,  5,    2695000, 100000, 2595000, 'HOAN_THANH',   'COD',          'DA_THANH_TOAN',
 N'Vũ Khánh Linh',   '0916789012', N'210 Xô Viết Nghệ Tĩnh, Bình Thạnh, TP.HCM',  N'Cần giao sớm để phục hồi da sau peel',      '2026-08-19T16:45:00'),
(5,  'DS-20260904-005', 7,  7,    4525000, 200000, 4325000, 'HOAN_THANH',   'CHUYEN_KHOAN', 'DA_THANH_TOAN',
 N'Đặng Thu Trang',  '0917890123', N'56 Trần Duy Hưng, Cầu Giấy, Hà Nội',         N'Mua theo kết quả Skin Quiz trị nám',        '2026-09-04T10:20:00'),
(6,  'DS-20260921-006', 8,  3,    2590000, 30000,  2560000, 'HOAN_THANH',   'COD',          'DA_THANH_TOAN',
 N'Bùi Tuấn Kiệt',   '0918901234', N'102 Quang Trung, Gò Vấp, TP. Hồ Chí Minh',   N'Kiểm tra tem phụ chính hãng trước khi gửi', '2026-09-21T15:10:00'),
(7,  'DS-20261005-007', 9,  4,    5485000, 822750, 4662250, 'HOAN_THANH',   'CHUYEN_KHOAN', 'DA_THANH_TOAN',
 N'Ngô Phương Nhi',  '0919012345', N'33 Hùng Vương, Ninh Kiều, Cần Thơ',          N'Gửi kèm hướng dẫn dùng Retinol Obagi',      '2026-10-05T08:50:00'),
(8,  'DS-20261018-008', 10, NULL, 1755000, 0,      1755000, 'HOAN_THANH',   'COD',          'DA_THANH_TOAN',
 N'Đỗ Thanh Trúc',   '0921234567', N'74 Phan Xích Long, Phú Nhuận, TP.HCM',       N'Giao buổi tối sau 18h',                     '2026-10-18T19:05:00'),
(9,  'DS-20261102-009', 11, 6,    2280000, 273600, 2006400, 'HOAN_THANH',   'CHUYEN_KHOAN', 'DA_THANH_TOAN',
 N'Lý Hoàng Nam',    '0922345678', N'19 Láng Hạ, Đống Đa, Hà Nội',                N'Nhớ bọc kỹ ống ampoule thủy tinh',          '2026-11-02T13:40:00'),
(10, 'DS-20261115-010', 12, 9,    2050000, 80000,  1970000, 'HOAN_THANH',   'CHUYEN_KHOAN', 'DA_THANH_TOAN',
 N'Trương Mỹ Duyên', '0923456789', N'85 Lê Duẩn, Quận 1, TP. Hồ Chí Minh',        N'Giao hỏa tốc trong chiều nay',              '2026-11-15T14:00:00'),
(11, 'DS-20261126-011', 3,  2,    1715000, 50000,  1665000, 'DANG_GIAO',    'COD',          'CHUA_THANH_TOAN',
 N'Lê Thảo Vy',      '0913456789', N'28 Võ Văn Tần, Quận 3, TP. Hồ Chí Minh',     N'Mua lại lần 2, tặng thêm sample nếu có',    '2026-11-26T10:15:00'),
(12, 'DS-20261128-012', 4,  NULL, 2080000, 0,      2080000, 'DANG_GIAO',    'CHUYEN_KHOAN', 'DA_THANH_TOAN',
 N'Phạm Gia Huy',    '0914567890', N'88 Cầu Giấy, Quận Cầu Giấy, Hà Nội',         N'Giao tại lễ tân tòa nhà',                   '2026-11-28T16:20:00'),
(13, 'DS-20261130-013', 5,  5,    3245000, 100000, 3145000, 'DA_XAC_NHAN',  'CHUYEN_KHOAN', 'DA_THANH_TOAN',
 N'Hoàng Ngọc Hân',  '0915678901', N'15 Nguyễn Văn Linh, Quận Hải Châu, Đà Nẵng', N'Kiểm tra hạn sử dụng xa nhất giúp mình',    '2026-11-30T09:45:00'),
(14, 'DS-20261202-014', 7,  1,    3260000, 326000, 2934000, 'CHO_XAC_NHAN', 'COD',          'CHUA_THANH_TOAN',
 N'Đặng Thu Trang',  '0917890123', N'56 Trần Duy Hưng, Cầu Giấy, Hà Nội',         N'Nhờ shop gọi xác nhận trước khi giao',      '2026-12-02T11:30:00'),
(15, 'DS-20261201-015', 8,  NULL, 2700000, 0,      2700000, 'DA_HUY',       'COD',          'CHUA_THANH_TOAN',
 N'Bùi Tuấn Kiệt',   '0918901234', N'102 Quang Trung, Gò Vấp, TP. Hồ Chí Minh',   N'Khách đổi ý chọn nồng độ Retinol thấp hơn', '2026-12-01T17:00:00');

SET IDENTITY_INSERT DonHang OFF;
GO

-- ============================================================
-- 3. BANG CHITIETDONHANG (50 dong - phu du 50 san pham 1..50)
-- ============================================================
INSERT INTO ChiTietDonHang (MaDonHang, MaSanPham, SoLuong, DonGiaLucMua)
VALUES
-- Don 1 (Tong = 2,415,000)
(1, 7,  1, 485000),
(1, 1,  1, 545000),
(1, 16, 1, 890000),
(1, 3,  1, 495000),

-- Don 2 (Tong = 1,730,000)
(2, 28, 1, 445000),
(2, 30, 1, 360000),
(2, 4,  1, 445000),
(2, 27, 1, 480000),

-- Don 3 (Tong = 3,515,000)
(3, 12, 1, 455000),
(3, 44, 1, 490000),
(3, 31, 1, 2150000),
(3, 14, 1, 420000),

-- Don 4 (Tong = 2,695,000)
(4, 6,  1, 485000),
(4, 41, 2, 355000),
(4, 5,  1, 980000),
(4, 2,  1, 520000),

-- Don 5 (Tong = 4,525,000)
(5, 11, 1, 455000),
(5, 26, 1, 1190000),
(5, 32, 1, 1890000),
(5, 46, 1, 990000),

-- Don 6 (Tong = 2,590,000)
(6, 50, 1, 590000),
(6, 18, 1, 1350000),
(6, 49, 1, 650000),

-- Don 7 (Tong = 5,485,000)
(7, 23, 1, 2250000),
(7, 22, 1, 1490000),
(7, 24, 1, 1150000),
(7, 39, 1, 595000),

-- Don 8 (Tong = 1,755,000)
(8, 36, 1, 895000),
(8, 42, 1, 495000),
(8, 40, 1, 365000),

-- Don 9 (Tong = 2,280,000)
(9, 38, 1, 540000),
(9, 47, 1, 890000),
(9, 17, 1, 850000),

-- Don 10 (Tong = 2,050,000)
(10, 43, 1, 485000),
(10, 20, 1, 1050000),
(10, 15, 1, 515000),

-- Don 11 (Tong = 1,715,000)
(11, 21, 1, 890000),
(11, 9,  1, 360000),
(11, 10, 1, 465000),

-- Don 12 (Tong = 2,080,000)
(12, 25, 1, 1190000),
(12, 29, 1, 495000),
(12, 8,  1, 395000),

-- Don 13 (Tong = 3,245,000)
(13, 35, 1, 2290000),
(13, 45, 1, 590000),
(13, 13, 1, 365000),

-- Don 14 (Tong = 3,260,000)
(14, 37, 1, 1150000),
(14, 48, 1, 820000),
(14, 33, 1, 1290000),

-- Don 15 (Tong = 2,700,000)
(15, 19, 1, 1650000),
(15, 34, 1, 1050000);
GO

-- ============================================================
-- 4. BANG DANHGIA (50 dong danh gia chan thuc cho ca 50 SP)
-- ============================================================
INSERT INTO DanhGia (MaSanPham, MaNguoiDung, SoSao, BinhLuan, TrangThaiHienThi)
VALUES
(1,  3,  5, N'Gel rửa mặt tạo bọt vừa phải, rửa xong da dầu sạch thoáng mà hoàn toàn không bị căng rít. Chai 400ml dùng nửa năm mới hết!', 1),
(2,  6,  5, N'Cứu tinh cho da sau peel luôn! Bôi dày qua đêm sáng dậy dịu đỏ rõ rệt, hàng chính hãng check tem phụ đầy đủ.', 1),
(3,  3,  5, N'Chống nắng UVmune 400 kiềm dầu cực tốt, đi làm cả ngày vùng chữ T không bị bóng nhẫy và không lên mụn ẩn.', 1),
(4,  4,  5, N'Bản Duo+M mới thấm nhanh hơn hẳn bản cũ, chấm lên nốt mụn viêm 2-3 ngày là xẹp và rất ít để lại thâm.', 1),
(5,  6,  4, N'Serum Hyalu B5 cấp ẩm căng bóng thích lắm, chỉ có mùi hương nhẹ lúc mới thoa nhưng bay nhanh, da nhạy cảm dùng vẫn êm.', 1),
(6,  6,  5, N'Tẩy trang Bioderma nắp hồng chân ái của da nhạy cảm, lau sạch kem chống nắng mà không hề rát mắt hay khô da.', 1),
(7,  3,  5, N'Da mình hỗn hợp thiên dầu dùng nắp xanh thấy rất thoáng lỗ chân lông, mùi thơm dịu nhẹ dễ chịu.', 1),
(8,  4,  4, N'Sữa rửa mặt Bioderma xanh dịu nhẹ, không làm khô da khi đang chấm mụn, giao hàng đóng gói siêu cẩn thận.', 1),
(9,  3,  5, N'Sau khi đi lấy nhân mụn về thoa Cicabio thấy nhanh lành mài hẳn, chất kem mịn dễ tán hơn mình nghĩ.', 1),
(10, 3,  4, N'KCN Bioderma cho da mụn khá ráo, không nâng tông lố nên nam hay nữ dùng đều hợp, chỉ số SPF30 hợp dân văn phòng.', 1),
(11, 7,  5, N'CeraVe Foaming đúng chuẩn ngon bổ rẻ, không mùi không kích ứng, làm sạch tốt mà da vẫn giữ được độ ẩm mềm.', 1),
(12, 5,  5, N'Da khô mùa hanh dùng CeraVe Hydrating không tạo bọt rửa buổi sáng cực kỳ thích, da mềm mịn không bong vảy nữa.', 1),
(13, 5,  4, N'Dùng CeraVe SA Cleanser buổi tối cách ngày thấy sợi bã nhờn ở mũi giảm rõ sau 3 tuần, không bị khô căng.', 1),
(14, 5,  5, N'Hũ kem dưỡng CeraVe 340g siêu to dùng chung cho cả mặt và tay chân, khóa ẩm qua đêm phòng máy lạnh cực đỉnh.', 1),
(15, 12, 5, N'Mới tập dùng Retinol theo gợi ý của AI trên web chọn em CeraVe này cực êm, không bong tróc gì mà thâm mụn mờ nhanh.', 1),
(16, 3,  5, N'Paula''s Choice 2% BHA đúng danh tiếng, dùng tuần 3 tối tầm 1 tháng là mụn ẩn hai bên má đẩy lên và phẳng mịn hẳn.', 1),
(17, 11, 5, N'8% AHA dạng gel thấm nhanh, dùng tuần 2 lần thấy bề mặt da mịn mượt và sáng đều màu hơn trông thấy.', 1),
(18, 8,  5, N'Kết hợp 10% Niacinamide Booster này sau BHA thấy lỗ chân lông hai bên cánh mũi thu nhỏ rõ rệt, kiềm dầu rất ổn.', 1),
(19, 8,  4, N'Nồng độ 1% Retinol mạnh thật sự, da khỏe đã quen 0.5% rồi dùng mới không bị đỏ rát, hiệu quả làm mịn nếp nhăn rất nhanh.', 1),
(20, 12, 5, N'Mình bị thâm đỏ PIE sau mụn dùng Azelaic 10% này đúng chân ái, giảm đỏ rõ chỉ sau 2 tuần sử dụng đều đặn.', 1),
(21, 3,  4, N'BHA Obagi có cảm giác mát lạnh bạc hà rất đã, gom cồi mụn ẩn nhanh nhưng nhớ dưỡng ẩm kỹ vì hơi khô hơn Paula''s Choice.', 1),
(22, 9,  5, N'Obagi Retinol 0.5 dùng công nghệ bọc nên rất êm, da mình 36 tuổi dùng 2 tháng thấy rãnh cười mờ hơn và da săn chắc hẳn.', 1),
(23, 9,  5, N'Vitamin C 15% Obagi thấm siêu nhanh không nhờn rít, sáng da bật tông sau 1 tháng. Nhớ để ngăn mát tủ lạnh như shop dặn nha!', 1),
(24, 9,  5, N'Kem dưỡng Obagi Hydrate dùng đệm chung với Retinol 0.5 cực kỳ hợp, sáng dậy da căng mướt không hề bong tróc.', 1),
(25, 4,  5, N'Chấm Obagi BPO 5% lên nốt mụn bọc sưng đau qua 2 đêm là xẹp hẳn. Lưu ý nhớ không dùng vỏ gối tối màu kẻo bạc vải nhé.', 1),
(26, 7,  5, N'Thiamidol của Eucerin đỉnh thực sự, mấy đốm thâm nám hai bên gò má mờ đi khoảng 40% sau 4 tuần, đáng tiền lắm!', 1),
(27, 4,  5, N'Eucerin Oil Control là kem chống nắng kiềm dầu nhất mình từng dùng, thấm ráo mịn không vón cục khi đánh thêm phấn phủ.', 1),
(28, 4,  5, N'Gel rửa mặt Eucerin ProAcne không mùi rất lành tính, dùng lúc đang có nhiều mụn viêm không hề bị xót mặt.', 1),
(29, 4,  4, N'Tuýp Eucerin A.I Clearing Treatment hơi châm chích nhẹ 1 phút đầu mới thoa nhưng gom cồi mụn ẩn và mụn đầu đen cực tốt.', 1),
(30, 4,  4, N'Toner Eucerin lau vùng chữ T rất sạch, giúp bước kem trị mụn sau đó thấm tốt hơn, giá mềm hợp túi tiền sinh viên.', 1),
(31, 5,  5, N'Serum IMAGE VITAL C mùi cam tươi tự nhiên siêu thư giãn, chất nhũ tương mềm ẩm hợp da khô nhạy cảm lắm luôn.', 1),
(32, 7,  5, N'IMAGE ILUMA chứa Tranexamic Acid dùng buổi tối xen kẽ với Eucerin buổi sáng giúp da đều màu và trong trẻo hẳn.', 1),
(33, 7,  5, N'Kem chống nắng IMAGE PREVENTION+ SPF30 tuýp 91g dùng cực lâu, ráo lì tự nhiên mà không gây cay mắt.', 1),
(34, 8,  4, N'Gel rửa mặt IMAGE CLEAR CELL làm sạch sâu tốt cho da dầu khỏe, có mùi bạc hà the mát nhưng da khô không nên dùng.', 1),
(35, 5,  5, N'Kem đêm IMAGE AGELESS kết hợp cả AHA và Retinol rất tiện cho người bận rộn, da căng mịn sáng hôm sau.', 1),
(36, 10, 5, N'Vichy Minéral 89 kết cấu gel trong suốt thấm trong 3 giây, cấp nước nền cực tốt cho da nhạy cảm thiếu ẩm.', 1),
(37, 7,  5, N'Serum Vichy B3 vừa có Niacinamide vừa có Tranexamic Acid nên mờ thâm mụn khá nhanh, không gây châm chích.', 1),
(38, 11, 4, N'Gel rửa mặt Vichy Normaderm tạo bọt mịn, giảm bóng dầu vùng mũi hiệu quả, chai có vòi pump rất tiện lợi.', 1),
(39, 9,  5, N'Sữa chống nắng Vichy UV-Age Daily lỏng nhẹ như nước, tán cái tệp vào da luôn không vệt trắng, rất thích!', 1),
(40, 10, 5, N'Xịt khoáng Vichy tia sương mịn, để ở bàn làm việc văn phòng máy lạnh xịt giữa trưa cực kỳ dễ chịu.', 1),
(41, 6,  5, N'Xịt khoáng Avène là món không thể thiếu mỗi khi da mình nổi mẩn đỏ, làm dịu mát tức thì chỉ sau 1 phút.', 1),
(42, 10, 5, N'Avène Cicalfate+ phục hồi vết trầy xước và nốt mụn mới nặn nhanh bất ngờ, chất kem hơi đặc nên tán ấm trên tay trước.', 1),
(43, 12, 4, N'Avène Cleanance dùng cho da hỗn hợp nhạy cảm rất ổn, làm sạch tốt mà hai bên má vẫn mềm mịn không khô.', 1),
(44, 5,  4, N'Toner Avène Gentle 2 lớp nhớ lắc đều trước khi dùng, lau lên da khô cảm giác như có lớp màng ẩm mịn bảo vệ.', 1),
(45, 5,  5, N'Mặt nạ cấp ẩm Avène đắp 15 phút xong lau nhẹ thấy da bừng sáng, mềm căng hẳn ra, cực hợp những hôm thức khuya.', 1),
(46, 7,  5, N'MartiDerm Proteos Screen SPF50+ đắt xắt ra miếng! Thoa lên ráo mịn như phấn phủ, chống cả ánh sáng xanh nên cực an tâm.', 1),
(47, 11, 5, N'Ampoule Photo-Age HA+ đóng ống thủy tinh tiện giữ Vitamin C luôn tươi, dùng hết hộp 10 ống da căng bóng thấy rõ.', 1),
(48, 7,  5, N'Ống DSP-Bright thẩm thấu nhanh, không dính, hỗ trợ làm mờ tàn nhang nhẹ hai bên má rất tốt.', 1),
(49, 8,  5, N'Mặt nạ đất sét MartiDerm Pure Mask đắp 15 phút không bị khô nứt căng mặt như các loại đất sét khác, rửa xong mũi sạch bóng.', 1),
(50, 8,  4, N'Toner MartiDerm Balancing chứa 1% BHA dịu nhẹ dùng hằng ngày rất thoáng lỗ chân lông, mùi thơm sang nhẹ.', 1);
GO

-- Cap nhat thu 2 danh gia an (TrangThaiHienThi = 0) de test chuc nang duyet binh luan o trang Admin
UPDATE DanhGia SET TrangThaiHienThi = 0 WHERE MaSanPham IN (19, 34);
GO

