CREATE DATABASE DermaShop;
GO

USE DermaShop;
GO

-- 1. Bang NguoiDung (Khach hang, Quan tri vien & Ho so lan da)
CREATE TABLE NguoiDung (
    MaNguoiDung        INT IDENTITY(1,1) PRIMARY KEY,
    HoTen              NVARCHAR(100) NOT NULL,
    Email              NVARCHAR(150) NOT NULL UNIQUE,
    MatKhauMaHoa       NVARCHAR(255) NOT NULL,
    SoDienThoai        VARCHAR(20)   NULL,
    DiaChi             NVARCHAR(300) NULL,
    VaiTro             VARCHAR(20)   NOT NULL DEFAULT 'KHACH_HANG'
                       CHECK (VaiTro IN ('KHACH_HANG', 'QUAN_TRI')),
    LoaiDa             NVARCHAR(50)  NULL, -- VD: Da dau, Da kho, Da hon hop, Da nhay cam
    VanDeDaHienTai     NVARCHAR(250) NULL, -- VD: Mun an, Tham mun, Lo chan long to
    TrangThaiHoatDong  BIT           NOT NULL DEFAULT 1, -- 1: Hoat dong, 0: Bi khoa
    NgayTao            DATETIME2     NOT NULL DEFAULT GETDATE()
);
GO

-- 2. Bang LienHe (Luu tin nhan tu trang LIEN HE)
CREATE TABLE LienHe (
    MaLienHe           INT IDENTITY(1,1) PRIMARY KEY,
    HoTen              NVARCHAR(100) NOT NULL,
    Email              NVARCHAR(150) NULL,
    SoDienThoai        VARCHAR(20)   NOT NULL,
    TieuDe             NVARCHAR(200) NULL,
    NoiDung            NVARCHAR(MAX) NOT NULL,
    TrangThaiXuLy      VARCHAR(20)   NOT NULL DEFAULT 'CHUA_XU_LY'
                       CHECK (TrangThaiXuLy IN ('CHUA_XU_LY', 'DA_XU_LY')),
    NgayGui            DATETIME2     NOT NULL DEFAULT GETDATE()
);
GO

-- 3. Bang Banner (Slide anh trang chu, banner trang Routine/Quiz/Blog)
CREATE TABLE Banner (
    MaBanner           INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe             NVARCHAR(200) NOT NULL,
    MoTaNgan           NVARCHAR(500) NULL,
    HinhAnhUrl         NVARCHAR(500) NOT NULL,
    DuongDanLienKet    NVARCHAR(300) NULL, 
    ViTriDat           VARCHAR(30)   NOT NULL DEFAULT 'TRANG_CHU'
                       CHECK (ViTriDat IN ('TRANG_CHU', 'ROUTINE', 'SKIN_QUIZ', 'BLOG')),
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1, 
    ViTriHienThi       INT           NOT NULL DEFAULT 0, 
    NgayTao            DATETIME2     NOT NULL DEFAULT GETDATE()
);
GO

-- 4. Bang DanhMucSanPham (Nhu cau / Loai SP: Sua rua mat, Serum, Kem chong nang...)
CREATE TABLE DanhMucSanPham (
    MaDanhMuc          INT IDENTITY(1,1) PRIMARY KEY,
    TenDanhMuc         NVARCHAR(100) NOT NULL,
    DuongDanSlug       VARCHAR(120)  NOT NULL UNIQUE,
    MoTa               NVARCHAR(300) NULL,
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    ViTriHienThi       INT           NOT NULL DEFAULT 0
);
GO

-- 5. Bang ThuongHieu (Thuong hieu / Dong duoc my pham)
CREATE TABLE ThuongHieu (
    MaThuongHieu       INT IDENTITY(1,1) PRIMARY KEY,
    TenThuongHieu      NVARCHAR(100) NOT NULL UNIQUE,
    QuocGia            NVARCHAR(50)  NULL,
    MoTa               NVARCHAR(300) NULL,
    LogoUrl            NVARCHAR(500) NULL,
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    ViTriHienThi       INT           NOT NULL DEFAULT 0
);
GO

-- 6. Bang VanDeDa (Tinh trang & Van de da de loc nhu Mega Menu)
CREATE TABLE VanDeDa (
    MaVanDeDa          INT IDENTITY(1,1) PRIMARY KEY,
    TenVanDeDa         NVARCHAR(120) NOT NULL UNIQUE, 
    DuongDanSlug       VARCHAR(140)  NOT NULL UNIQUE,
    MoTa               NVARCHAR(400) NULL,
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    ViTriHienThi       INT           NOT NULL DEFAULT 0
);
GO

-- 7. Bang ThanhPhanHoatChat (Hoat chat chinh & Canh bao tuong ky cho RAG)
CREATE TABLE ThanhPhanHoatChat (
    MaThanhPhan        INT IDENTITY(1,1) PRIMARY KEY,
    TenThanhPhan       NVARCHAR(100) NOT NULL UNIQUE, 
    TenThuongGoi       NVARCHAR(100) NULL,          
    CongDung           NVARCHAR(500) NULL,
    CanhBaoTuongKy     NVARCHAR(500) NULL,            
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    ViTriHienThi       INT           NOT NULL DEFAULT 0
);
GO

-- 8. Bang SanPham (Bang trung tam cua cua hang)
CREATE TABLE SanPham (
    MaSanPham           INT IDENTITY(1,1) PRIMARY KEY,
    MaDanhMuc           INT            NOT NULL,
    MaThuongHieu        INT            NOT NULL,
    TenSanPham          NVARCHAR(200)  NOT NULL,
    DuongDanSlug        VARCHAR(220)   NOT NULL UNIQUE,
    GiaBan              DECIMAL(12, 0) NOT NULL CHECK (GiaBan >= 0),
    GiaGoc              DECIMAL(12, 0) NULL     CHECK (GiaGoc >= 0),
    SoLuongTon          INT            NOT NULL DEFAULT 0 CHECK (SoLuongTon >= 0),
    DungTich            NVARCHAR(50)   NULL, 
    MoTaNgan            NVARCHAR(500)  NULL,
    HuongDanSuDung      NVARCHAR(MAX)  NULL, 
    BangThanhPhanDayDu  NVARCHAR(MAX)  NULL,
    HinhAnhUrl          NVARCHAR(500)  NULL,
    LaBanChay           BIT            NOT NULL DEFAULT 0, 
    TrangThaiHienThi    BIT            NOT NULL DEFAULT 1,
    ViTriHienThi        INT            NOT NULL DEFAULT 0,
    NgayTao             DATETIME2      NOT NULL DEFAULT GETDATE(),
    NgayCapNhat         DATETIME2      NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_SanPham_DanhMuc    FOREIGN KEY (MaDanhMuc)    REFERENCES DanhMucSanPham(MaDanhMuc),
    CONSTRAINT FK_SanPham_ThuongHieu FOREIGN KEY (MaThuongHieu) REFERENCES ThuongHieu(MaThuongHieu)
);
GO

-- 9. Bang trung gian SanPham_ThanhPhan (Quan he N-N + Nong do %)
CREATE TABLE SanPham_ThanhPhan (
    MaSanPham          INT          NOT NULL,
    MaThanhPhan        INT          NOT NULL,
    NongDo             NVARCHAR(50) NULL, 

    CONSTRAINT PK_SanPham_ThanhPhan PRIMARY KEY (MaSanPham, MaThanhPhan),
    CONSTRAINT FK_SPTP_SanPham      FOREIGN KEY (MaSanPham)   REFERENCES SanPham(MaSanPham) ON DELETE CASCADE,
    CONSTRAINT FK_SPTP_ThanhPhan    FOREIGN KEY (MaThanhPhan) REFERENCES ThanhPhanHoatChat(MaThanhPhan)
);
GO

-- 10. Bang trung gian SanPham_VanDeDa (Quan he N-N de loc theo tinh trang da)
CREATE TABLE SanPham_VanDeDa (
    MaSanPham          INT NOT NULL,
    MaVanDeDa          INT NOT NULL,

    CONSTRAINT PK_SanPham_VanDeDa PRIMARY KEY (MaSanPham, MaVanDeDa),
    CONSTRAINT FK_SPVDD_SanPham   FOREIGN KEY (MaSanPham) REFERENCES SanPham(MaSanPham) ON DELETE CASCADE,
    CONSTRAINT FK_SPVDD_VanDeDa   FOREIGN KEY (MaVanDeDa) REFERENCES VanDeDa(MaVanDeDa)
);
GO

-- 11. Bang PhacDoChamSoc (Cac phac do cham soc da co ban & nang cao)
CREATE TABLE PhacDoChamSoc (
    MaPhacDo           INT IDENTITY(1,1) PRIMARY KEY,
    TenPhacDo          NVARCHAR(200) NOT NULL,
    DuongDanSlug       VARCHAR(220)  NOT NULL UNIQUE,
    MaVanDeDa          INT           NULL,     
    DoTuoiPhuHop       NVARCHAR(100) NULL,     
    CapDo              VARCHAR(20)   NOT NULL DEFAULT 'CO_BAN'
                       CHECK (CapDo IN ('CO_BAN', 'NANG_CAO')),
    MoTa               NVARCHAR(MAX) NULL,
    HinhAnhUrl         NVARCHAR(500) NULL,
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    ViTriHienThi       INT           NOT NULL DEFAULT 0,
    NgayTao            DATETIME2     NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_PhacDo_VanDeDa FOREIGN KEY (MaVanDeDa) REFERENCES VanDeDa(MaVanDeDa)
);
GO

-- 12. Bang BuocPhacDo (Tung buoc Sang/Toi trong phac do, gan voi SanPham cu the)
CREATE TABLE BuocPhacDo (
    MaBuoc             INT IDENTITY(1,1) PRIMARY KEY,
    MaPhacDo           INT           NOT NULL,
    MaSanPham          INT           NOT NULL,
    BuoiSuDung         VARCHAR(20)   NOT NULL DEFAULT 'CA_NGAY'
                       CHECK (BuoiSuDung IN ('SANG', 'TOI', 'CA_NGAY')),
    TenBuoc            NVARCHAR(150) NOT NULL,
    HuongDanBuoc       NVARCHAR(500) NULL,
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    ViTriHienThi       INT           NOT NULL DEFAULT 1, 

    CONSTRAINT FK_BuocPhacDo_PhacDo  FOREIGN KEY (MaPhacDo)  REFERENCES PhacDoChamSoc(MaPhacDo) ON DELETE CASCADE,
    CONSTRAINT FK_BuocPhacDo_SanPham FOREIGN KEY (MaSanPham) REFERENCES SanPham(MaSanPham)
);
GO

-- 13. Bang CauHoiSkinQuiz (Bo cau hoi trac nghiem lan da)
CREATE TABLE CauHoiSkinQuiz (
    MaCauHoi           INT IDENTITY(1,1) PRIMARY KEY,
    NoiDungCauHoi      NVARCHAR(300) NOT NULL,
    MoTaThem           NVARCHAR(400) NULL,     
    LoaiCauHoi         VARCHAR(20)   NOT NULL DEFAULT 'CHON_MOT'
                       CHECK (LoaiCauHoi IN ('CHON_MOT', 'CHON_NHIEU')),
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    ViTriHienThi       INT           NOT NULL DEFAULT 1 
);
GO

-- 14. Bang DapAnSkinQuiz (Cac lua chon tra loi cua moi cau hoi)
CREATE TABLE DapAnSkinQuiz (
    MaDapAn            INT IDENTITY(1,1) PRIMARY KEY,
    MaCauHoi           INT           NOT NULL,
    NoiDungDapAn       NVARCHAR(200) NOT NULL, 
    MaVanDeDaLienKet   INT           NULL,     
    GiaTriTag          VARCHAR(50)   NULL,    
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    ViTriHienThi       INT           NOT NULL DEFAULT 1,

    CONSTRAINT FK_DapAn_CauHoi  FOREIGN KEY (MaCauHoi)         REFERENCES CauHoiSkinQuiz(MaCauHoi) ON DELETE CASCADE,
    CONSTRAINT FK_DapAn_VanDeDa FOREIGN KEY (MaVanDeDaLienKet) REFERENCES VanDeDa(MaVanDeDa)
);
GO

-- 15. Bang KetQuaSkinQuiz (Luu lich su khach lam Quiz & Phac do duoc goi y)
CREATE TABLE KetQuaSkinQuiz (
    MaKetQua           INT IDENTITY(1,1) PRIMARY KEY,
    MaNguoiDung        INT           NULL, 
    SoDienThoai        VARCHAR(20)   NULL, 
    ChiTietTraLoiJson  NVARCHAR(MAX) NOT NULL, 
    MaPhacDoGoiY       INT           NULL, 
    LoiKhuyenAI        NVARCHAR(MAX) NULL, 
    NgayThucHien       DATETIME2     NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_KetQuaQuiz_NguoiDung FOREIGN KEY (MaNguoiDung)  REFERENCES NguoiDung(MaNguoiDung),
    CONSTRAINT FK_KetQuaQuiz_PhacDo    FOREIGN KEY (MaPhacDoGoiY) REFERENCES PhacDoChamSoc(MaPhacDo)
);
GO

-- 16. Bang BaiViet (Blog lam dep, cham soc da — dong thoi nap lam tri thuc RAG)
CREATE TABLE BaiViet (
    MaBaiViet          INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe             NVARCHAR(250) NOT NULL,
    DuongDanSlug       VARCHAR(260)  NOT NULL UNIQUE,
    ChuyenMuc          NVARCHAR(100) NOT NULL, 
    AnhBiaUrl          NVARCHAR(500) NULL,
    TomTat             NVARCHAR(500) NULL,
    NoiDung            NVARCHAR(MAX) NOT NULL,
    LuotXem            INT           NOT NULL DEFAULT 0,
    MaTacGia           INT           NULL,
    DaNapRAG           BIT           NOT NULL DEFAULT 0, 
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    ViTriHienThi       INT           NOT NULL DEFAULT 0,
    NgayDang           DATETIME2     NOT NULL DEFAULT GETDATE(),
    NgayCapNhat        DATETIME2     NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_BaiViet_NguoiDung FOREIGN KEY (MaTacGia) REFERENCES NguoiDung(MaNguoiDung)
);
GO

-- 17. Bang TaiLieuTriThucAI (Chinh sach shop, quy tac tuong ky hoat chat cho RAG)
CREATE TABLE TaiLieuTriThucAI (
    MaTaiLieu          INT IDENTITY(1,1) PRIMARY KEY,
    TieuDe             NVARCHAR(200) NOT NULL,
    LoaiTaiLieu        VARCHAR(50)   NOT NULL, 
    NoiDung            NVARCHAR(MAX) NOT NULL,
    DaNapRAG           BIT           NOT NULL DEFAULT 0,
    TrangThaiHienThi   BIT           NOT NULL DEFAULT 1,
    NgayCapNhat        DATETIME2     NOT NULL DEFAULT GETDATE()
);
GO
-- 18. Bang MaGiamGia (Voucher)
CREATE TABLE MaGiamGia (
    MaGiamGiaId        INT IDENTITY(1,1) PRIMARY KEY,
    MaCode             VARCHAR(50)    NOT NULL UNIQUE,
    LoaiGiam           VARCHAR(20)    NOT NULL CHECK (LoaiGiam IN ('PHAN_TRAM', 'TIEN_MAT')),
    GiaTriGiam         DECIMAL(12, 0) NOT NULL CHECK (GiaTriGiam > 0),
    DonToiThieu        DECIMAL(12, 0) NOT NULL DEFAULT 0,
    SoLuotToiDa        INT            NOT NULL DEFAULT 100,
    SoLuotDaDung       INT            NOT NULL DEFAULT 0,
    NgayHetHan         DATETIME2      NOT NULL,
    TrangThaiHienThi   BIT            NOT NULL DEFAULT 1 
);
GO

-- 19. Bang DonHang
CREATE TABLE DonHang (
    MaDonHang            INT IDENTITY(1,1) PRIMARY KEY,
    MaCodeDonHang        VARCHAR(30)    NOT NULL UNIQUE, 
    MaNguoiDung          INT            NOT NULL,
    MaGiamGiaId          INT            NULL,
    TongTienHang         DECIMAL(12, 0) NOT NULL CHECK (TongTienHang >= 0),
    TienGiamGia          DECIMAL(12, 0) NOT NULL DEFAULT 0 CHECK (TienGiamGia >= 0),
    ThanhTien            DECIMAL(12, 0) NOT NULL CHECK (ThanhTien >= 0),
    TrangThaiDonHang     VARCHAR(30)    NOT NULL DEFAULT 'CHO_XAC_NHAN'
                         CHECK (TrangThaiDonHang IN ('CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DANG_GIAO', 'HOAN_THANH', 'DA_HUY')),
    PhuongThucThanhToan  VARCHAR(30)    NOT NULL DEFAULT 'COD'
                         CHECK (PhuongThucThanhToan IN ('COD', 'CHUYEN_KHOAN')),
    TrangThaiThanhToan   VARCHAR(30)    NOT NULL DEFAULT 'CHUA_THANH_TOAN'
                         CHECK (TrangThaiThanhToan IN ('CHUA_THANH_TOAN', 'DA_THANH_TOAN')),
    TenNguoiNhan         NVARCHAR(100)  NOT NULL,
    SoDienThoaiNhan      VARCHAR(20)    NOT NULL,
    DiaChiGiaoHang       NVARCHAR(300)  NOT NULL,
    GhiChu               NVARCHAR(300)  NULL,
    NgayDatHang          DATETIME2      NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_DonHang_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung),
    CONSTRAINT FK_DonHang_MaGiamGia FOREIGN KEY (MaGiamGiaId) REFERENCES MaGiamGia(MaGiamGiaId)
);
GO

-- 20. Bang ChiTietDonHang
CREATE TABLE ChiTietDonHang (
    MaChiTiet          INT IDENTITY(1,1) PRIMARY KEY,
    MaDonHang          INT            NOT NULL,
    MaSanPham          INT            NOT NULL,
    SoLuong            INT            NOT NULL CHECK (SoLuong > 0),
    DonGiaLucMua       DECIMAL(12, 0) NOT NULL CHECK (DonGiaLucMua >= 0),

    CONSTRAINT FK_ChiTietDonHang_DonHang FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang) ON DELETE CASCADE,
    CONSTRAINT FK_ChiTietDonHang_SanPham FOREIGN KEY (MaSanPham) REFERENCES SanPham(MaSanPham)
);
GO

-- 21. Bang DanhGia (Danh gia & Binh luan san pham)
CREATE TABLE DanhGia (
    MaDanhGia          INT IDENTITY(1,1) PRIMARY KEY,
    MaSanPham          INT            NOT NULL,
    MaNguoiDung        INT            NOT NULL,
    SoSao              INT            NOT NULL CHECK (SoSao BETWEEN 1 AND 5),
    BinhLuan           NVARCHAR(1000) NULL,
    TrangThaiHienThi   BIT            NOT NULL DEFAULT 1, 
    NgayDanhGia        DATETIME2      NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_DanhGia_SanPham   FOREIGN KEY (MaSanPham)   REFERENCES SanPham(MaSanPham) ON DELETE CASCADE,
    CONSTRAINT FK_DanhGia_NguoiDung FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung)
);
GO

-- ============================================================
-- TAO INDEX TOI UU TOC DO TRUY VAN & SAP XEP HIEN THI
-- ============================================================
CREATE INDEX IX_SanPham_MaDanhMuc     ON SanPham(MaDanhMuc);
CREATE INDEX IX_SanPham_MaThuongHieu  ON SanPham(MaThuongHieu);
CREATE INDEX IX_SanPham_HienThi       ON SanPham(TrangThaiHienThi, ViTriHienThi);
CREATE INDEX IX_BaiViet_HienThi       ON BaiViet(TrangThaiHienThi, ViTriHienThi);
CREATE INDEX IX_DonHang_MaNguoiDung   ON DonHang(MaNguoiDung);
CREATE INDEX IX_DanhGia_MaSanPham     ON DanhGia(MaSanPham);
GO