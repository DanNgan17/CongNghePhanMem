CREATE DATABASE QLBanGiay

USE QLBanGiay
GO
-- Bảng Vai Trò (phân quyền người dùng)
CREATE TABLE VaiTro 
(
    MaVaiTro INT PRIMARY KEY IDENTITY(1,1),
    TenVaiTro NVARCHAR(50) NOT NULL UNIQUE -- KhachHang / NhanVienBanHang / QuanTri
)
GO
-- Bảng Người Dùng
CREATE TABLE NguoiDung (
    MaNguoiDung INT PRIMARY KEY IDENTITY(1,1),
    TenDangNhap VARCHAR(100) NOT NULL UNIQUE,
    Email VARCHAR(100) NOT NULL UNIQUE,
    MatKhau VARCHAR(100) NOT NULL,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE,
    GioiTinh NVARCHAR(8),
    DienThoai VARCHAR(15),
    DiaChi NVARCHAR(255),
    MaVaiTro INT NOT NULL FOREIGN KEY REFERENCES VaiTro(MaVaiTro),
    NgayTao DATETIME DEFAULT GETDATE()
)
GO




--  Danh Mục Giày
CREATE TABLE DanhMuc (
    MaDanhMuc INT PRIMARY KEY IDENTITY(1,1),
    TenDanhMuc NVARCHAR(255) NOT NULL
)
GO

--Thương Hiệu
CREATE TABLE ThuongHieu (
    MaThuongHieu INT PRIMARY KEY IDENTITY(1,1),
    TenThuongHieu NVARCHAR(255) NOT NULL,
    QuocGia NVARCHAR(100),
    MoTa NVARCHAR(1000)
)
GO

-- Sản Phẩm
CREATE TABLE SanPham (
    MaSanPham INT PRIMARY KEY IDENTITY(1,1),
    TenSanPham NVARCHAR(255) NOT NULL,
	DonGia DECIMAL(12,0) NOT NULL CHECK (DonGia >= 0),
    MoTa NVARCHAR(1000),
    MaDanhMuc INT NOT NULL FOREIGN KEY REFERENCES DanhMuc(MaDanhMuc),
    MaThuongHieu INT NOT NULL FOREIGN KEY REFERENCES ThuongHieu(MaThuongHieu),
    NgayTao DATETIME DEFAULT GETDATE()
)
GO


CREATE TABLE AnhSanPham (
	MaHinhAnh INT PRIMARY KEY IDENTITY(1,1),
	HinhAnh NVARCHAR(500),
	MacDinh BIT,
	MaSanPham INT NOT NULL FOREIGN KEY REFERENCES SanPham(MaSanPham)
)
-- Kích Cỡ
CREATE TABLE KichCo (
    MaKichCo INT PRIMARY KEY IDENTITY(1,1),
    KichCo VARCHAR(10) NOT NULL UNIQUE
)
GO
CREATE TABLE MauSac(
	MaMau INT PRIMARY KEY IDENTITY(1,1),
	TenMau NVARCHAR(20) NOT NULL UNIQUE,
)

--  Biến Thể Sản Phẩm (Sản phẩm + kích cỡ + Màu sắc)
CREATE TABLE BienTheSanPham (
	MaBienTheSP INT  PRIMARY KEY IDENTITY(1,1),
    MaSanPham INT NOT NULL,
    MaKichCo INT NOT NULL,
	MaMau INT NOT NULL,
    SoLuongTon INT NOT NULL CHECK (SoLuongTon >= 0),
    FOREIGN KEY (MaSanPham) REFERENCES SanPham(MaSanPham),
    FOREIGN KEY (MaKichCo) REFERENCES KichCo(MaKichCo),
	FOREIGN KEY (MaMau) REFERENCES MauSac(MaMau),
	CONSTRAINT UQ_BienThe_SanPham_KichCo_Mau UNIQUE (MaSanPham, MaKichCo, MaMau)
)
GO

--  Giỏ Hàng
CREATE TABLE GioHang (
    MaGioHang INT PRIMARY KEY IDENTITY(1,1),
    MaNguoiDung INT NOT NULL FOREIGN KEY REFERENCES NguoiDung(MaNguoiDung)
)
GO

--  Chi Tiết Sản phẩm trong Giỏ Hàng
CREATE TABLE ChiTietGioHang (
    MaGioHang INT NOT NULL,
    MaBienTheSP INT NOT NULL,
    SoLuong INT NOT NULL CHECK (SoLuong > 0),
    PRIMARY KEY (MaGioHang, MaBienTheSP),
    FOREIGN KEY (MaGioHang) REFERENCES GioHang(MaGioHang),
    FOREIGN KEY (MaBienTheSP) REFERENCES BienTheSanPham(MaBienTheSP)
)
GO

--  Đơn Hàng
CREATE TABLE DonHang (
    MaDonHang INT PRIMARY KEY IDENTITY(1,1),
    MaNguoiDung INT NOT NULL FOREIGN KEY REFERENCES NguoiDung(MaNguoiDung),
	TenNguoiNhan NVARCHAR(255) NOT NULL,
	DienThoai VARCHAR(15),
    DiaChi NVARCHAR(255) NOT NULL,
	GhiChu NVARCHAR(500),
    TongTien DECIMAL(18,0) NOT NULL CHECK (TongTien >= 0),
    TrangThai NVARCHAR(50) NOT NULL,
	NgayDatHang DATETIME DEFAULT GETDATE(),
    NgayGiaoHang DATETIME NULL
)
GO

--  Chi Tiết Đơn Hàng
CREATE TABLE ChiTietDonHang (
    MaDonHang INT NOT NULL,
    MaBienTheSP INT NOT NULL,
    SoLuong INT NOT NULL CHECK (SoLuong > 0),
    DonGia DECIMAL(12,0) NOT NULL CHECK (DonGia >= 0),
	ThanhTien DECIMAL (18,0) NOT NULL CHECK (ThanhTien >= 0),
    PRIMARY KEY (MaDonHang, MaBienTheSP),
    FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang),
    FOREIGN KEY (MaBienTheSP) REFERENCES BienTheSanPham(MaBienTheSP)
)
GO

--  Đánh Giá Sản Phẩm
CREATE TABLE DanhGia (
    MaDanhGia INT PRIMARY KEY IDENTITY(1,1),
    MaDonHang INT NOT NULL,
    MaBienTheSP INT NOT NULL,
    MaNguoiDung INT NOT NULL FOREIGN KEY REFERENCES NguoiDung(MaNguoiDung),
    DiemSo INT NOT NULL CHECK (DiemSo BETWEEN 1 AND 5),
    NhanXet NVARCHAR(MAX),
    NgayDanhGia DATETIME DEFAULT GETDATE(),
    UNIQUE (MaDonHang, MaBienTheSP),
    FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang) ON DELETE CASCADE,
    FOREIGN KEY (MaBienTheSP) REFERENCES BienTheSanPham(MaBienTheSP),
    FOREIGN KEY (MaDonHang, MaBienTheSP) REFERENCES ChiTietDonHang(MaDonHang, MaBienTheSP) ON DELETE CASCADE
)
GO

CREATE TABLE GiamGia (
    MaGiamGia INT PRIMARY KEY IDENTITY(1,1),
    MaSanPham INT NULL FOREIGN KEY REFERENCES SanPham(MaSanPham) ON DELETE CASCADE,
    PhanTramGiam DECIMAL(5,2) CHECK (PhanTramGiam BETWEEN 0 AND 100),
    NgayBatDau DATE NOT NULL,
    NgayKetThuc DATE NOT NULL,
    MoTa NVARCHAR(500)
)
GO

--  Khiếu Nại & Hỗ Trợ
CREATE TABLE KhieuNai (
    MaKhieuNai INT PRIMARY KEY IDENTITY(1,1),
    MaNguoiDung INT NOT NULL FOREIGN KEY REFERENCES NguoiDung(MaNguoiDung),
	MaDonHang INT NULL,
	MaBienTheSP INT NULL,
    TieuDe NVARCHAR(255),
    NoiDung NVARCHAR(MAX),
    TrangThai NVARCHAR(50) DEFAULT N'Chờ xử lý',
    NgayTao DATETIME DEFAULT GETDATE(),
	FOREIGN KEY (MaDonHang) REFERENCES DonHang(MaDonHang),
	FOREIGN KEY (MaDonHang, MaBienTheSP) REFERENCES ChiTietDonHang(MaDonHang, MaBienTheSP)
)
GO

CREATE TABLE PhanHoiKhieuNai (
    MaPhanHoi INT PRIMARY KEY IDENTITY(1,1),
    MaKhieuNai INT NOT NULL FOREIGN KEY REFERENCES KhieuNai(MaKhieuNai),
    MaNguoiTraLoi INT NOT NULL FOREIGN KEY REFERENCES NguoiDung(MaNguoiDung),
    NoiDung NVARCHAR(MAX),
    NgayPhanHoi DATETIME DEFAULT GETDATE()
)
GO


-----TRUY VẤN
--Liệt kê danh sách người dùng đã từng mua hàng
SELECT DISTINCT kh.MaNguoiDung, kh.HoTen, kh.Email, kh.DienThoai, kh.DiaChi
FROM NguoiDung kh, DonHang dh
WHERE kh.MaNguoiDung = dh.MaNguoiDung
    AND dh.TrangThai IN (N'Đã giao', N'Đang giao hàng')

Select * from DonHang
--Thống kê tổng doanh thu theo thương hiệu
SELECT th.TenThuongHieu, SUM(ct.ThanhTien) AS TongDoanhThu
FROM ChiTietDonHang ct, BienTheSanPham bts, SanPham sp, ThuongHieu th, DonHang dh
WHERE ct.MaBienTheSP = bts.MaBienTheSP       
    AND sp.MaSanPham = bts.MaSanPham         
    AND sp.MaThuongHieu = th.MaThuongHieu      
    AND ct.MaDonHang = dh.MaDonHang          
    AND dh.TrangThai = N'Đã giao'
GROUP BY th.TenThuongHieu
ORDER BY TongDoanhThu DESC;

--Liệt kê top 5 sản phẩm bán chạy nhất
SELECT TOP 5 sp.TenSanPham, SUM(ct.SoLuong) AS TongSoLuongBan
FROM ChiTietDonHang ct, BienTheSanPham bts, SanPham sp, DonHang dh
WHERE ct.MaBienTheSP = bts.MaBienTheSP  
    AND bts.MaSanPham = sp.MaSanPham      
    AND ct.MaDonHang = dh.MaDonHang      
    AND dh.TrangThai = N'Đã giao'
GROUP BY sp.TenSanPham
ORDER BY TongSoLuongBan DESC;

--Thống kê doanh thu theo tháng trong năm 2025
SELECT MONTH(NgayDatHang) AS Thang, SUM(TongTien) AS TongDoanhThu
FROM DonHang
WHERE YEAR(NgayDatHang) = 2025 AND TrangThai = N'Đã giao'
GROUP BY MONTH(NgayDatHang)
ORDER BY Thang;

Select * from DonHang



-- PROCEDURE
-- 1. SP_DatHangTuGioHang (Chuyển giỏ hàng thành đơn hàng) 
CREATE PROCEDURE SP_DatHangTuGioHang
    @MaNguoiDung INT,
    @TenNguoiNhan NVARCHAR(255),
    @DienThoai VARCHAR(15),
    @DiaChi NVARCHAR(255),
    @GhiChu NVARCHAR(500)
AS
BEGIN
    -- Bắt đầu giao dịch để đảm bảo toàn vẹn dữ liệu
    BEGIN TRANSACTION;
    BEGIN TRY
        -- 1. Lấy Mã giỏ hàng của người dùng
        DECLARE @MaGioHang INT;
        SELECT @MaGioHang = MaGioHang 
        FROM GioHang 
        WHERE MaNguoiDung = @MaNguoiDung;

        -- Kiểm tra giỏ hàng có trống không
        IF NOT EXISTS (SELECT * FROM ChiTietGioHang WHERE MaGioHang = @MaGioHang)
        BEGIN
            PRINT N'Giỏ hàng trống!';
            ROLLBACK TRANSACTION;
            RETURN;
        END

        -- 2. Tạo Đơn hàng mới (Ban đầu Tổng tiền = 0, sẽ cập nhật sau)
        INSERT INTO DonHang (MaNguoiDung, TenNguoiNhan, DienThoai, DiaChi, GhiChu, TongTien, TrangThai)
        VALUES (@MaNguoiDung, @TenNguoiNhan, @DienThoai, @DiaChi, @GhiChu, 0, N'Chờ xác nhận');

        -- Lấy mã đơn hàng vừa tạo
        DECLARE @MaDonHang INT;
        SET @MaDonHang = SCOPE_IDENTITY();

        -- 3. Thêm dữ liệu vào ChiTietDonHang từ ChiTietGioHang
        -- Kết bảng bằng WHERE: Lấy giá từ bảng SanPham thông qua BienTheSanPham
        INSERT INTO ChiTietDonHang (MaDonHang, MaBienTheSP, SoLuong, DonGia, ThanhTien)
        SELECT 
            @MaDonHang, 
            CT.MaBienTheSP, 
            CT.SoLuong, 
            SP.DonGia, 
            (CT.SoLuong * SP.DonGia)
        FROM ChiTietGioHang CT, BienTheSanPham BT, SanPham SP
        WHERE CT.MaGioHang = @MaGioHang
          AND CT.MaBienTheSP = BT.MaBienTheSP
          AND BT.MaSanPham = SP.MaSanPham;

        -- 4. Cập nhật Tổng tiền cho Đơn hàng
        DECLARE @TongTien DECIMAL(18,0);
        SELECT @TongTien = SUM(ThanhTien) 
        FROM ChiTietDonHang 
        WHERE MaDonHang = @MaDonHang;

        UPDATE DonHang SET TongTien = @TongTien WHERE MaDonHang = @MaDonHang;

        -- 5. Xóa sạch giỏ hàng sau khi đặt
        DELETE FROM ChiTietGioHang WHERE MaGioHang = @MaGioHang;

        -- Hoàn tất
        COMMIT TRANSACTION;
        PRINT N'Đặt hàng thành công!';
    END TRY
    BEGIN CATCH
        -- Nếu có lỗi thì hoàn tác
        ROLLBACK TRANSACTION;
        PRINT N'Lỗi đặt hàng: ' + ERROR_MESSAGE();
    END CATCH
END
GO

SELECT * FROM ChiTietGioHang WHERE MaGioHang = 3; -- Hoặc ID thật của bạn

SELECT * FROM DonHang ORDER BY MaDonHang DESC;

--2. SP_ThemSanPhamVaoGio (Thêm vào giỏ)
CREATE PROCEDURE SP_ThemSanPhamVaoGio
    @MaNguoiDung INT,
    @MaBienTheSP INT,
    @SoLuongThem INT
AS
BEGIN
    DECLARE @MaGioHang INT;

    -- 1. Tìm hoặc tạo giỏ hàng cho người dùng
    SELECT @MaGioHang = MaGioHang FROM GioHang WHERE MaNguoiDung = @MaNguoiDung;
    
    IF @MaGioHang IS NULL
    BEGIN
        INSERT INTO GioHang (MaNguoiDung) VALUES (@MaNguoiDung);
        SET @MaGioHang = SCOPE_IDENTITY();
    END

    -- 2. Kiểm tra sản phẩm đã có trong giỏ chưa
    IF EXISTS (SELECT * FROM ChiTietGioHang WHERE MaGioHang = @MaGioHang AND MaBienTheSP = @MaBienTheSP)
    BEGIN
        -- Nếu có rồi -> Cập nhật số lượng (Cộng dồn)
        UPDATE ChiTietGioHang
        SET SoLuong = SoLuong + @SoLuongThem
        WHERE MaGioHang = @MaGioHang AND MaBienTheSP = @MaBienTheSP;
    END
    ELSE
    BEGIN
        -- Nếu chưa có -> Thêm mới
        INSERT INTO ChiTietGioHang (MaGioHang, MaBienTheSP, SoLuong)
        VALUES (@MaGioHang, @MaBienTheSP, @SoLuongThem);
    END
    
    PRINT N'Đã thêm sản phẩm vào giỏ!';
END
GO

--3. SP_BaoCaoDoanhThuTheoThang: Thống kê tổng tiền bán được trong tháng chỉ tính các đơn "Đã giao".
CREATE PROCEDURE SP_BaoCaoDoanhThuTheoThang
    @Thang INT,
    @Nam INT
AS
BEGIN
    SELECT 
        @Thang AS Thang,
        @Nam AS Nam,
        COUNT(MaDonHang) AS SoLuongDonHang,
        ISNULL(SUM(TongTien), 0) AS TongDoanhThu
    FROM DonHang
    WHERE MONTH(NgayGiaoHang) = @Thang 
      AND YEAR(NgayGiaoHang) = @Nam
      AND TrangThai = N'Đã giao'; -- Chỉ tính đơn thành công
END
GO

--FUNCTION
--1. FUNC_TinhGiaSauGiam (Tính giá khuyến mãi)
CREATE FUNCTION FUNC_TinhGiaSauGiam (@MaSanPham INT)
RETURNS DECIMAL(18,0)
AS
BEGIN
    DECLARE @GiaGoc DECIMAL(18,0);
    DECLARE @PhanTramGiam DECIMAL(5,2);
    DECLARE @GiaSauGiam DECIMAL(18,0);

    -- Lấy giá gốc
    SELECT @GiaGoc = DonGia FROM SanPham WHERE MaSanPham = @MaSanPham;

    -- Lấy % giảm giá nếu ngày hiện tại nằm trong thời gian khuyến mãi
    -- Dùng ISNULL để nếu không có giảm giá thì mặc định là 0
    SELECT @PhanTramGiam = ISNULL(PhanTramGiam, 0)
    FROM GiamGia
    WHERE MaSanPham = @MaSanPham
      AND GETDATE() >= NgayBatDau 
      AND GETDATE() <= NgayKetThuc;

    -- Nếu không tìm thấy đợt giảm giá nào (biến vẫn null)
    IF @PhanTramGiam IS NULL SET @PhanTramGiam = 0;

    -- Tính giá: Giá gốc - (Giá gốc * % / 100)
    SET @GiaSauGiam = @GiaGoc * (1 - @PhanTramGiam / 100.0);

    RETURN @GiaSauGiam;
END
GO

--2. FUNC_XepHangThanhVien: Tính tổng tiền chi tiêu để xếp hạng: Đồng, Bạc, Vàng.
CREATE FUNCTION FUNC_XepHangThanhVien (@MaNguoiDung INT)
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @TongTienDaMua DECIMAL(18,0);
    DECLARE @HangThanhVien NVARCHAR(50);

    -- Tính tổng tiền các đơn đã giao
    SELECT @TongTienDaMua = SUM(TongTien)
    FROM DonHang
    WHERE MaNguoiDung = @MaNguoiDung AND TrangThai = N'Đã giao';

    IF @TongTienDaMua IS NULL SET @TongTienDaMua = 0;

    -- Phân loại
    IF @TongTienDaMua < 2000000
        SET @HangThanhVien = N'Thành viên Mới';
    ELSE IF @TongTienDaMua < 10000000
        SET @HangThanhVien = N'Thành viên Bạc';
    ELSE IF @TongTienDaMua < 30000000
        SET @HangThanhVien = N'Thành viên Vàng';
    ELSE
        SET @HangThanhVien = N'Thành viên Kim Cương';

    RETURN @HangThanhVien;
END
GO

--3. FUNC_KiemTraKhaDung (Kiểm tra còn hàng)
CREATE FUNCTION FUNC_KiemTraKhaDung (@MaSanPham INT)
RETURNS NVARCHAR(50)
AS
BEGIN
    DECLARE @TongTon INT;
    DECLARE @TrangThai NVARCHAR(50);

    -- Tính tổng tồn kho của sản phẩm đó trong bảng BienTheSanPham
    SELECT @TongTon = SUM(SoLuongTon)
    FROM BienTheSanPham
    WHERE MaSanPham = @MaSanPham;

    IF @TongTon IS NULL SET @TongTon = 0;

    IF @TongTon = 0
        SET @TrangThai = N'Hết hàng';
    ELSE IF @TongTon < 10
        SET @TrangThai = N'Sắp hết hàng';
    ELSE
        SET @TrangThai = N'Còn hàng';

    RETURN @TrangThai;
END
GO

--TRIGGER
--1. TRG_CapNhatTongTienDonHang: Khi thêm/sửa/xóa chi tiết đơn hàng, tự động tính lại tổng tiền ở bảng Đơn Hàng.
CREATE TRIGGER TRG_CapNhatTongTienDonHang
ON ChiTietDonHang
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    -- Cập nhật lại tổng tiền cho những đơn hàng bị ảnh hưởng
    -- Logic: Tính tổng ThanhTien trong ChiTietDonHang và gán vào DonHang.TongTien
    
    -- Trường hợp Insert/Update: Lấy mã từ bảng ảo INSERTED
    UPDATE DonHang
    SET TongTien = (
        SELECT SUM(ThanhTien) 
        FROM ChiTietDonHang 
        WHERE MaDonHang = DonHang.MaDonHang
    )
    WHERE MaDonHang IN (SELECT DISTINCT MaDonHang FROM INSERTED);

    -- Trường hợp Delete: Lấy mã từ bảng ảo DELETED
    UPDATE DonHang
    SET TongTien = ISNULL((
        SELECT SUM(ThanhTien) 
        FROM ChiTietDonHang 
        WHERE MaDonHang = DonHang.MaDonHang
    ), 0)
    WHERE MaDonHang IN (SELECT DISTINCT MaDonHang FROM DELETED);
END
GO

--2. TRG_TuDongTruTonKho: Khi trạng thái đơn hàng chuyển sang 'Đang giao', tự động trừ số lượng tồn kho.
CREATE TRIGGER TRG_TuDongTruTonKho
ON DonHang
AFTER UPDATE
AS
BEGIN
    DECLARE @MaDonHang INT;
    DECLARE @TrangThaiMoi NVARCHAR(50);
    DECLARE @TrangThaiCu NVARCHAR(50);

    -- Lấy thông tin từ bảng ảo
    SELECT @MaDonHang = MaDonHang, @TrangThaiMoi = TrangThai FROM INSERTED;
    SELECT @TrangThaiCu = TrangThai FROM DELETED;

    -- Chỉ xử lý khi trạng thái chuyển từ cái khác sang 'Đang giao'
    IF @TrangThaiMoi = N'Đang giao' AND @TrangThaiCu != N'Đang giao'
    BEGIN
        -- Khai báo các biến để duyệt qua từng món hàng trong chi tiết
        DECLARE @MaBienThe INT;
        DECLARE @SoLuongMua INT;

        -- Sử dụng CURSOR (Con trỏ) để duyệt từng sản phẩm trong đơn hàng đó
        DECLARE Cur_ChiTiet CURSOR FOR
        SELECT MaBienTheSP, SoLuong
        FROM ChiTietDonHang
        WHERE MaDonHang = @MaDonHang;

        OPEN Cur_ChiTiet;
        FETCH NEXT FROM Cur_ChiTiet INTO @MaBienThe, @SoLuongMua;

        WHILE @@FETCH_STATUS = 0
        BEGIN
            -- Trừ tồn kho cho từng biến thể
            UPDATE BienTheSanPham
            SET SoLuongTon = SoLuongTon - @SoLuongMua
            WHERE MaBienTheSP = @MaBienThe;

            FETCH NEXT FROM Cur_ChiTiet INTO @MaBienThe, @SoLuongMua;
        END

        CLOSE Cur_ChiTiet;
        DEALLOCATE Cur_ChiTiet;
    END
END
GO

--3. TRG_RangBuocDanhGia: Chặn không cho đánh giá nếu đơn hàng chưa có trạng thái 'Đã giao'.
CREATE TRIGGER TRG_RangBuocDanhGia
ON DanhGia
AFTER INSERT
AS
BEGIN
    -- Kiểm tra xem có dòng nào vừa thêm vào mà trạng thái đơn hàng KHÔNG PHẢI 'Đã giao' không
    -- Kết bảng DanhGia (vừa thêm - bảng INSERTED) với DonHang bằng WHERE
    IF EXISTS (
        SELECT * FROM INSERTED I, DonHang D
        WHERE I.MaDonHang = D.MaDonHang
          AND D.TrangThai != N'Đã giao'
    )
    BEGIN
        PRINT N'Lỗi: Chỉ được đánh giá các đơn hàng đã giao thành công!';
        ROLLBACK TRANSACTION; -- Hủy bỏ thao tác thêm đánh giá
    END
END
GO

--CURSOR
--1. CUR_CanhBaoTonKho: Nếu món nào có số lượng tồn < 10 thì in ra cảnh báo
DECLARE @TenSP NVARCHAR(255);
DECLARE @Size VARCHAR(10);
DECLARE @Mau NVARCHAR(20);
DECLARE @SLTon INT;

-- Khai báo Cursor
DECLARE Cur_CanhBao CURSOR FOR
SELECT 
    SP.TenSanPham, 
    KC.KichCo, 
    MS.TenMau, 
    BT.SoLuongTon
FROM BienTheSanPham BT, SanPham SP, KichCo KC, MauSac MS
WHERE BT.MaSanPham = SP.MaSanPham
  AND BT.MaKichCo = KC.MaKichCo
  AND BT.MaMau = MS.MaMau
  AND BT.SoLuongTon < 20; -- Lọc các món còn ít hơn 20

-- Mở Cursor
OPEN Cur_CanhBao;

-- Đọc dòng đầu tiên
FETCH NEXT FROM Cur_CanhBao INTO @TenSP, @Size, @Mau, @SLTon;

PRINT N'DANH SÁCH CẦN NHẬP HÀNG GẤP';

-- Vòng lặp
WHILE @@FETCH_STATUS = 0
BEGIN
    -- In ra thông báo
    PRINT N'SP: ' + @TenSP + N' | Size: ' + @Size + N' | Màu: ' + @Mau + N' | Còn: ' + CAST(@SLTon AS NVARCHAR);
    
    -- Đọc dòng tiếp theo
    FETCH NEXT FROM Cur_CanhBao INTO @TenSP, @Size, @Mau, @SLTon;
END

-- Đóng và giải phóng
CLOSE Cur_CanhBao;
DEALLOCATE Cur_CanhBao;
GO

EXEC sp_addlogin 'admin', '123456';
EXEC sp_addlogin 'nvbanhang1', '123456';
EXEC sp_addlogin 'khachhang1', '123456';
EXEC sp_addlogin 'khachhang2', '123456';

USE QLBanGiay;

EXEC sp_adduser 'admin', 'user_admin';
EXEC sp_adduser 'nvbanhang1', 'user_nvbanhang1';
EXEC sp_adduser 'khachhang1', 'user_khach1';
EXEC sp_adduser 'khachhang2', 'user_khach2';

EXEC sp_addrole 'KhachHang';
EXEC sp_addrole 'NhanVienBanHang';
EXEC sp_addrole 'QuanTri';

--Quyền cho Khách hàng
GRANT SELECT ON SanPham TO KhachHang;
GRANT SELECT ON BienTheSanPham TO KhachHang;
GRANT SELECT ON AnhSanPham TO KhachHang;

GRANT SELECT, INSERT, UPDATE, DELETE ON GioHang TO KhachHang;
GRANT SELECT, INSERT, UPDATE, DELETE ON ChiTietGioHang TO KhachHang;

GRANT SELECT, INSERT ON DonHang TO KhachHang;
GRANT SELECT, INSERT ON ChiTietDonHang TO KhachHang;

GRANT SELECT, INSERT ON KhieuNai TO KhachHang;
GRANT SELECT, INSERT ON DanhGia TO KhachHang;

--Quyền cho Nhân viên bán hàng
GRANT SELECT, INSERT, UPDATE ON SanPham TO NhanVienBanHang;
GRANT SELECT, INSERT, UPDATE ON BienTheSanPham TO NhanVienBanHang;

GRANT SELECT, UPDATE ON DonHang TO NhanVienBanHang;

GRANT SELECT, INSERT, UPDATE ON KhieuNai TO NhanVienBanHang;

--Quyền cho Quản trị (Admin)
GRANT SELECT, INSERT, UPDATE, DELETE ON SanPham TO QuanTri;
GRANT SELECT, INSERT, UPDATE, DELETE ON BienTheSanPham TO QuanTri;
GRANT SELECT, INSERT, UPDATE, DELETE ON DanhMuc TO QuanTri;
GRANT SELECT, INSERT, UPDATE, DELETE ON ThuongHieu TO QuanTri;
GRANT SELECT, INSERT, UPDATE, DELETE ON GiamGia TO QuanTri;

GRANT SELECT, INSERT, UPDATE, DELETE ON DonHang TO QuanTri;
GRANT SELECT, INSERT, UPDATE, DELETE ON ChiTietDonHang TO QuanTri;

GRANT SELECT, INSERT, UPDATE, DELETE ON NguoiDung TO QuanTri;
GRANT SELECT, INSERT, UPDATE, DELETE ON KhieuNai TO QuanTri;
GRANT SELECT, INSERT, UPDATE, DELETE ON PhanHoiKhieuNai TO QuanTri;

--Gán User vào Role (cấp quyền)
EXEC sp_addrolemember 'QuanTri', 'user_admin';
EXEC sp_addrolemember 'NhanVienBanHang', 'user_nvbanhang1';
EXEC sp_addrolemember 'KhachHang', 'user_khach1';
EXEC sp_addrolemember 'KhachHang', 'user_khach2';

--TRANSACTION
--1. TRANS_HuyDonHang (Xử lý hủy đơn): Khi hủy đơn: cập nhật trạng thái, hoàn lại số lượng tồn kho (nếu đã lỡ trừ).
CREATE PROCEDURE SP_HuyDonHang
    @MaDonHang INT,
    @LyDoHuy NVARCHAR(255)
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
        -- 1. Kiểm tra trạng thái đơn hàng
        DECLARE @TrangThaiHienTai NVARCHAR(50);
        SELECT @TrangThaiHienTai = TrangThai FROM DonHang WHERE MaDonHang = @MaDonHang;

        IF @TrangThaiHienTai = N'Đã giao'
        BEGIN
            PRINT N'Không thể hủy đơn hàng đã giao thành công!';
            ROLLBACK TRANSACTION;
            RETURN;
        END

        -- 2. Cập nhật trạng thái đơn hàng thành 'Đã hủy' và ghi chú
        UPDATE DonHang 
        SET TrangThai = N'Đã hủy', 
            GhiChu = ISNULL(GhiChu, '') + N' | Lý do hủy: ' + @LyDoHuy
        WHERE MaDonHang = @MaDonHang;

        -- 3. Nếu đơn hàng đang ở trạng thái 'Đang giao' thì hàng đã bị trừ kho
        -- Nên cần cộng lại số lượng tồn kho (Hoàn kho)
        IF @TrangThaiHienTai = N'Đang giao'
        BEGIN
            DECLARE @MaBienThe INT;
            DECLARE @SoLuongMua INT;

            -- Dùng Cursor duyệt chi tiết đơn để cộng lại kho
            DECLARE Cur_HoanKho CURSOR FOR
            SELECT MaBienTheSP, SoLuong
            FROM ChiTietDonHang
            WHERE MaDonHang = @MaDonHang;

            OPEN Cur_HoanKho;
            FETCH NEXT FROM Cur_HoanKho INTO @MaBienThe, @SoLuongMua;

            WHILE @@FETCH_STATUS = 0
            BEGIN
                UPDATE BienTheSanPham
                SET SoLuongTon = SoLuongTon + @SoLuongMua
                WHERE MaBienTheSP = @MaBienThe;

                FETCH NEXT FROM Cur_HoanKho INTO @MaBienThe, @SoLuongMua;
            END

            CLOSE Cur_HoanKho;
            DEALLOCATE Cur_HoanKho;
        END

        COMMIT TRANSACTION;
        PRINT N'Đã hủy đơn hàng thành công!';
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT N'Lỗi khi hủy đơn: ' + ERROR_MESSAGE();
    END CATCH
END
GO

--2. TRAN_DangNhap (Transaction xử lý đăng nhập)
CREATE PROCEDURE SP_DangNhap
    @TenDangNhap VARCHAR(100),
    @MatKhau VARCHAR(100)
AS
BEGIN
    -- Bắt đầu giao dịch
    BEGIN TRANSACTION;
    BEGIN TRY
        -- 1. Kiểm tra xem có tài khoản nào khớp Username và Password không
        IF EXISTS (SELECT * FROM NguoiDung WHERE TenDangNhap = @TenDangNhap AND MatKhau = @MatKhau)
        BEGIN
            -- 2. Nếu tồn tại, trả về thông tin chi tiết (Kèm tên vai trò)
            -- Sử dụng WHERE để nối bảng NguoiDung và VaiTro thay vì JOIN
            SELECT 
                ND.MaNguoiDung,
                ND.HoTen,
                ND.Email,
                ND.DienThoai,
                ND.DiaChi,
                VT.TenVaiTro -- Lấy tên vai trò để phân quyền trên ứng dụng
            FROM NguoiDung ND, VaiTro VT
            WHERE ND.TenDangNhap = @TenDangNhap 
              AND ND.MatKhau = @MatKhau
              AND ND.MaVaiTro = VT.MaVaiTro; -- Điều kiện kết bảng

            -- Xác nhận giao dịch thành công
            COMMIT TRANSACTION;
            PRINT N'Đăng nhập thành công!';
        END
        ELSE
        BEGIN
            -- Nếu không tìm thấy, báo lỗi và hủy giao dịch
            PRINT N'Đăng nhập thất bại! Sai tên đăng nhập hoặc mật khẩu.';
            ROLLBACK TRANSACTION;
        END
    END TRY
    BEGIN CATCH
        -- Xử lý lỗi hệ thống nếu có
        ROLLBACK TRANSACTION;
        PRINT N'Lỗi hệ thống: ' + ERROR_MESSAGE();
    END CATCH
END
GO

--3. TRAN_DangKyThanhVienMoi: Khi khách hàng đăng ký tài khoản mới, hệ thống bắt buộc phải tạo ngay cho họ một GioHang rỗng để họ có thể mua sắm ngay lập tức
CREATE PROCEDURE SP_DangKyThanhVienMoi
    @TenDangNhap VARCHAR(100),
    @MatKhau VARCHAR(100),
    @HoTen NVARCHAR(100),
    @Email VARCHAR(100)
AS
BEGIN
    BEGIN TRANSACTION;
    BEGIN TRY
        -- 1. Kiểm tra tên đăng nhập trùng
        IF EXISTS (SELECT * FROM NguoiDung WHERE TenDangNhap = @TenDangNhap)
        BEGIN
            PRINT N'Tên đăng nhập đã tồn tại!';
            ROLLBACK TRANSACTION;
            RETURN;
        END

        -- 2. Thêm người dùng mới (Mặc định MaVaiTro = 1 là Khách hàng)
        INSERT INTO NguoiDung (TenDangNhap, MatKhau, HoTen, Email, MaVaiTro)
        VALUES (@TenDangNhap, @MatKhau, @HoTen, @Email, 1);

        -- Lấy MaNguoiDung vừa tạo
        DECLARE @MaNguoiDungMoi INT;
        SET @MaNguoiDungMoi = SCOPE_IDENTITY();

        -- 3. Tạo ngay giỏ hàng cho người dùng này
        INSERT INTO GioHang (MaNguoiDung) VALUES (@MaNguoiDungMoi);

        COMMIT TRANSACTION;
        PRINT N'Đăng ký thành công! Đã tạo giỏ hàng.';
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        PRINT N'Lỗi đăng ký: ' + ERROR_MESSAGE();
    END CATCH
END
GO

-- FULL backup
BACKUP DATABASE QLBanGiay
TO DISK = 'D:\HQTCSDL\Nhom04_Website_QLBanGiay_DATABASE\QLBanGiay_FULL.bak'
WITH INIT

-- DIFFERENTIAL backup
BACKUP DATABASE QLBanGiay
TO DISK = 'D:\HQTCSDL\Nhom04_Website_QLBanGiay_DATABASE\QLBanGiay_DIFF.bak'
WITH INIT, DIFFERENTIAL

-- LOG backup
BACKUP LOG QLBanGiay
TO DISK = 'D:\HQTCSDL\Nhom04_Website_QLBanGiay_DATABASE\QLBanGiay_LOG.trn'
WITH INIT



-- Tạm thời cho phép chỉ 1 người dùng và ngắt kết nối đang mở
ALTER DATABASE QLBanGiay SET SINGLE_USER WITH ROLLBACK IMMEDIATE
GO

-- Bắt đầu restore
RESTORE DATABASE QLBanGiay
FROM DISK = 'D:\HQTCSDL\Nhom04_Website_QLBanGiay_DATABASE\QLBanGiay_FULL.bak'
WITH REPLACE, NORECOVERY
GO


RESTORE DATABASE QLBanGiay
FROM DISK = 'D:\HQTCSDL\Nhom04_Website_QLBanGiay_DATABASE\QLBanGiay_DIFF.bak'
WITH NORECOVERY

RESTORE LOG QLBanGiay
FROM DISK = 'D:\HQTCSDL\Nhom04_Website_QLBanGiay_DATABASE\QLBanGiay_LOG.trn'
WITH RECOVERY


--THỰC HIỆN 2 GIAO TÁC CẬP NHẬT 2 GIÁ KHÁC NHAU TRÊN 1 SẢN PHẨM  CÙNG LÚC , 1 GIAO TÁC COMMIT CÒN LẠI KHÔNG COMMIT, ĐỂ KIỂM TRA XEM CÓ GHI ĐÈ DỮ LIỆU KHÔNG 
-- GIAO DỊCH 1: Cập nhật giá rồi ROLLBACK
BEGIN TRANSACTION GiaoDich1
    PRINT N'Giao dịch 1: Bắt đầu cập nhật giá...'
    UPDATE SANPHAM
    SET DonGia = 2600000
    WHERE MaSanPham = 1

    PRINT N'Giá sau khi cập nhật (trong Giao dịch 1):'
    SELECT * FROM SANPHAM

    -- Lưu điểm khôi phục
    SAVE TRANSACTION SavePoint1

    -- Hủy bỏ giao dịch 1
    ROLLBACK TRANSACTION GiaoDich1

PRINT N'Giao dịch 1: Đã ROLLBACK.'
PRINT N'Giá sau ROLLBACK:'
SELECT * FROM SANPHAM
WHERE MaSanPham = 1

-- GIAO DỊCH 2: Cập nhật giá khác và COMMIT
BEGIN TRANSACTION GiaoDich2
    PRINT N'Giao dịch 2: Bắt đầu cập nhật giá...'
    UPDATE SANPHAM
    SET DonGia = 3000000
    WHERE MaSanPham = 1

    PRINT N'Giá sau khi cập nhật (trong Giao dịch 2):'
    SELECT * FROM SANPHAM

COMMIT TRANSACTION GiaoDich2

PRINT N'Giao dịch 2: Đã COMMIT.'
PRINT N'=== GIÁ CUỐI CÙNG TRONG CSDL ==='
SELECT * FROM SANPHAM

SELECT *FROM BienTheSanPham

---Kịch bản:

---Chúng ta sẽ dùng MaNguoiDung = 3 (user01).

---Giỏ hàng của người này (MaGioHang = 1) đang chứa MaBienTheSP = 6 (Adidas Runfalcon) với SoLuong = 1.

---Tồn kho (SoLuongTon) của sản phẩm này là 25.

---Chúng ta sẽ cố tình UPDATE giỏ hàng để user01 đòi mua 99 cái (vượt quá tồn kho).

---Chúng ta gọi PROC_DATHANG và kiểm tra xem đơn hàng có được tạo không (kết quả mong muốn là KHÔNG).

PRINT N'--- TEST 1: KIỂM TRA TÍNH NGUYÊN TỐ (ROLLBACK) ---'
GO

-- LẤY DỮ LIỆU BAN ĐẦU
DECLARE @MaNguoiDung_Test1 INT = 3 -- user01
DECLARE @MaBienTheSP_Test1 INT = 6 -- Adidas Runfalcon
DECLARE @MaGioHang_Test1 INT = 1   -- Giỏ hàng của user01
DECLARE @SoDonHangTruoc INT, @SoLuongTonTruoc INT

SELECT @SoDonHangTruoc = COUNT(*) FROM DonHang WHERE MaNguoiDung = @MaNguoiDung_Test1
SELECT @SoLuongTonTruoc = SoLuongTon FROM BienTheSanPham WHERE MaBienTheSP = @MaBienTheSP_Test1

PRINT N'TRƯỚC KHI CHẠY:'
PRINT N' - KhachHang 3 có: ' + CAST(@SoDonHangTruoc AS VARCHAR) + N' đơn hàng.'
PRINT N' - Tồn kho SP 6 là: ' + CAST(@SoLuongTonTruoc AS VARCHAR) + N' cái.'
GO

-- BƯỚC 1: Cố tình làm sai dữ liệu giỏ hàng (đòi mua 99 cái)
PRINT N'Đang cập nhật giỏ hàng để mua 99 cái (vượt tồn kho)...'
UPDATE ChiTietGioHang
SET SoLuong = 99
WHERE MaGioHang = 1 AND MaBienTheSP = 6
GO

-- BƯỚC 2: Chạy PROC_DATHANG (Dự kiến sẽ báo lỗi)
PRINT N'Đang chạy PROC_DATHANG (Dự kiến lỗi "Số lượng tồn không đủ")...'
BEGIN TRY
    EXEC PROC_DATHANG 
        @MaNguoiDung = 3, 
        @DiaChiGiaoHang = N'123 Test Lỗi Rollback', 
        @GhiChu = N'Test thất bại'
END TRY
BEGIN CATCH
    PRINT N'>> ĐÃ BẮT LỖI (ĐÚNG DỰ KIẾN): ' + ERROR_MESSAGE()
END CATCH
GO

-- BƯỚC 3: KIỂM TRA KẾT QUẢ SAU KHI CHẠY
PRINT N'--- KẾT QUẢ TEST 1 ---'
DECLARE @SoDonHangSau INT, @SoLuongTonSau INT
SELECT @SoDonHangSau = COUNT(*) FROM DonHang WHERE MaNguoiDung = 3
SELECT @SoLuongTonSau = SoLuongTon FROM BienTheSanPham WHERE MaBienTheSP = 6

PRINT N'SAU KHI CHẠY:'
PRINT N' - KhachHang 3 có: ' + CAST(@SoDonHangSau AS VARCHAR) + N' đơn hàng.'
PRINT N' - Tồn kho SP 6 là: ' + CAST(@SoLuongTonSau AS VARCHAR) + N' cái.'

IF (@SoDonHangSau = 0 AND @SoLuongTonSau = 25) -- Giả sử user 3 chưa có đơn nào từ trước
    PRINT N'>> KẾT LUẬN: THÀNH CÔNG. Giao tác đã ROLLBACK chính xác, không tạo đơn hàng và không trừ kho.'
ELSE
    PRINT N'>> KẾT LUẬN: THẤT BẠI! Dữ liệu đã bị thay đổi.'
GO

-- Dọn dẹp: Trả giỏ hàng về số lượng 1
UPDATE ChiTietGioHang SET SoLuong = 1 WHERE MaGioHang = 1 AND MaBienTheSP = 6
PRINT N'Đã reset giỏ hàng về số lượng 1.'
GO


--Kịch bản:

---Chúng ta sẽ dùng MaBienTheSP = 8 (Air Jordan 1). Tồn kho gốc là 15.

--Chúng ta UPDATE tồn kho của nó về 1.

--Chúng ta xóa giỏ hàng cũ của user01 (Ma=3) và user02 (Ma=4).

--Chúng ta thêm MaBienTheSP = 8 (số lượng 1) vào cả 2 giỏ hàng.

--Mở 2 cửa sổ Query, chạy EXEC PROC_DATHANG cho cả 2 user gần như cùng lúc.

--thiết lập môi trường test
PRINT N'--- TEST 2: KIỂM TRA TRUY XUẤT ĐỒNG THỜI ---'
PRINT N'--- BƯỚC A: CHUẨN BỊ DỮ LIỆU (Chạy 1 lần) ---'
GO

-- 1. Reset tồn kho SP 8 (Air Jordan) về 1
UPDATE BienTheSanPham SET SoLuongTon = 1 WHERE MaBienTheSP = 8
PRINT N'Đã reset tồn kho MaBienTheSP = 8 về 1.'

-- 2. Xóa giỏ hàng cũ của user01 (MaGioHang=1) và user02 (MaGioHang=2)
DELETE FROM ChiTietGioHang WHERE MaGioHang IN (1, 2)
PRINT N'Đã xóa giỏ hàng cũ của user01 và user02.'

-- 3. Thêm SP 8 vào cả 2 giỏ hàng
INSERT INTO ChiTietGioHang (MaGioHang, MaBienTheSP, SoLuong)
VALUES (1, 8, 1) -- user01 (MaGioHang=1) muốn mua 1 SP 8
    
INSERT INTO ChiTietGioHang (MaGioHang, MaBienTheSP, SoLuong)
VALUES (2, 8, 1) -- user02 (MaGioHang=2) cũng muốn mua 1 SP 8
            
PRINT N'Đã thêm SP 8 (tồn=1) vào cả 2 giỏ hàng. Sẵn sàng để test.'
PRINT N'--- SẴN SÀNG ---'
PRINT N'BÂY GIỜ, HÃY MỞ 2 CỬA SỔ QUERY VÀ CHẠY BƯỚC B & C SONG SONG.'
GO

--cửa sổ 1
PRINT N'--- CỬA SỔ 1 (User01 - MaNguoiDung = 3) ---'
PRINT N'Đang chạy PROC_DATHANG... (Sẽ chạy thành công)'

-- Chạy đặt hàng cho user01 (MaNguoiDung = 3)
EXEC PROC_DATHANG 
    @MaNguoiDung = 3, 
    @DiaChiGiaoHang = N'456 Test Đồng Thời A', 
    @GhiChu = N'Người 1 (nhanh tay hơn)'
	
--cửa sổ 2 
PRINT N'--- CỬA SỔ 2 (User02 - MaNguoiDung = 4) ---'
PRINT N'Đang chạy PROC_DATHANG... (Sẽ bị treo và báo lỗi)'

-- Chạy đặt hàng cho user02 (MaNguoiDung = 4)
BEGIN TRY
    -- Câu lệnh này sẽ bị TREO (chờ) vài giây 
    -- do Cửa Sổ 1 đang giữ KHÓA (lock) sản phẩm 8.
    EXEC PROC_DATHANG 
        @MaNguoiDung = 4, 
        @DiaChiGiaoHang = N'789 Test Đồng Thời B', 
        @GhiChu = N'Người 2 (chậm tay)'
END TRY
BEGIN CATCH
    PRINT N'>> ĐÃ BẮT LỖI (ĐÚNG DỰ KIẾN): ' + ERROR_MESSAGE()
END CATCH


select *from DanhGia
select *from ThuongHieu
select *from DanhMuc
select *from GiamGia
select *from DonHang
select *from NguoiDung

select *from BienTheSanPham
select *from SanPham

select *from VaiTro

select *from GiamGia



UPDATE SanPham
SET TenSanPham = N'Giày Adidas '
WHERE MaSanPham = 5;

