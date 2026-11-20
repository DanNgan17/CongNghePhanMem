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
