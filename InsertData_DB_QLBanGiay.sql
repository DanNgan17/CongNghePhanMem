USE QLBanGiay
GO

USE QLBanGiay
GO

-- 1. Xóa dữ liệu theo thứ tự (Bảng con trước -> Bảng cha sau)
DELETE FROM PhanHoiKhieuNai;
DELETE FROM KhieuNai;
DELETE FROM GiamGia;
DELETE FROM DanhGia;
DELETE FROM ChiTietDonHang;
DELETE FROM DonHang;
DELETE FROM ChiTietGioHang;
DELETE FROM GioHang;
DELETE FROM BienTheSanPham; -- Xóa bảng này trước SanPham
DELETE FROM AnhSanPham;     -- Xóa bảng này trước SanPham
DELETE FROM SanPham;        -- Bây giờ mới xóa được SanPham
DELETE FROM ThuongHieu;
DELETE FROM DanhMuc;
DELETE FROM MauSac;
DELETE FROM KichCo;
DELETE FROM NguoiDung;
DELETE FROM VaiTro;

-- 2. Reset ID tự tăng về 0
DBCC CHECKIDENT ('PhanHoiKhieuNai', RESEED, 0);
DBCC CHECKIDENT ('KhieuNai', RESEED, 0);
DBCC CHECKIDENT ('GiamGia', RESEED, 0);
DBCC CHECKIDENT ('DanhGia', RESEED, 0);
DBCC CHECKIDENT ('DonHang', RESEED, 0);
DBCC CHECKIDENT ('GioHang', RESEED, 0);
DBCC CHECKIDENT ('BienTheSanPham', RESEED, 0);
DBCC CHECKIDENT ('AnhSanPham', RESEED, 0);
DBCC CHECKIDENT ('SanPham', RESEED, 0);
DBCC CHECKIDENT ('ThuongHieu', RESEED, 0);
DBCC CHECKIDENT ('DanhMuc', RESEED, 0);
DBCC CHECKIDENT ('MauSac', RESEED, 0);
DBCC CHECKIDENT ('KichCo', RESEED, 0);
DBCC CHECKIDENT ('NguoiDung', RESEED, 0);
DBCC CHECKIDENT ('VaiTro', RESEED, 0);
GO


ALTER TABLE SanPham
ALTER COLUMN MoTa NVARCHAR(MAX);
GO
-- ... (SAU ĐÓ LÀ CÁC LỆNH INSERT CỦA BẠN Ở DƯỚI) ...
--DELETE FROM BienTheSanPham
--DBCC CHECKIDENT ('BienTheSanPham', RESEED, 0)
-- 1. Bảng Vai Trò 
INSERT INTO VaiTro (TenVaiTro)
VALUES 
    (N'Khách hàng'),       
    (N'Nhân viên bán hàng'),    
    (N'Quản trị')      
GO

-- 2. Bảng người dùng
INSERT INTO NguoiDung (TenDangNhap, Email, MatKhau, HoTen, NgaySinh, GioiTinh, DienThoai, DiaChi, MaVaiTro)
VALUES 
('admin', 'admin@giaystore.com', '123456', N'Nguyễn Văn Quản Trị', '1990-01-01', N'Nam', '0909123456', N'123 Quận 1, TP.HCM', 3),
('nvbanhang1', 'staff01@giaystore.com', '123456', N'Lê Thị Thu Ngân', '1995-05-15', N'Nữ', '0909111222', N'456 Quận 3, TP.HCM', 2),
('khachhang1', 'khach1@gmail.com', '123456', N'Phạm Văn Mua', '2000-10-10', N'Nam', '0912345678', N'12 Lê Lợi, Gò Vấp, TP.HCM', 1),
('khachhang2', 'khach2@gmail.com', '123456', N'Hoàng Thị Hậu', '2002-12-25', N'Nữ', '0987654321', N'34 Nguyễn Trãi, Q5, TP.HCM', 1)
GO


-- 3. Bảng kích cỡ
INSERT INTO KichCo (KichCo) VALUES
('36'),('37'),('38'),('39'),('40'),('41'),('42'),('43'),('44')
GO

-- 4. Bảng màu sắc
INSERT INTO MauSac (TenMau) VALUES
(N'Đen'),(N'Trắng'),(N'Xám'),(N'Đỏ'),(N'Xanh dương'),(N'Xanh lá'),(N'Hồng'),(N'Vàng'),(N'Nâu'),(N'Be')
GO

-- 5. Bảng danh mục
INSERT INTO DanhMuc ( TenDanhMuc)
VALUES
( N'Giày Thể thao'), 
( N'Giày Thời trang'), 
( N'Giày Nam'), 
( N'Giày Nữ') 
GO



-- 6. Bảng thương hiệu
INSERT INTO ThuongHieu (TenThuongHieu, QuocGia, MoTa) VALUES
('Nike', N'Mỹ', N'Thương hiệu thể thao số 1 thế giới, nổi tiếng với công nghệ Air Max, Zoom, React và các dòng giày biểu tượng như Air Force 1, Dunk, Jordan.'),
('Converse', N'Mỹ', N'Biểu tượng của giày vải cổ cao Chuck Taylor All Star từ năm 1917, đại diện cho phong cách đường phố và văn hóa trẻ.'),
('Wika', N'Ý', N'Thương hiệu thời trang thể thao Ý, từng làm mưa làm gió thập niên 90 với Disruptor "cá mập" và phong cách retro.'),
('Vans', N'Mỹ', N'Ông hoàng giày skateboarding với các dòng Old Skool, Authentic, SK8-Hi – phong cách California từ 1966.'),
('MLB', N'Hàn Quốc', N'Thương hiệu giày phong cách Hàn Quốc thuộc Major League Baseball, nổi tiếng với logo NY, LA, Boston cực hot giới trẻ.'),
('Puma', N'Đức', N'Thương hiệu Đức với biểu tượng chú báo, nổi bật dòng Suede, RS-X, Cali và hợp tác với Rihanna (Fenty).'),
('Reebok', N'Anh', N'Thương hiệu thể thao Anh Quốc nổi tiếng với công nghệ ZigTech, Pump và các dòng Classic Leather, Club C.')
GO

-- 7. Bảng sản phẩm
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thời Trang Thể Thao Nike Air Zoom-Type ‘Black Menta’ Cj2033-010 - Hàng Chính Hãng', 4359000, N'Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng Thương hiệu: MỹSản xuất tại: Nhiều quốc giaChất liệu: 6%Synthetic &amp 94%Textile Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 là một trong những dòng giày sử dụng chất liệu cao cấp đảm bảo tính bền vững của sản phẩm. Đây không chỉ được ưa chuộng bởi những người yêu thích giày thể thao mà cuốn hút đốn tim những người đam mê thời trang đường phố. Đôi giày này không chỉ dễ dàng kết hợp với các loại trang phục khác nhau để bạn có phong cách trẻ trung năng động. Sự đa dạng về màu sắc và thiết kế cũng là lựa chọn hoàn hảo dành cho bạn. Chi tiết sản phẩm: Thiết kế: hiện đại thanh lịch mang đến vẻ ngoài tinh tế và phong cách. Chất liệu: Thân giày được làm từ chất liệu lưới (mesh) cao cấp, mang lại sự thông thoáng và thoải mái cho đôi chân. Công nghệ: Zoom Air ở phần gót và mũi giày mang đến sự êm ái và linh hoạt. Đế giày: Đế ngoài được làm từ cao su với các rãnh cắt sâu và hoa văn đa hướng tạo độ ma sát khi di chuyển trên nhiều bề mặt. Thoải mái: Lớp đệm bên trong và lớp lót mềm mại mang lại sự thoải mái tối đa cho người dùng. Phong cách: Đôi giày này dễ dàng kết hợp với nhiều trang phục khác nhau, phù hợp cho cả việc tập luyện và đi dạo hàng ngày. Hướng dẫn bảo quản: Vệ sinh giày bằng khăn ẩm hoặc dùng bàn chải mềm để loại bỏ bụi bẩn. Tránh ngâm giày trong nước hoặc giặt bằng máy để giữ nguyên chất lượng và hình dáng của sản phẩm. Phơi giày ở nơi khô thoáng, tránh tiếp xúc trực tiếp với ánh nắng mặt trời quá lâu để giữ giày luôn bền đẹp. Bảng size giày Nike: Hình ảnh sản phẩm: Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 2, 1)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thời Trang Nữ W Nike Court Vision Alta', 1369000, N'Thông tin sản phẩm Giày thời trang Nữ W NIKE COURT VISION ALTA - Hàng chính hãngXuất xứ thương hiệu: MỹChất liệu: 49%Leather, 51%Synthetic Nơi sản xuất: Việt Nam Giày thời trang Nữ W NIKE COURT VISION ALTA là sự lựa chọn hoàn hảo cho những cô nàng yêu thích phong cách thể thao thanh lịch. Với thiết kế hiện đại và màu sắc tinh tế, đôi giày này không chỉ mang lại vẻ ngoài thời thượng mà còn đảm bảo sự thoải mái và linh hoạt trong mọi hoạt động. Đặc điểm chi tiết: Chất liệu: Thân giày được làm từ da tổng hợp cao cấp, mang lại độ bền cao và dễ dàng vệ sinh. Chất liệu này cũng tạo nên vẻ ngoài bóng bẩy và sang trọng cho đôi giày. Màu sắc: Màu trắng phối logo màu gold tinh tế, dễ phối với nhiều trang phục khác nhau, từ quần jeans, chân váy đến các bộ đồ thể thao. Thiết kế: Giày có thiết kế hiện đại với đế dày tạo cảm giác nâng đỡ và giúp tôn dáng. Dáng giày cổ thấp (low-cut) mang lại sự thoải mái và linh hoạt cho cổ chân, phù hợp cho việc di chuyển cả ngày dài. Đế giày: Đế ngoài làm từ cao su bền bỉ, chống trơn trượt, giúp bạn tự tin bước đi trên nhiều bề mặt khác nhau. Đế giữa dày dặn cung cấp sự êm ái và giảm chấn tối ưu. Logo: Logo Nike Swoosh đặc trưng nằm nổi bật hai bên thân giày, tạo điểm nhấn đơn giản nhưng đầy tinh tế. Phù hợp: Đôi giày phù hợp cho nhiều hoàn cảnh sử dụng như đi học, đi làm, dạo phố hay tham gia các hoạt động ngoài trời. Thiết kế nhẹ nhàng giúp bạn thoải mái trong từng bước di chuyển. Hướng dẫn bảo quản: Vệ sinh giày bằng khăn ẩm hoặc dùng bàn chải mềm để loại bỏ bụi bẩn. Tránh ngâm giày trong nước hoặc giặt bằng máy để giữ nguyên chất lượng và hình dáng của sản phẩm. Phơi giày ở nơi khô thoáng, tránh tiếp xúc trực tiếp với ánh nắng mặt trời quá lâu để giữ giày luôn bền đẹp. Bảng size giày Nike nữ: Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 2, 1)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Chạy Bộ Nữ Nike W Nike Air Zoom Pegasus 40 Dv3854', 2029000, N'Giày chạy bộ Nữ NIKE W NIKE AIR ZOOM PEGASUS 40 - Hàng chính hãng Thương hiệu: MỹSản xuất tại: IndonesiaChất liệu: 5%Synthetic&amp95%TextileUpper: Vải lưới meshMidsole: Có 2 túi khí Air Zoom ở mũi và gót chân, bọt ReactOutsole: Chất liệu cao su Duralon bền bỉ, ma sát tốtCự ly thích hợp: Chạy 0-21km, có thể lên tới 42km ở tốc độ chậm Giày chạy bộ nữ Nike NIKE W NIKE AIR ZOOM PEGASUS 40 có sự ảo diệu đến từ các nhà thiết kế. Phiên bản Pegasus Woman này có phom dành cho các chị em runner, phù hợp với mục đích luyện tập hàng ngày và cự ly lên đến 42km Dòng Nike Pegasus đã có lịch sử lâu đời, trải qua 40 thế hệ từ năm 1983 với những cải tiến không ngừng, khẳng định luôn là dòng giày tốt nhất, phù hợp nhất cho người chạy bộ phong trào hoặc đơn giản là sử dụng hàng ngày mà không đặt nặng thành tích, chỉ đơn giản là đạt các cột mộc 5-10-15-20km một cách thoải mái, dễ chịu nhất, lúc nào khỏe thì chạy nhanh, đuối thì chậm lại. Thì Pegasus đáp ứng cực kỳ tốt nhé, đế midsole của nó vốn có đệm Air Zoom trứ danh, đem lại cảm giác êm ái trong thời gian dài. Đế ngoài outsole làm từ chất liệu cao su Duralon cực kỳ bền bỉ, độ bền lớn, gồm nhiều gờ và rãnh, phù hợp trên mặt đường nhựa, vỉa hè, máy chạy bộ, phòng gym… chỉ số heel-toe-drop trung bình ở mức 10mm, phù hợp với đa số. Upper của giày làm từ chất liệu sợi mesh thoáng khí, nhưng vẫn ôm chân một cách thoải mái, kiểu buộc dây giày qua các vòng dọc gọi là Flywire giúp cố định bàn chân tốt hơn. Hướng dẫn bảo quản: Vệ sinh giày bằng khăn ẩm hoặc dùng bàn chải mềm để loại bỏ bụi bẩn. Tránh ngâm giày trong nước hoặc giặt bằng máy để giữ nguyên chất lượng và hình dáng của sản phẩm. Phơi giày ở nơi khô thoáng, tránh tiếp xúc trực tiếp với ánh nắng mặt trời quá lâu để giữ giày luôn bền đẹp. Bảng size giày Nike nữ: Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 1)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Chạy Bộ Nữ Nike Wmns Lunar Apparent 908998-404', 2369000, N'Giày Chạy Bộ Nữ NIKE WMNS LUNAR APPARENT 908998-404 Thương hiệu: MỹSản xuất tại: Indonesia Thiết kế thân lưới tạo cảm giác thông thoáng cho bàn chân. Đế giữa và miếng lót cho lớp đệm chân mỏng nhẹ êm ái. Đế giày xẻ rãnh chống trơn trượt Chất liệu cáo cấp, đặc biệt và độc quyền: phổ biến là EVA (ethylene vinyl acetate), PU (polyurethane), Lunarlon, Cushlon, Phylon,…. Thiết kế nén khí làm chân tiếp đất “êm” hơn, giúp giảm bớt đi lực tác động giúp bạn được bảo vệ tránh dẫn đến các chấn thương từ cường độ hoạt động cao. Phần trên của giày luôn ôm sát vào chân bạn , giữ chân không bị xộc xệch, chống sốc và cân bằng, cải thiện khả năng chống sốc và bảo vệ cho giày. Hướng dẫn bảo quản: Vệ sinh giày bằng khăn ẩm hoặc dùng bàn chải mềm để loại bỏ bụi bẩn. Tránh ngâm giày trong nước hoặc giặt bằng máy để giữ nguyên chất lượng và hình dáng của sản phẩm. Phơi giày ở nơi khô thoáng, tránh tiếp xúc trực tiếp với ánh nắng mặt trời quá lâu để giữ giày luôn bền đẹp. Bảng size giày Nike nữ: Hình ảnh sản phẩm: Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 1)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Chạy Bộ Nữ Nike Air Zoom Pegasus 40 Dv3854-001- Hàng Chính Hãng', 2029000, N'Giày Chạy Bộ Nữ NIKE Air Zoom Pegasus 40 DV3854-001- Hàng Chính Hãng Thương hiệu: MỹSản xuất tại: IndonesiaChất liệu: 5%Synthetic&amp95%TextileUpper: Vải lưới meshMidsole: Có 2 túi khí Air Zoom ở mũi và gót chân, bọt ReactOutsole: Chất liệu cao su Duralon bền bỉ, ma sát tốtCự ly thích hợp: Chạy 0-21km, có thể lên tới 42km ở tốc độ chậm Dòng Nike Air Zooom Pegasus là dòng "daily-running" quá nổi tiếng của Nike và được chào bán mỗi năm 1 phiên bản mới. Pegasus bền bỉ đến nỗi có những bạn đi 2-3 năm mới cần nâng cấp lên đời mới. Trước thời kì của những "siêu giày carbon" Nike Pegasus luôn là mẫu giày chạy bộ được nhắc đến nhiều nhất trên mọi phương tiện truyền thông.Nike Pegasus 40 có form dáng thuôn dài, thon gọn phổ biến của dòng Pegasus, thiết kế này giúp đôi giày không chỉ phù hợp cho việc chạy bộ hàng ngày cũng mà còn đủ thời trang cho nhiều mục đích. Điều này có nghĩa Nike Pegasus 40 không phù hợp với những runner có bàn chân bù, múp. Phần upper của Nike Pegasus 40 giữ công nghệ dệt kiểu vải tăm thông thoáng, điều này giúp runner an tâm chạy trên từng cây số mà không lăn tăn về việc chân bị quá nóng. Với 2 lớp vải mesh bên cạnh đó mỗi lớp vải mesh cũng cực kỳ bền bỉ nên runner không cần quá lo lắng về độ bền của lớp vải mesh này.Nike Air Zoom Pegasus 40 được thiết kế tối ưu cho việc chạy bộ, bàn chân bạn sẽ có cảm giác chuyển động cực kỳ mượt mà từ ngón chân cho đến gót chân, năng lượng được tiết kiệm tối đa giúp bạn có thể sử dụng cả ngày mà không gây nhức mỏi hay làm bạn bị tổn thương. Công thức Midsole quen thuộc qua nhiều phiên bản của Pegasus. Không quá mềm, không quá dày, độ nảy ở mức trung bình. Bộ đệm React cùng 2 miếng đệm AirZoom ở gót chân và bàn chân trước thiết kế vừa vặn cho các buổi chạy nhẹ, chạy dài, đi bộ hàng ngày. Lưu ý: Giữa đế và thân giày có một lớp keo sinh học, lớp keo này sẽ tự huỷ trong quá trình sử dụng và không ảnh hưởng tới kết cấu của giày. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 1)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Sandal Nữ Wmns Nike Tanjun Sandal 882694-602 - Hàng Chính Hãng', 729000, N'Giày Sandal Nữ WMNS NIKE Tanjun Sandal 882694-602 - Hàng chính hãng Thương hiệu: MỹSản xuất tại: Nhiều nướcPhần trên: Da nhân tạoĐế ngoài: Đế cao su Giày sandal Tanjun với thiết kế cực kỳ đơn giản và logo “NIKE” in đậm phía trên mang lại vẻ ngoài thể thao. Chất liệu da tổng hợp, polyester Đường may tỉ mỉ, chắc chắn .Đế cao su êm chân, an toàn. Thiết kế đẹp mắt, thời trang Với đai Velcro dễ dàng tháo mở, bạn có thể tùy ý điều chỉnh kích thước sao cho vừa vặn và cảm thấy thoải mái. Loại phẳng giúp bạn dễ dàng đi lại mà không bị mỏi ngay cả khi đi bộ trong thời gian dài, được khuyến khích sử dụng hàng ngày, cũng như cho các khu nghỉ dưỡng và các hoạt động ngoài trời. Hướng dẫn bảo quản: Vệ sinh giày bằng khăn ẩm hoặc dùng bàn chải mềm để loại bỏ bụi bẩn. Tránh ngâm giày trong nước hoặc giặt bằng máy để giữ nguyên chất lượng và hình dáng của sản phẩm. Phơi giày ở nơi khô thoáng, tránh tiếp xúc trực tiếp với ánh nắng mặt trời quá lâu để giữ giày luôn bền đẹp. Bảng size giày Nike nữ: Hình ảnh sản phẩm: Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 4, 1)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Leo Núi Altra Timp W Hiker Gtx Black - Al0A85P80001', 4225000, N'Môi trường leo núi có vẻ ẩm ướt? Bạn có thể luôn khô ráo, thoải mái và tự tin với Timp Hiker GTX. Sản phẩm không thấm nước, bám chặt và có độ đệm cao cho một ngày leo núi nhiệt huyết. Đừng phá hỏng kế hoạch của bạn chỉ vì một vài đám mây. Timp Hiker GTX có mặt để giải quyết vấn đề này. Đệm đế giữa Altra EGO MAX quen thuộc và đế ngoài Vibram Megagrip của người chạy địa hình Timp. Nhưng cũng được trang bị công nghệ chống nước GORE-TEX, đã được thử nghiệm và chứng minh về hiệu suất chống thấm nước, chống gió và thoáng khí bền bỉ. Phần lưỡi gà nhẹ và lớp da phủ xung quanh ngón chân mỏng nhẹ nhưng vẫn có độ bền và bảo vệ tốt. Timp Hiker GTX mang đến cho bạn không gian vị trí ngón chân rộng rãi với nhiều khoảng trống để các ngón chân của bạn di chuyển tự do và không bị va đập, còn phần giữa bàn chân cũng được cố định an toàn. Hãy tiếp tục di chuyển theo cách bạn mong muốn. Không thấm nước, bám chắc và thoải mái?! Mặc kệ cơn mưa. Chúng ta sẽ tiếp tục hành trình của mình CHI TIẾTTốt nhất cho: Đi bộ đường dài, đi bộ đường dàiĐộ lệch gót chân tới ngón chân: 0mmTrên: màng GORE-TEXĐế giữa: Altra EGO MAXĐế ngoài: Vibram MegagripTrọng lượng: 10 oz / 283 gĐệm: CaoChiều cao ngăn xếp: 29mmHỗ trợ: KhôngFootShape: Tiêu chuẩn Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 1)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Nam, Giày Chạy Bộ, Leo Núi  Phong Cách Mới – Gna2022', 709000, N'1.Thiết kế: có form giày trẻ trung, năng động, phong cách cá tính, sang trọng 2.Chất liệu: phần trên của đôi giày được làm từ chất liệu da cao cấp, mềm mại, giúp cho người mang giày có có cảm giác dễ chịu. Thêm vào đó là phần đế giày được làm từ cao su với độ bền cao giúp tăng độ ma sắt cũng như sự chắc chắn cho đôi giày. Với thiết kế độc đáo, trẻ trung, có thể kết hợp được với nhiều trang phục khác nhau để tạo nên 1 set đồ đẹp khi đi chơi hay đi dạo phố, đi phượt, leo nú 3.Size :39,40,41,42,43,44,45 4.Hướng dẫn bảo quản giày - Nếu bạn thường thuyên đi giày nên vệ sinh 1-2 lần/1 tuần. - Không nên giặt bằng máy giặt vì sẽ làm cho đôi giày trở nên biến dạng mất form giày. - Tránh ngâm trong nước quá lâu. - Không sử dụng chất tẩy rửa. - Tránh tiếp xúc với các chất gây loang màu. - Nên để giày trong kệ riêng giúp bảo quản giày tốt và bền hơn. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 1)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Nam, Giày Chạy Bộ Đế Êm Nhẹ, Thoáng Khí Đế Cao Su Đúc, Chống Trơn Trượt Hạn Chế Mòn – Bee Gee – Gna1022B', 430000, N'Giày thể thao nam - nữ thời trang, giày chạy bộ nam ôm chân thoáng khí Giày được thiết kế đẹp mắt, có tính thẩm mỹ cao Thiết kế vải cao cấp mềm, thoáng khí Mũi giày ôm theo dáng bàn chân, không gây khó chịu trong lúc di chuyển Đế giày cao su đúc mềm mại, chất liệu tự nhiên, được thiết kế để tăng độ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 1)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star 1970S Sunflower Hi Top - 162054C', 1950000, N'Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor 1970S ​Archive Paint Splatter 170804C', 1850000, N'Tinh thần sáng tạo từ lâu đã ngấm vào DNA của giới trẻ, Converse có thể giúp các bạn bản thân thể hiện được điều đó qua những gam màu đa dạng, phong cách thời trang trẻ trung, tươi mới. Hè này, sản phẩm Converse phun sơn với những thiết kế với hình ảnh độc đáo, ngập sắc hè rực rỡ chắc chắn sẽ mang lại niềm cảm hứng cho các bạn. Nền vải canvas cao cấp và đế giày được tô điểm màu sơn xanh và vàngĐây là dòng giày tiêu biểu và đặc trưng cho phong cách cổ điển của Converse.Lớp lót dày tạo cảm giác êm ái khi vận động, vải dày dặn, cứng form hơn.Phiên bản mới lớp lót được cải tiến êm hơn &amp có thể tháo rời. Huớng dẫn bảo quản:Tránh mang sản phẩm khi trời mưa hoặc thời tiết xấu để chúng không bị ướt dẫn đến bong tróc.Cất giữ sản phẩm ở nơi thoáng mát để giữ gìn chất lượng của sản phẩm ở mức tốt nhất.Lau chùi sản phẩm thường xuyên để tránh bụi. Hướng dẫn chọn size Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star Classic Hi Top - 121186', 1500000, N'Chất liệu vải cao cấp Giày Sneaker Unisex Converse Chuck Taylor All Star Classic Hi - Black/w được thiết kế từ chất liệu vải canvas nhẹ, tạo cảm giác thoải mái cho người sử dụng. Đế có rãnh chống trơn trượt, không chỉ đem lại sự thoải mái và an toàn khi di chuyển mà còn giúp sản phẩm có độ bền. Không gây cảm giác đau chân khi mang lâu. Thiết kế tinh tế, tỉ mỉ Kiểu dáng thể thao, mạnh mẽ, đế cao su bền chắc, có độ bám cao. Đường may vô cùng tỉ mỉ, chắc chắn giúp bạn hoàn toàn an tâm về chất lượng sản phẩm. Logo thương hiệu được bố trí nổi bật trên sản phẩm. Dễ phối cùng nhiều kiểu trang phục Với đôi giày Sneaker Unisex Converse Chuck Taylor All Star Classic Hi - Black thì bạn có thể chọn quần jeans với áo pull đơn giản. Bạn mix theo kiểu tone xuyệt tone để mang tới sự hài hòa trong phong cách. Hướng dẫn chọn size Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star 1970S Low Top - 162058V', 1850000, N'Chất liệu vải cao cấp Giày Sneaker Unisex Converse Chuck Taylor All Star 1970s Black/w Low 2018 được thiết kế từ chất liệu vải canvas nhẹ, dày dặn, cứng form hơn. Thiết kế kiểu dáng cùng gam màu thời trang, mang đến cho bạn sự trẻ trung, năng động nhưng cũng không kém phần sành điệu khi phối cùng các trang phục. Thiết kế tỉ mỉ, tinh tế Lớp lót dày tạo cảm giác êm ái khi vận động, vải dày dặn, cứng form hơn. Phần đế màu trắng ngà vintage được phủ 1 lớp bóng bên ngoài là điểm nhấn riêng cho dòng 1970s, dễ vệ sinh hơn. Dây giày dày hơn, cùng màu với phần đế, tem gót đen 1st-tring - đặc trưng riêng của dòng 1970s. Dễ dàng phối quần áo Là biểu tượng của văn hóa thể thao và các loại hình nghệ thuật đường phố kiểu Mỹ, truyền cảm hứng và sức sáng tạo mạnh mẽ đến giới trẻ trên toàn thế giới. Hướng dẫn chọn size Size Chiều dài chân (m) 35 22 36 22.5 36.5 23 37 23.5 37.5 24 38 24.5 39 24.5 39.5 25 40 25.5 41 26 41.5 26.5 42 27 42.5 27.5 43 28 44 28.5 Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Sneaker Converse Chuck Taylor All Star 1970S Low Top 162062C', 1850000, N'Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star Classic Hi Top - M3310V', 1500000, N'Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star Classic Low Top - 121178', 1400000, N'Thiết kế trẻ trung, hiện đại, cá tính Giày Sneaker Unisex Converse Chuck Taylor All Star Classic Low - Black/White với thiết kế kiểu dáng cùng gam màu thời trang, mang đến cho bạn sự trẻ trung, năng động nhưng cũng không kém phần sành điệu khi phối cùng các trang phục. Chất liệu vải cao cấp Giày Sneaker Unisex Converse Chuck Taylor All Star Classic Low - Black/White được thiết kế từ chất liệu vải canvas nhẹ, tạo cảm giác thoải mái cho người sử dụng. Đường may tinh tế, tỉ mỉ Kiểu dáng thể thao, mạnh mẽ, đế cao su bền chắc, có độ bám cao. Đường may vô cùng tỉ mỉ, chắc chắn giúp bạn hoàn toàn an tâm về chất lượng sản phẩm. Logo thương hiệu được bố trí nổi bật trên sản phẩm. Dễ phối cùng nhiều kiểu trang phục Với đôi giày này bạn có thể chọn quần jeans với áo pull đơn giản. Bạn mix theo kiểu tone xuyệt tone để mang tới sự hài hòa trong phong cách. Hướng dẫn chọn size Size Chiều dài chân (m) 35 22 36 22.5 36.5 23 37 23.5 37.5 24 38 24.5 39 24.5 39.5 25 40 25.5 41 26 41.5 26.5 42 27 42.5 27.5 43 28 44 28.5 Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star Classic Low Top - 121176', 1400000, N'Chất liệu vải cao cấp Giày Sneaker Unisex Converse Chuck Taylor All Star Classic Low - White được thiết kế từ chất liệu vải canvas nhẹ, tạo cảm giác thoải mái cho người sử dụng. Đế có rãnh chống trơn trượt, không chỉ đem lại sự thoải mái và an toàn khi di chuyển mà còn giúp sản phẩm có độ bền. Không gây cảm giác đau chân khi mang lâu. Thiết kế thể thao, năng động Kiểu dáng thể thao, mạnh mẽ, đế cao su bền chắc, có độ bám cao. Đường may vô cùng tỉ mỉ, chắc chắn giúp bạn hoàn toàn an tâm về chất lượng sản phẩm. Logo thương hiệu được bố trí nổi bật trên sản phẩm. Dễ phối cùng nhiều kiểu trang phục Với đôi giày này bạn có thể chọn quần jeans với áo pull đơn giản. Bạn mix theo kiểu tone xuyệt tone để mang tới sự hài hòa trong phong cách. Hướng dẫn chọn size Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star 1970S Low Top - 162065V', 1850000, N'Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star 1970S Signature Low Top 167698C', 1850000, N'Màu sắc: Black/Egret/EgretConverse Chuck 1970s Signature Low Top với thiết kế chữ Converse chạy dọc trên toàn bộ thân giày.Phần logo gót vẫn mang đậm nét Vintage của dòng Chuck 70 với Logo first-stringChất vải canvas nhẹ, tạo cảm giác thoải máiLớp lót dày tạo cảm giác êm ái khi vận độngPhiên bản mới lớp lót được cải tiến êm hơn &amp có thể tháo rờiPhần đế màu trắng ngà vintage được phủ 1 lớp bóng bên ngoàiLogo bên hông giày với phù hiệu của Converse All Star kết hợp với chữ ký của Chuck Taylor Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star 1970S Signature Hi Top 167696C', 1950000, N'Màu sắc: White/Egret/Black Dòng sản phẩm cực hót Converse chuck 70 signature hút hút với những hình ảnh demo. Sản phẩm thiết kế đổi mới ở phần outlook cùng dòng chữ quen thuộc CHUCK TAYLOR được in nổi theo thiết kế Wordmark để tạo ấn tượng mạnh hơn với hiệu ứng. Chất vải canvas nhẹ, tạo cảm giác thoải mái Lớp lót dày tạo cảm giác êm ái khi vận động Phiên bản mới lớp lót được cải tiến êm hơn &amp có thể tháo rời Phần đế màu trắng ngà vintage được phủ 1 lớp bóng bên ngoài Logo bên hông giày với phù hiệu của Converse All Star kết hợp với chữ ký của Chuck Taylor Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star Classic Hi Top - 121184', 1500000, N'Chất liệu vải cao cấp Giày Sneaker Unisex Converse Chuck Taylor All Star Classic Hi - White được thiết kế từ chất liệu vải canvas nhẹ, tạo cảm giác thoải mái cho người sử dụng. Thiết kế đế giày chống trơn trượt hiệu quả. Thiết kế tinh tế, tỉ mỉ Kiểu dáng thể thao, mạnh mẽ, đế cao su bền chắc, có độ bám cao. Đường may vô cùng tỉ mỉ, chắc chắn giúp bạn hoàn toàn an tâm về chất lượng sản phẩm. Logo thương hiệu được bố trí nổi bật trên sản phẩm. Dễ phối cùng nhiều kiểu trang phục Với đôi giày Sneaker Unisex Converse Chuck Taylor All Star Classic Hi thì bạn có thể chọn quần jeans với áo pull đơn giản. Bạn mix theo kiểu tone xuyệt tone để mang tới sự hài hòa trong phong cách. Hướng dẫn chọn size Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star Classic Low Top - M5039V', 1400000, N'Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Chuck Taylor All Star 1970S Hi Top - 162050V', 1950000, N'Chất liệu vải nhẹ, dày dặn, cao cấp Giày Sneaker Unisex Converse Chuck Taylor All Star 1970s 162050 được thiết kế từ chất liệu vải canvas nhẹ, dày dặn, cứng form hơn. Là dòng giày tiêu biểu và đặc trưng cho phong cách cổ điển của Converse. Thiết kế mới, tinh tế hơn Lớp lót dày tạo cảm giác êm ái khi vận động, vải dày dặn, cứng form hơn. Phần đế màu trắng ngà vintage được phủ 1 lớp bóng bên ngoài là điểm nhấn riêng cho dòng 1970s, dễ vệ sinh hơn. Dây giày dày hơn, cùng màu với phần đế, tem gót đen 1st-tring - đặc trưng riêng của dòng 1970s. Dễ dàng phối với quần áo Là biểu tượng của văn hóa thể thao và các loại hình nghệ thuật đường phố kiểu Mỹ, truyền cảm hứng và sức sáng tạo mạnh mẽ đến giới trẻ trên toàn thế giới. Với đôi giày này bạn có thể chọn quần jeans với áo pull đơn giản. Bạn mix theo kiểu tone xuyệt tone để mang tới sự hài hòa trong phong cách. Hướng dẫn chọn size Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Đá Wwwika Flash Cổ Thun Xanh Biển', 324000, N'Chất liệu giày đá bóng: làm từ da tăng cường khả năng chống thấm, thoáng khí Phần đế giày đá bóng bằng chất liệu 100% cao su, mềm mại khi sử dụng, đế có rãnh chống trơn, tạo ra khả năng bám mặt sân, kiểm soát bóng tốt. Thân giày đá banh làm bằng chất liệu da nhân tạo mềm mại, siêu bền, nên khi tiếp xúc giữa giày với bóng giúp bạn cảm thấy thoải mái khi sử dụng. Giày đá banh có thêm lớp lót tăng độ cố định chân, giảm sốc khi di chuyển và có khả năng thấm mồ hôi giúp giữ bàn chân khô thoáng và thoải mái. Giầy đá bóng với thiết kế thiên hướng tốc độ cho phép di chuyển ôm chân và nhanh hơn,thoải mái hơn Giày bóng đá cổ thun cao cấp Wika Flash hàng Việt Nam sản xuất,đảm bảo tiêu chuẩn về chất lượng Giày đá bóng Wika Flash cao cổ,đây là mẫu giày đá bóng được các cầu thủ đá phủi yêu thích, thiết kế phù hợp với đôi chân người Việt Nam,được các cầu thủ chơi bóng chuyên nghiệp tư vấn về thiết kế kỹ thuật. Đặc biệt phía ngoài giày đá bóng phủ lớp bảo vệ chống thấm nước. Không cần bàn nhiều, đủ size từ 39 - 43 Sản phẩm có nhiều màuGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Đá Wwika Flash Chính Hãng', 250000, N'- Giày Bóng Đá wwika Army : - Sản phẩm được sản xuất với công nghệ tiên tiến hiện đại, chất liệu chất lượng, mang đến cho anh em dòng sản phẩm mới ngầu - Chất liệu da, chống thấm nước, form giầy ôm chân tạo cảm giác bóng tốt - Đế giầy đinh thấp giúp tăng khả năng bám trụ - Họa tiết logo sắc nét, thiết kế đẹp mắt - Khâu full đế, chắc chắn, bền bỉ - Được nhiều người việt ưa dùngGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Đá Thể Thao Phủi  Wikkka Flashhh Xanh 2022-2023', 330000, N'Lót giầy êm ái giúp cố định chân tốt - Chất liệu da công nhiệp - Đường kim mũi chỉ sắc nét - Tiếp xúc bóng tốt, đã được khâu đế - Đã khâu full đế - Form ôm chân, độ bền cao, đế mềm - dẻo - đinh dăm bám sân giúp bé thoải mái vận động. - Bảo vệ bàn chân cũng như giảm được các chấn thương không mong muốn - Chất liệu nhẹ,đi lại, chạy đá thoải mái nhẹ nhà Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Đá Banh Galaxy Chính Hãng', 339000, N'Xuất xứ: Việt Nam - Màu sắc: Navy, Xanh Ngọc, Hồng, Trắng, Bạc - Kích thước Size Chiều Dài Chân (Người Lớn) 39 230mm 40 240mm 41 250mm 42 260mm 43 265mm 44 270mm Lưu ý : Nếu chân là chân bè thì tăng thêm 1 size ( Chi tiết xem tại bản quy đổi kích thước ) THIẾT KẾ SẢN PHẨM CHẤT LIỆU MỚI: da TPU độ bền cao, chống thấm tốt, chịu được tác động mạnh LƯỠI GÀ LIỀN: sợi vải dệt cao cấp Knit mềm mại, co giãn, ôm chân CỔ GIÀY CO GIÃN ÊM ÁI: Với công nghệ Wi-Prosoft, tăng sự linh hoạt khi xoay chuyển, tăng cao độ vừa vặn. ĐỆM LÓT EVA TỐI ƯU: Êm ái, nâng đỡ bàn chân, tạo cảm giác trợ lực ĐỆM GÓT GIÀY Wi-CONTROL:Công nghệ giúp giày siêu nhẹ, tối ưu sự thoải mái và nâng đỡ linh hoạt ĐẾ GIÀY: khâu tỉ mỉ toàn bộ FORM GIÀY VỪA VẶN: thiết kế nhỏ gọn, ôm chân CAM KẾT VỚI KHÁCH HÀNG ️ Sản phẩm ( Giày Đá Bóng Chính Hãng Cho Sân Cỏ Nhân Tạo ) chúng tôi đảm bảo về CHẤT LIỆU cũng như HÌNH DÁNG, đầy đủ tem, mác, bao bì . Luôn tuân thủ đúng các quy trình quản lý chất lượng, đảm bảo chất lượng sản phẩm. ️ Hàng chính hãng 100% . Bảo hành 90 ngày với các lỗi do nhà sản xuất ️ Nếu có bất kì thắc mắc nào về sản phẩm và thương hiệu, mọi thông tin nhắn tin với chúng tôi để được giải đáp kịp thời LƯU Ý: Qúy khách vui lòng QUAY LẠI VIDEO KHI BÓC HÀNG. Shop sẽ chỉ hỗ trợ quý khách đổi trả sản phẩm nếu Shop giao sai hoặc thiếu hàng khi quý khách CÓ VIDEO BÓC HÀNG. Shop cảm ơn !Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Đá Wwwika Flash Xanh Biển 2022-2023', 315000, N'Chất liệu giày làm từ da tăng cường khả năng chống thấm, thoáng khí Phần đế giày đá bóng bằng chất liệu 100% cao su, mềm mại khi sử dụng, đế có rãnh chống trơn, tạo ra khả năng bám mặt sâ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Đôi Giày Đá Banh Phủi Thể Thao  Wikaaa Flash Tia Chớp Xanh Blue', 315000, N'- Đinh dăm bám sân tránh trơn trượt ngay cả khi trời mưa - Lót giầy êm ái giúp cố định chân tốt - Chất liệu da công nhiệp - Đường kim mũi chỉ sắc nét - Tiếp xúc bóng tốt, đã đượ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Đá Bóng Wwwka Flash Xanh', 309000, N'Chất liệu giày làm từ da tăng cường khả năng chống thấm, thoáng khí Phần đế giày đá bóng bằng chất liệu 100% cao su, mềm mại khi sử dụng, đế có rãnh chống trơn, tạo ra khả năng bám mặt sâ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Đá Wwika Flash Xám', 309000, N'Giày đã khâu toàn bộ đế cực kỳ chắc chắn Da độ bền cao, da mềm, chống bẩn Bề mặt da có vân nổi 3D, các chi tiết trên giày in sắc nét, màu sắc bắt mắt Cổ giày dạng cổ chun, linh hoạ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Đá Wika Flash Chính Hãng', 325000, N'Giày đã khâu toàn bộ đế cực kỳ chắc chắn Da độ bền cao, da mềm, chống bẩn Bề mặt da có vân nổi 3D, các chi tiết trên giày in sắc nét, màu sắc bắt mắt Cổ giày dạng cổ chun, linh hoạt, ôm sát phía sau gót chân, tạo cảm giác thoải mái, không đau gót Form giày được thiết kế mới, đảm bảo vừa vặn và thoải mái, phù hợp với hầu hết bàn chân người Việt Giày đá bóng wika có thiết kế nhỏ gọn chuẩn form chân người Việt. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Đá Chính Hãng Wwwwika Flash Cổ Thun Xanh Cao Cấp', 323000, N'Chất liệu giày đá bóng: làm từ da tăng cường khả năng chống thấm, thoáng khí Phần đế giày đá bóng bằng chất liệu 100% cao su, mềm mại khi sử dụng, đế có rãnh chống trơn, tạo ra khả năng bám mặt sân, kiểm soát bóng tốt. Thân giày đá banh làm bằng chất liệu da nhân tạo mềm mại, siêu bền, nên khi tiếp xúc giữa giày với bóng giúp bạn cảm thấy thoải mái khi sử dụng. Giày đá banh có thêm lớp lót tăng độ cố định chân, giảm sốc khi di chuyển và có khả năng thấm mồ hôi giúp giữ bàn chân khô thoáng và thoải mái. Giầy đá bóng với thiết kế thiên hướng tốc độ cho phép di chuyển ôm chân và nhanh hơn,thoải mái hơn Giày bóng đá cổ thun cao cấp Wika Flash hàng Việt Nam sản xuất,đảm bảo tiêu chuẩn về chất lượng cao cổ,đây là mẫu giày đá bóng được các cầu thủ đá phủi yêu thích, thiết kế phù hợp với đôi chân người Việt Nam,được các cầu thủ chơi bóng chuyên nghiệp tư vấn về thiết kế kỹ thuật. Đặc biệt phía ngoài giày đá bóng phủ lớp bảo vệ chống thấm nước. Không cần bàn nhiều, đủ size từ 39 - 43 Sản phẩm có nhiều màuGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Wika Flash Xanh Biển Mẫu Giày Đá Banh Thể Thao Hot Chưa Từng Hot', 315000, N'️Giày đã khâu toàn bộ đế cực kỳ chắc chắn ️ Đinh dăm bám sân tránh trơn trượt ngay cả khi trời mưa ️ Lót giầy êm ái giúp cố định chân tốt ️ Chất liệu da công nghiệp ️Đường kim mũi chỉ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Hãng Giày Wika Fflash Xanh Biển, Giày Thể Thao Đá Bóng, Đá Banh Cao Cấp Nhất Năm', 336000, N'- Chất liệu da công nghiệp - Đường kim mũi chỉ sắc nét - Tiếp xúc bóng tốt, đã được khâu đế - Đã khâu full đế - Form ôm chân, độ bền cao, đế mềm - dẻo - đinh dăm bám sân giúp bé thoải mái vận động. - Bảo vệ bàn chân cũng như giảm được các chấn thương không mong muốn - Chất liệu nhẹ,đi lại, chạy đá thoải mái nhẹ nhà Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Đôi Giày Đá Banh Cao Cấp Wwika Flash', 315000, N'Giày bóng đá chính hãng h cổ thun xanh lá Chất liệu giày đá bóng: làm từ da tăng cường khả năng chống thấm, thoáng khí Phần đế giày đá bóng bằng chất liệu 100% cao su, mềm mạiGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Đá Wwika Flash Cổ Thun Xanh Lá 2022-2023', 324000, N'Chất liệu giày đá bóng: làm từ da tăng cường khả năng chống thấm, thoáng khí Phần đế giày đá bóng bằng chất liệu 100% cao su, mềm mại khi sử dụng, đế có rãnh chống trơn, tạo ra khả năng bám mặt sân, kiểm soát bóng tốt. Thân giày đá banh làm bằng chất liệu da nhân tạo mềm mại, siêu bền, nên khi tiếp xúc giữa giày với bóng giúp bạn cảm thấy thoải mái khi sử dụng. Giày đá banh có thêm lớp lót tăng độ cố định chân, giảm sốc khi di chuyển và có khả năng thấm mồ hôi giúp giữ bàn chân khô thoáng và thoải mái. Giầy đá bóng với thiết kế thiên hướng tốc độ cho phép di chuyển ôm chân và nhanh hơn,thoải mái hơn Giày bóng đá cổ thun cao cấp Wika Flash hàng Việt Nam sản xuất,đảm bảo tiêu chuẩn về chất lượng Giày đá bóng Wika Flash cao cổ,đây là mẫu giày đá bóng được các cầu thủ đá phủi yêu thích, thiết kế phù hợp với đôi chân người Việt Nam,được các cầu thủ chơi bóng chuyên nghiệp tư vấn về thiết kế kỹ thuật. Đặc biệt phía ngoài giày đá bóng phủ lớp bảo vệ chống thấm nước. Không cần bàn nhiều, đủ size từ 39 - 43 Sản phẩm có nhiều màuGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'2 Chiếc Giày Bóng Đá Wwika Flash Xanh Biển 2022 2023', 315000, N'Độ bền cao - giữ form tốt - Da phủ PU cao cấp, mềm chống bong chóc, nhìn cực chất. - Gót dày mềm - đàn hồi - ôm chân - Dễ mang và quen thuộc với mọi người - Đế khâu full chắc Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 2)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Sneaker Unisex Authentic Vans Vn000Ee3Blk - Black (Size', 1400000, N'Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Sneaker Unisex Old Skool Vans - Vn000D3Hnvy', 1700000, N'Kiểu dáng classic (cổ điển) Giày Sneaker Unisex Old Skool Vans VN000D3HNVY - Navy là dòng giày được thiết kế đa dạng kiểu dáng bên thân giày. Kiểu dáng cổ điển, dễ vệ sinh, với đường may tỉ mỉ chắc chắn. Ưu tiên bảo vệ đôi chân Sản phẩm giúp hỗ trợ cho bạn hoạt động, di chuyển linh hoạt hơn. Đa phần thiết kế của Vans ưu tiên bảo vệ đôi chân người dùng tạo nên độ chắc chắn và gắn kết hoàn hảo giữa đế và thân giày mang một vẻ liền khối. Đế có rãnh chống trơn trượt, không chỉ đem lại sự thoải mái và an toàn khi di chuyển mà còn giúp sản phẩm có độ bền. Không gây cảm giác đau chân khi mang lâu. Mix ton sur ton hoàn hảo Phối màu cực kỳ đa dạng cho bạn dễ dàng lựa chọn và thỏa sức mix, match với bất kỳ phong cách nào. Với đôi giày này bạn có thể chọn quần jeans với áo pull đơn giản. Bạn mix theo kiểu ton sur ton để mang tới sự hài hòa trong phong cách. Một gợi ý đáng lựa chọn cho các cặp đôi. Hướng dẫn chọn size Size Chiều dài chân (cm) 34.5 21.5 35 22.0 36 22.5 36.5 23.0 37 23.5 38 24.0 38.5 24.5 39 25.0 40 25.5 40.5 26.0 41 26.5 42 27.0 42.5 27.5 43 28.0 44 28.5 44.5 29.0 45 29.5 46 30.0 Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Sneaker Unisex Old Skool Vans - Vn000D3Hy28', 1800000, N'Kiểu dáng cổ điển Giày Sneaker Unisex Old Skool Vans VN000D3HY28 - Black/White là dòng giày được thiết kế đa dạng kiểu dáng bên thân giày. Kiểu dáng cổ điển, dễ vệ sinh, với đường may tỉ mỉ chắc chắn. Thiết kế thuận tiện vận động Sản phẩm giúp hỗ trợ cho bạn hoạt động, di chuyển linh hoạt hơn. Đa phần thiết kế của Vans ưu tiên bảo vệ đôi chân người dùng tạo nên độ chắc chắn và gắn kết hoàn hảo giữa đế và thân giày mang một vẻ liền khối. Thiết kế đế chống trơn trượt hiệu quả nên bạn có thể an tâm đi mưa. Dễ dàng kết hợp trang phục Phối màu cực kỳ đa dạng cho bạn dễ dàng lựa chọn và thỏa sức mix, match với bất kỳ phong cách nào. Chẳng hạn, phối với quần jeans, áo sơ mi hoặc áo thun đều được. Hướng dẫn chọn size Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Slip On Unisex Vans - Vn000Eyebww', 1400000, N'Kiểu dáng thời trang Giày Slip On Unisex Vans VN000EYEBWW - Black/White là một item cực phù hợp với những người mê thời trang classic hoặc hiện đại. Luôn là dòng sản phẩm được lòng khách hàng với thiết kế đơn giản, chưa bao giờ lỗi mốt và mang nét cổ điển hoàn hảo. Chất liệu cao cấp Được may tỉ mỉ, chắc chắn. Màu sắc bền theo thời gian sử dụng. Chất liệu mềm mịn, siêu bền, mang đến vẻ ngoài “high-end” cho sản phẩm. Thiết kế nâng niu bàn chân bạn Sản phẩm giúp hỗ trợ cho bạn hoạt động, di chuyển linh hoạt hơn. Đa phần thiết kế của Vans ưu tiên bảo vệ đôi chân tạo nên độ chắc chắn và gắn kết hoàn hảo giữa đế và thân giày mang một vẻ liền khối. Dễ dàng phối với quần áo Cập nhật màu sắc theo mùa và theo xu hướng. Cho bạn nhiều sự lựa chọn theo phong cách và cá tính của mình. Với đôi giày này bạn có thể chọn quần jeans với áo pull đơn giản. Bạn mix theo kiểu tone xuyệt tone để mang tới sự hài hòa trong phong cách. Hướng dẫn chọn size Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Slip On Unisex Vans - Vn000Eyeblk', 1400000, N'Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Vans Authentic Sf Abalone Vn0A5Hypaxq', 1500000, N'Giày Vans The Authentic SF Abalone kết hợp kiểu dáng đế thấp đặc trưng với phong cách Vans Surf SF để tạo ra một phong cách buộc dây thoải mái. Phần trên giày được làm bằng vải Canvas, vải gót giày mềm mại cho phép đi dẫm gót. Đôi giày cổ điển này cũng bao gồm đế lót trong UltraCush Lite để đệm chấm tốt hơn, nhẹ hơn và linh hoạt hơn. Đi kèm theo đó đế ngoài được làm bằng cao su bền đặc trưng của Vans. Chú ý khi sử dụng: Tránh phơi giày dưới trời nắng gắt, chỉ nên phơi ở nơi thoáng mát để giày khô một cách tự nhiên. Không nên sử dụng máy sấy để làm khô sản phẩm. Nếu không những phần bằng cao su sẽ dễ bị ngã vàng, bị giòn và hư tổn. Tránh để sản phẩm tiếp xúc với hóa chất, keo hoặc những vật sắc nhọn. Nếu sản phẩm để lâu không sử dụng, nên làm sạch, đem phơi khô, sau đó dùng giấy bao bọc cẩn thận rồi để nơi khô ráo. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Vans Classic Slip-On Eco Theory - Vn000Xg8As1', 1600000, N'Vans Tôn Vinh Ngày Trái Đất Với Bộ Sưu Tập Eco Positivity Bộ sưu tập truyền năng lượng sáng tạo và hành động bảo vệ môi trường cho các thế hệ trong tương lai Vans, thương hiệu giày thể thao nhà trượt ván tự hào ra mắt Bộ sưu tập Eco Positivity nhằm hưởng ứng và tôn vinh Ngày Trái Đất. Hiểu được vấn đề mà môi trường đang bị tác động nặng về và lấy cảm hứng từ phong trào toàn cầu hiện nay. Vans, một lần nữa trở lại mạnh mẽ hơn bao giờ hết trên đường đua thời trang bền vững, xu hướng của tương lai. Tiếp tục đẩy mạnh việc truyền cảm hứng trong phong trào sử dụng đồ dùng “xanh”, vật liệu tái chế và thân thiện với môi trường, cùng tạo ra một mô hình thời trang ngày càng bền vững hơn trong tương lai. Bộ sưu tập lần này là một sự bùng nổ lớn của nhà Vans vì đa dạng mẫu mã từ giày đến phụ kiện. Bộ sưu tập Eco Positivity kết hợp các yếu tố của chất liệu hữu cơ và tái chế vào cả giày dép và quần áo. Bảng thành phần chính góp phần cấu thành nên bộ sưu tập bao gồm: 48% bông hữu cơ, 47% cây gai dầu. Chất liệu: Bông hữu cơ, Cây gai dầu Huớng dẫn bảo quản: Tránh mang sản phẩm khi trời mưa hoặc thời tiết xấu để chúng không bị ướt dẫn đến bong tróc. Cất giữ sản phẩm ở nơi thoáng mát để giữ gìn chất lượng của sản phẩm ở mức tốt nhất. Lau chùi sản phẩm thường xuyên để tránh bụi. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Chuck 70 Natural White | Giày Converse Trắng 1970S Canvas', 2050000, N'Tên Sản Phẩm: Chuck 70 Natural White Thương hiệu: Converse Xuất xứ thương hiệu: Mỹ Nhà Phân Phối: CTY TNHH MAGNA MANAGEMENT ASIA (MMA) Chất liệu: Vải canvas Giới tính: Unisex ️Sản phẩm bán ra luôn đầy đủ các phụ kiện kèm theo: box - giấy gói - túi xách. ️Hàng chính hãng 100%. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball Xp V200 Mẫu Mới', 389000, N'Giày cầu lông , bóng chuyền, giày pickleball XP - V200 Th.hiệu: XP Đạt tiêu chuẩn: Hàng Việt Nam chất lượng cao Mã SP: XP - V200 Thông tin chi tiết: - Giày thể thao XP V200 là loại giày làm bằng chất liệu PU leather, Eva có kiểu dáng thể thao, bền, đẹp, nhẹ. Giúp cho việc di chuyển nhẹ nhàng, linh hoạt. - Đế giày làm Rubber có độ ma sát tuyệt đối, chống trơn trượt hoàn hảo. - Form giày ôm, tạo cảm giác dễ chịu cho đôi chân - Màu sắc: Trắng - Xanh Lục - Xanh Dương - Đủ size từ 36-44 cho cả nam và nữ Hướng dẫn chọn size: chi tiết xem bảng trên ảnh sản phẩm Hướng dẫn bảo quản: Không nên dùng nhiệt độ cao để làm khô giày. Khi giày bị ướt có thể lau hoặc giặt nhẹ với nước. Khuyến cáo thay giày khi các chi tiết gờ nổi ở đế giày bị mòn sau khi đạp đinh hoặc lớp da bên ngoài bị rách. #giay #giaythethao #giaycaulongxp #giayxp #giaycaulong #caulong #thethao #giayxpa #giaycaulongxpa #giaybongchuyen#Giaypickleball#pickleballGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Cầu Lông, Pickleball Xp V200 Nam/Nữ Size 36-44 Chơi Trên Mọi Mặt Sân', 369000, N'Giày cầu lông , bóng chuyền XP - V200 Thương hiệu: XP Đạt tiêu chuẩn: Hàng Việt Nam chất lượng cao Mã SP: XP - V200 Thông tin chi tiết: - Giày thể thao XP V200 là loại giày làm bằng chất liệu PU leather, Eva có kiểu dáng thể thao, bền, đẹp, nhẹ. Giúp cho việc di chuyển nhẹ nhàng, linh hoạt. - Đế giày làm Rubber có độ ma sát tuyệt đối, chống trơn trượt hoàn hảo. - Form giày ôm, tạo cảm giác dễ chịu cho đôi chân - Màu sắc: Trắng - Xanh Lục - Xanh Dương - Đủ size từ 36-44 cho cả nam và nữ Hướng dẫn chọn size: chi tiết xem bảng trên ảnh sản phẩm Hướng dẫn bảo quản: Không nên dùng nhiệt độ cao để làm khô giày. Khi giày bị ướt có thể lau hoặc giặt nhẹ với nước. Khuyến cáo thay giày khi các chi tiết gờ nổi ở đế giày bị mòn sau khi đạp đinh hoặc lớp da bên ngoài bị rách. #giay #giaythethao #giaycaulongxp #giayxp #giaycaulong #caulong #thethao #giayxpa #giaycaulongxpa #giaybongchuyen#Giaypickleball#pickleballGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 4, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bata Thượng Đình Trắng Sọc Xanh Tặng Kèm Tất Đá Bóng', 100000, N'Giầy bóng chuyền Thượng Đình Nam (trắng kẻ sọc xanh) là loại giày làm bằng chất liệu vải có kiểu dáng thể thao,bền, đẹp, nhẹ. Giúp công việc di chuyển nhẹ nhàng, linh hoạt, dễ chịu hơn cho đôi chân, không tạo cảm giác khó chịu. Đặc điểm: Nhà sản xuất : Thượng ĐìnhChất liệu: vải thôMàu sắc: màu trắng kẻ sọc xanhĐế giày: cao su tổng hợp chống trơn trượtThân giầy làm từ lớp lót bôngThích hợp chơi bóng chuyền,đá bóng,đi bộ,à có thể tham gia các hoạt động ngoài trờiSản phẩm được sản xuất theo HTQLCL &amp MT đạt tiêu chuẩn: ISO 9001:2000 - ISO 14001:2004.Sản phẩm được công nhận là hàng Việt Nam chất lượng cao. Hướng dẫn chọn size: UK USA EURO Centimet foot (cm) 3.5 4 36 22 4 4.5 37 22.5 4.5 5 37.5 23 5 5.5 38 23.5 5.5 6 38.5 24 6 6.5 39.5 24.5 6.5 7 40 25 7 7.5 40.5 25.5 7.5 8 41.5 26 8 8.5 42 26.5 8.5 9 42.5 27 9 9.5 43 27.5 9.5 10 44 28 10 10.5 44.5 28.5 10.5 11 45 29 11 11.5 45.5 29.5 Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball, Cầu Lông Xp V200', 369000, N'Giày cầu lông , bóng chuyền XP - V200 Thương hiệu: XP Đạt tiêu chuẩn: Hàng Việt Nam chất lượng cao Mã SP: XP - V200 Thông tin chi tiết: - Giày thể thao XP V200 là loại giày làm bằng chất liệu PU leather, Eva có kiểu dáng thể thao, bền, đẹp, nhẹ. Giúp cho việc di chuyển nhẹ nhàng, linh hoạt. - Đế giày làm Rubber có độ ma sát tuyệt đối, chống trơn trượt hoàn hảo. - Form giày ôm, tạo cảm giác dễ chịu cho đôi chân - Màu sắc: Trắng - Xanh Lục - Xanh Dương - Đủ size từ 36-44 cho cả nam và nữ Hướng dẫn chọn size: chi tiết xem bảng trên ảnh sản phẩm Hướng dẫn bảo quản: Không nên dùng nhiệt độ cao để làm khô giày. Khi giày bị ướt có thể lau hoặc giặt nhẹ với nước. Khuyến cáo thay giày khi các chi tiết gờ nổi ở đế giày bị mòn sau khi đạp đinh hoặc lớp da bên ngoài bị rách. #giay #giaythethao #giaycaulongxp #giayxp #giaycaulong #caulong #thethao #giayxpa #giaycaulongxpa #giaybongchuyen#Giaypickleball#pickleballGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Tennis Mới Nhất 3 Màu Nổi Bật', 600000, N'Giày Tennis Mới Nhất 3 Màu Nổi Bật Màu : Trắng sọc đỏ , trắng sọc xanh , trắng sọc đen đế giày được may toàn bộ quanh mũi giày và gót nên rất chắc chắn. Size: 38 - 44 chất liệu Cao su thiên nhiên Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Cầu Lông, Bóng Chuyền Vhd Sói Đầu Đàn Cổ Thấp Infiniti - Hàng Công Ty', 559000, N'Hàng Công ty chất lượng cao - Hiệu Sói đầu đàn Infiniti cổ thấp Chất liệu hàng đầu việt nam, ko thua kém gì với các thương hiệu hàng đầu khác. Phù hợp với mọi lứa tuổi và đối tượng nam, nữ chơi thể thao ưu vận động...trên các bề mặt sân khác nhau như: bê tông, đất nện, sàn thi đấu...v...v... - Thân giày bằng da PU mật độ cao giúp bền bỉ chắc chắn - Đế giày đế kếp 2 lớp: + Lớp đế giữa bằng xốp Eva cao cấp, giúp bật nhảy và tiếp đất một cách nhanh chóng và thoải mái nhất + Lớp đế giữ êm và giày dặn với độ đàn hồi cao giúp khi tiếp đất sẽ giảm chấn tối đa lực tác động lên các khớp chân giúp bảo vệ khớp chân một cách hoàn hảo + Đế ngoài bằng cao su non tổng hợp chất liệu với các ưu điểm là bám mặt sân rất tốt, tạo cảm giác an toàn và nhanh nhạy trong khi di chuyển + đặc biệt chất liệu cao su non cao cấp giúp giày có độ bền khá tốt ngay cả khi chơi bóng trên sân betong - Chúng tôi cam kết chất lượng được đặt lên hàng đầu, mọi cảm nhận được đánh giá trực tiếp từ khách hàng đã mua và sử dụng –Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Tennis Nam Nữ', 600000, N'Giày Tennis Chí Phèo là sự lựa chọn tốt cho người chơi tennis thực thụ.Dòng giày tennis TN046 này được đánh giá cao về mẫu mã, chất lượng sử dụng, đặc biệt là độ êm và độ vừa vặn.Ở phiên bản giày tennis nam nữ này trang bị một hệ thống hỗ trợ phần giữa bàn chân và đệm gót giúp chân vững chãi và không bị lật ngay cả khi di chuyển đổi hướng bất ngờ. Gót chân cũng sẽ cảm thấy độ êm ái với miếng lót ôm lấy gan bàn chân.Chất liệu da PU tổng hợp kết hợp lưới ở phần mặt trên của giầy tạo cảm giác thoáng mát, ở 2 bên cùng phần cổ chân được tăng cường lớp đệm.Mũi giày có tác dụng bảo vệ ngón chân khi di chuyển miết mũi chân xuống mặt sân. Giày rất mềm nên có thể cảm thấy tự nhiên ngay trong lần xỏ giày ra sân đầu tiên.Đế giày tennis chi phèo được làm bằng chất liệu cao su cao cấp, thiết kết với các rãnh xương cá chống trơn trượt và đặc biệt là độ bám sân tốt.Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 4, 4)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Đá Thể Thao Chính Hãng Wikaaa Flash Xanh Biển', 315000, N'- Đinh dăm bám sân tránh trơn trượt ngay cả khi trời mưa - Lót giầy êm ái giúp cố định chân tốt - Chất liệu da công nhiệp - Đường kim mũi chỉ sắc nét - Tiếp xúc bóng tốt, đã đượ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....Sản phẩm này là tài sản cá nhân được bán bởi Nhà Bán Hàng Cá Nhân và không thuộc đối tượng phải chịu thuế GTGT. Do đó hoá đơn VAT không được cung cấp trong trường hợp này.', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Nam, Giày Chạy Bộ Đế Êm Nhẹ, Thoáng Khí Đế Cao Su Đúc, Chống Trơn Trượt Hạn Chế Mòn – Bee Gee – Gna1022B', 430000, N'Giày thể thao nam - nữ thời trang, giày chạy bộ nam ôm chân thoáng khí Giày được thiết kế đẹp mắt, có tính thẩm mỹ cao Thiết kế vải cao cấp mềm, thoáng khí Mũi giày ôm theo dáng bàn chân, không gây khó chịu trong lúc di chuyển Đế giày cao su đúc mềm mại, chất liệu tự nhiên, được thiết kế để tăng độ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Đá Bóng - Pmcv', 184000, N'THUỘC TÍNH SẢN PHẨM Chất liệu: Simili, Plastic. Độ cao: từ 7 - 10 cm. Giới tính sử dụng: Nam &amp nữ. CHI TIẾT SẢN PHẨM Giày Đá Bóng PMCV Đã May Đế Chất liệu: Simili Đế: Nhựa Size: 37 - 43 Màu: Vàng Chanh, Cam, xanh dương Sản phẩm như hình Có thể đổi trả nếu sai sản phẩm hoặc lỗi sản phẩm Vui lòng kiểm tra sản phẩm trước khi nhận hàng Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Đá Bóng Futsanl 004', 215000, N'Giày đá bóng futsal CP004F cho độ bám sàn tốt cũng như có độ bền cùng độ dẻo dai cao, là chọn lựa lý tưởng của những bạn nam yêu thích thể thao. Đặc biệt, thiết kế chủ đạo màu trắng bắt mắt cùng logo ấn tượng, làm toát lên phong cách mạnh mẽ của cầu thủ bóng đá. Thân giày đá banh Futsal được làm từ vải da PU cao cấp, bề mặt được may nhiều đường chỉ tỉ mỉ tăng độ bềnh cho đôi giày futsal này lên rất cao.Màu trắng chủ đạo điểm xuyết là các đường sọc mạnh mẽ màu xanh navi nổi bật vô cùng thời trang. Giày đá bóng futsal CP004F cho độ bám sàn tốt cũng như có độ bền cùng độ dẻo dai cao, là chọn lựa lý tưởng của những bạn nam yêu thích thể thao. Đặc biệt, thiết kế chủ đạo màu trắng bắt mắt cùng logo ấn tượng, làm toát lên phong cách mạnh mẽ của cầu thủ bóng đá. Thân giày đá banh Futsal được làm từ vải da PU cao cấp, bề mặt được may nhiều đường chỉ tỉ mỉ tăng độ bềnh cho đôi giày futsal này lên rất cao.Màu trắng chủ đạo điểm xuyết là các đường sọc mạnh mẽ màu xanh navi nổi bật vô cùng thời trang.Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Đá Banh Cổ Cao 044Ccdd', 184000, N'Giày Đá Banh Cổ Cao 044CCDD Chất liệu: Da PU và Đế Cao Su Tổng Hợp Đã may toàn bộ đế Màu: Đen Đỏ Sản phẩm như hình Có thể đổi trả nếu sai sản phẩm hoặc lỗi sản phẩm Vui lòng kiểm tra sản phẩm trước khi nhận hàng. Size: 37 - 43 Size 37 chân dài :20.5 - 21.4cm Size 38 chân dài :21.5 - 22.4cm Size 39 chân dài: 22.5 - 23.4cm Size 40 chân dài: 23.5 - 24.4cm Size 41 chân dài: 24.5 - 25.4 cm Size 42 chân dài: 25.5 - 26.4 cm Size 43 chân dài: 26.5 - 27.4 cm Thân giày đá banh cỏ nhân tạo được làm từ da PU cao cấp, bề mặt da nhám cho độ bám banh và cảm giác bóng tốt hơn. Bên cạnh đó, lớp da được may nhiều đường chỉ tỉ mỉ và dày hơn cho độ cứng cáp và chịu lực của da cao hơn. Phần lõi trong đôi giày đá banh sân 11 người là lớp vải mềm giúp thấm hút mồ hôi và tạo sự thông thoáng cho đôi chân, không gây mùi khó chịu khi sử dụng. Chất liệu cao su thiên nhiên tạo sự đàn hồi nhất định cho đôi giày, mang đến cảm giác êm ái, thoải mái khi sử dụng sản phẩm. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Biti''s Hunter Nam (40-44)869K', 819000, N'Đế giày Ngay từ cái nhìn đầu tiên, mọi người mua đều ấn tượng với phần đế làm từ chất liệu cao su. Biti’s ưu tiên lựa chọn vật liệu cao su cao cấp, được chọn lọc và sản xuất theo đúng quy trình tiêu chuẩn chất lượng tốt nhất. Bên cạnh đó còn giữ nguyên những ưu điểm nổi bật không thể phủ nhận như độ bền cao, bảo đảm không bị biến dạng sau một thời gian sử dụng, giá thành phải chăng, có khả năng chống dầu và hóa chất cực tốt, dễ tạo hình… Không chỉ vậy, bên dưới mặt đế giày cao su còn được trang bị rãnh chống trượt dày đặc, giúp bảo đảm an toàn tối đa cho người dùng trong mọi chuyển động. Thân giày Quai giày Biti''s được sản xuất từ chất liệu Si Nubucks. Đây là vật liệu vô cùng quen thuộc ở hầu hết dòng giày thể thao mà thương hiệu Biti’s phát triển từ trước đến nay. Ưu điểm nổi bật của Si Nubucks là tuổi thọ cao, mang lại cảm giác như da thật, ít bị bong tróc khi tiếp xúc với nước, có khả năng kháng nước, bảo đảm mềm mịn và êm ái. Phối màu tinh tế, đẹp mắt để người dùng dễ dàng mix-and-match trang phục theo sở thích. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Đá Banh Wika Tiger Tgx - Đế Tf', 235000, N'Trong thiết kế giày bóng đá Wika TGX, việc sử dụng những hoạ tiết vằn hổ được bố trí quanh thân giày không chỉ tạo nên một nét riêng với hoạ tiết độc đáo mà còn là một cách để truyền tải một thông điệp về sự mạnh mẽ và quyết đoán trong mọi trận đấu. Sự linh hoạt của hổ cũng được ví với sự linh hoạt và nhanh nhẹn của người chơi bóng đá trên sân cỏ. Và tiếng gầm của hổ chính là lời khẳng định vị thế của mình – kẻ chiến thắng trên mọi đấu trường Việc lấy cảm hứng từ hình tượng Hổ trong thiết kế giày bóng đá Wika TGX khẳng định phong cách mạnh mẽ của cầu thủ cùng thông điệp sâu sắc về sức mạnh và sự kiên định Công nghệ và thiết kế – Giày bóng đá Wika TGX được làm từ chất liệu Da PU cao cấp: Sự linh hoạt và độ bền của chất liệu da PU kết hợp với cấu trúc dập nổi mang lại sự chắc chắn và bền đẹp cho đôi giày. Đặc biệt, với tính chất mỏng nhẹ của, mẫu giày này không chỉ giúp bạn cảm nhận bóng dễ dàng hơn mà còn giảm thiểu sự mất sức trong trận đấu. – Lưỡi gà rời, ôm cổ chân vừa vặn, thoải mái: Thiết kế lưỡi gà rời giúp cố định chân một cách chắc chắn, đồng thời mang lại cảm giác thoải mái và dễ chịu cho người sử dụng. – Upper với nhiều đường may tỉ mỉ: Việc sử dụng nhiều đường may tỉ mỉ không chỉ tăng tính thẩm mỹ mà còn tăng ma sát và kiểm soát bóng, giúp bạn có thể điều khiển quỹ đạo bóng như ý. – Trọng lượng giày nhẹ: Trọng lượng nhẹ giúp bạn cảm thấy thoải mái và linh hoạt trong mọi tình huống trên sân cỏ, từ việc bứt tốc đến các động tác kỹ thuật. – Đế cao su bền bỉ khâu full với đinh TF thiết kế thông minh: Thiết kế đế cao su bền bỉ và đinh TF thông minh giúp tăng độ bám dính và ma sát, giảm thiểu tối đa nguy cơ trơn trượt, đồng thời đảm bảo sự ổn định và an toàn cho cầu thủ. – Form giày thiết kế phù hợp với bàn chân người Việt: Form giày được tinh chỉnh để phù hợp với bàn chân của người Việt Nam, mang lại cảm giác ôm chân hoàn hảo và chắc chắn, tạo điều kiện tối ưu cho bạn trong mỗi trận đấu và buổi tập luyện. – Hoạ tiết vằn hổ nổi bật và được bố trí xung quanh giày: Những đường vằn hổ được bố trí tỉ mỉ xung quanh giày tạo điểm nhấn nghệ thuật và sự khác biệt ngay từ cái nhìn đầu tiên – Logo hổ sắc nét và bền màu ở phần thân giày là điểm nhấn thú vị trên đôi giày của bạn. Sự kết hợp giữa hoạ tiết vằn hổ và logo hổ tạo nên một sự hài hòa và phá cách trong thiết kế.Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Biti''s Nam 869K(40-44)', 819000, N'Giày Thể Thao Nam hiện là một trong những mẫu giày thể thao được đông đảo khách hàng tin tưởng . Bởi lẽ, không chỉ sở hữu kiểu dáng năng động và nam tính, sản phẩm còn có chất lượng đế - quai cao cấp, độ bền bỉ cao. Đế giày Ngay từ cái nhìn đầu tiên, mọi người mua đều ấn tượng với phần đế làm từ chất liệu cao su. ưu tiên lựa chọn vật liệu cao su cao cấp, được chọn lọc và sản xuất theo đúng quy trình tiêu chuẩn chất lượng tốt nhất. Bên cạnh đó còn giữ nguyên những ưu điểm nổi bật không thể phủ nhận như độ bền cao, bảo đảm không bị biến dạng sau một thời gian sử dụng, giá thành phải chăng, có khả năng chống dầu và hóa chất cực tốt, dễ tạo hình… Không chỉ vậy, bên dưới mặt đế giày cao su còn được trang bị rãnh chống trượt dày đặc, giúp bảo đảm an toàn tối đa cho người dùng trong mọi chuyển động. Thân giày Quai giày được sản xuất từ chất liệu Si Nubucks. Ưu điểm nổi bật của Si Nubucks là tuổi thọ cao, mang lại cảm giác như da thật, ít bị bong tróc khi tiếp xúc với nước, có khả năng kháng nước, bảo đảm mềm mịn và êm ái. Phối màu tinh tế, đẹp mắt để người dùng dễ dàng mix-and-match trang phục theo sở thích. Màu sắc Màu sắc thực tế có sự chênh lệch 3 - 5 % tùy theo điều kiện ánh sáng. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Bàn Cầu Lông Asics Rivre Cs Chính Hãng - Trắng Xanh - Chống Lật, Bám Sân, Thoáng Khí, Bền Bỉ', 1600000, N'*Giày Cầu Lông Bóng Bàn Chính Hãng Asics Trắng Đen Rivre Cs - Hãng Asics Đến Từ Nhật Bản - Giày có cấu trúc thông gió kì diệu giúp xả hết không khí nóng và ẩm trong giày khi tập thể dục - Giày ôm sát vào chân tránh tình trạng bị tụt giày khi chạy - Giày Asics có lớp đệm ở gót chân giúp tự động điều chỉnh vừa khít với các kích cỡ chân khác nhau đảm bảo thoải mái - Giày Asics Chất liệu đế giữa bằng Solyte giúp đệm chân lớn hơn và duy trì đệm tốt và khả năng phục hồi nhanh - Giày Asics có khả năng giảm sốc bảo vệ đôi chân khỏi các chân thương trong quá trình luyện tập vất vả - Thiết kế đế cao su với cấu trúc 3 lớp và các rãnh ở đế giúp chống trượt, uốn cong dễ dàng *CAM KẾT CỦA BIS SPORT - Sản Phẩm Giống Hình 100% - Xuất Xứ: Trung Quốc - Cửa Hàng Thể Thao Chuyên Nghiệp BIS SPORT - Địa Chỉ : 256A Nguyễn Văn Luông, Phường 11, Quận 6, TPHCM - Chất Lượng Sản Phẩm Đúng Như Mô Tả - Giao Hàng Nhanh Toàn Quốc - Shop Chịu Hoàn Toàn Chi Phí Đổi Trả Nếu Gửi Sai Hàng #giaybongbanassicshcm #giaycaulongassicshcm #asicschinhhang #asics #giaybongbanassics#giaybcaulongassicsGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Đá Bóng Nam Wika Tiger Tgx - Chính Hãng', 235000, N'Trong thiết kế giày bóng đá Wika TGX, việc sử dụng những hoạ tiết vằn hổ được bố trí quanh thân giày không chỉ tạo nên một nét riêng với hoạ tiết độc đáo mà còn là một cách để truyền tải một thông điệp về sự mạnh mẽ và quyết đoán trong mọi trận đấu. Sự linh hoạt của hổ cũng được ví với sự linh hoạt và nhanh nhẹn của người chơi bóng đá trên sân cỏ. Và tiếng gầm của hổ chính là lời khẳng định vị thế của mình – kẻ chiến thắng trên mọi đấu trường Việc lấy cảm hứng từ hình tượng Hổ trong thiết kế giày bóng đá Wika TGX khẳng định phong cách mạnh mẽ của cầu thủ cùng thông điệp sâu sắc về sức mạnh và sự kiên định Công nghệ và thiết kế – Giày bóng đá Wika TGX được làm từ chất liệu Da PU cao cấp: Sự linh hoạt và độ bền của chất liệu da PU kết hợp với cấu trúc dập nổi mang lại sự chắc chắn và bền đẹp cho đôi giày. Đặc biệt, với tính chất mỏng nhẹ của, mẫu giày này không chỉ giúp bạn cảm nhận bóng dễ dàng hơn mà còn giảm thiểu sự mất sức trong trận đấu. – Lưỡi gà rời, ôm cổ chân vừa vặn, thoải mái: Thiết kế lưỡi gà rời giúp cố định chân một cách chắc chắn, đồng thời mang lại cảm giác thoải mái và dễ chịu cho người sử dụng. – Upper với nhiều đường may tỉ mỉ: Việc sử dụng nhiều đường may tỉ mỉ không chỉ tăng tính thẩm mỹ mà còn tăng ma sát và kiểm soát bóng, giúp bạn có thể điều khiển quỹ đạo bóng như ý. – Trọng lượng giày nhẹ: Trọng lượng nhẹ giúp bạn cảm thấy thoải mái và linh hoạt trong mọi tình huống trên sân cỏ, từ việc bứt tốc đến các động tác kỹ thuật. – Đế cao su bền bỉ khâu full với đinh TF thiết kế thông minh: Thiết kế đế cao su bền bỉ và đinh TF thông minh giúp tăng độ bám dính và ma sát, giảm thiểu tối đa nguy cơ trơn trượt, đồng thời đảm bảo sự ổn định và an toàn cho cầu thủ. – Form giày thiết kế phù hợp với bàn chân người Việt: Form giày được tinh chỉnh để phù hợp với bàn chân của người Việt Nam, mang lại cảm giác ôm chân hoàn hảo và chắc chắn, tạo điều kiện tối ưu cho bạn trong mỗi trận đấu và buổi tập luyện. – Hoạ tiết vằn hổ nổi bật và được bố trí xung quanh giày: Những đường vằn hổ được bố trí tỉ mỉ xung quanh giày tạo điểm nhấn nghệ thuật và sự khác biệt ngay từ cái nhìn đầu tiên – Logo hổ sắc nét và bền màu ở phần thân giày là điểm nhấn thú vị trên đôi giày của bạn. Sự kết hợp giữa hoạ tiết vằn hổ và logo hổ tạo nên một sự hài hòa và phá cách trong thiết kế.Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Đá Banh Galaxy Chính Hãng', 339000, N'Xuất xứ: Việt Nam - Màu sắc: Navy, Xanh Ngọc, Hồng, Trắng, Bạc - Kích thước Size Chiều Dài Chân (Người Lớn) 39 230mm 40 240mm 41 250mm 42 260mm 43 265mm 44 270mm Lưu ý : Nếu chân là chân bè thì tăng thêm 1 size ( Chi tiết xem tại bản quy đổi kích thước ) THIẾT KẾ SẢN PHẨM CHẤT LIỆU MỚI: da TPU độ bền cao, chống thấm tốt, chịu được tác động mạnh LƯỠI GÀ LIỀN: sợi vải dệt cao cấp Knit mềm mại, co giãn, ôm chân CỔ GIÀY CO GIÃN ÊM ÁI: Với công nghệ Wi-Prosoft, tăng sự linh hoạt khi xoay chuyển, tăng cao độ vừa vặn. ĐỆM LÓT EVA TỐI ƯU: Êm ái, nâng đỡ bàn chân, tạo cảm giác trợ lực ĐỆM GÓT GIÀY Wi-CONTROL:Công nghệ giúp giày siêu nhẹ, tối ưu sự thoải mái và nâng đỡ linh hoạt ĐẾ GIÀY: khâu tỉ mỉ toàn bộ FORM GIÀY VỪA VẶN: thiết kế nhỏ gọn, ôm chân CAM KẾT VỚI KHÁCH HÀNG ️ Sản phẩm ( Giày Đá Bóng Chính Hãng Cho Sân Cỏ Nhân Tạo ) chúng tôi đảm bảo về CHẤT LIỆU cũng như HÌNH DÁNG, đầy đủ tem, mác, bao bì . Luôn tuân thủ đúng các quy trình quản lý chất lượng, đảm bảo chất lượng sản phẩm. ️ Hàng chính hãng 100% . Bảo hành 90 ngày với các lỗi do nhà sản xuất ️ Nếu có bất kì thắc mắc nào về sản phẩm và thương hiệu, mọi thông tin nhắn tin với chúng tôi để được giải đáp kịp thời LƯU Ý: Qúy khách vui lòng QUAY LẠI VIDEO KHI BÓC HÀNG. Shop sẽ chỉ hỗ trợ quý khách đổi trả sản phẩm nếu Shop giao sai hoặc thiếu hàng khi quý khách CÓ VIDEO BÓC HÀNG. Shop cảm ơn !Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Cầu Lông, Bóng Bàn Vhd Sói Đầu Đàn Infiniti Cổ Thấp - Chính Hãng', 559000, N'Hàng Công ty chất lượng cao - Hiệu Sói đầu đàn (Dòng thấp cổ)Chất liệu hàng đầu việt nam, ko thua kém gì với các thương hiệu hàng đầu khác. Phù hợp với mọi lứa tuổi và đối tượng nam, nữ chơi thể thao ưu vận động...trên các bề mặt sân khác nhau như: bê tông, đất nện, sàn thi đấu...v...v... - Thân giày bằng da PU mật độ cao giúp bền bỉ chắc chắn - Đế giày đế kếp 2 lớp: + Lớp đế giữa bằng xốp Eva cao cấp, giúp bật nhảy và tiếp đất một cách nhanh chóng và thoải mái nhất + Lớp đế giữ êm và giày dặn với độ đàn hồi cao giúp khi tiếp đất sẽ giảm chấn tối đa lực tác động lên các khớp chân giúp bảo vệ khớp chân một cách hoàn hảo + Đế ngoài bằng cao su non tổng hợp chất liệu với các ưu điểm là bám mặt sân rất tốt, tạo cảm giác an toàn và nhanh nhạy trong khi di chuyển + đặc biệt chất liệu cao su non cao cấp giúp giày có độ bền khá tốt ngay cả khi chơi bóng trên sân betong + Giày chuyên dụng có lớp lót đặc biệt riêng dày 1cm mà không hãng nào có giúp đôi giày êm lại càng êm hơn - Chúng tôi cam kết chất lượng được đặt lên hàng đầu, mọi cảm nhận được đánh giá trực tiếp từ khách hàng đã mua và sử dụng –Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Nam Biti''s Hunter Street Hsu000100Den (Đen)', 949000, N'Cùng nhau chào đón một thiết kế siêu mới và siêu hiện đại tới từ nhà Biti’s. Giày Thể Thao Nam Biti''s Hunter Street HSU000100 chính là một trong những lựa chọn hàng đầu của những con dân nghiện giày hiện nay. Cùng nhau tìm hiểu ngay dưới đây nhé! Đế giày Giày Thể Thao Nam Biti''s Hunter Street HSU000100 mang những chi tiết và đặc điểm nổi bật như sau: Đế Phylon nhẹ đàn hồi nặng chỉ 300g/chiếc. Mặt đế thiết kế tăng độ ma sát giúp vững chắc trên từng bước chân, mặc dù nhẹ hơn rất nhiều so với cao su truyền thống, nhưng rất dẻo dai, độ shore phù hợp, êm ái và nẩy tốt giúp bảo vệ và nâng đỡ đôi bàn chân mỗi khi sử dụng. Đế giữa (Midsole) chất liệu IP cao cấp, được ép nóng và định hình lạnh trong khuôn 3D để sở hữu độ đàn hồi tốt, độ bền cao, êm ái trong chuyển động. Thành đế cao giúp người dùng nâng chiều cao một cách tinh tế, ôm gọn và liên kết với thân giày. Với thiết kế lưới kháng khuẩn chất liệu Ortholite, thun cá sấu ngăn mùi, ép khuôn 3D và công nghệ 6 điểm massage lòng bàn chân khiến cho người dùng thoải mái vận động. Đế được làm từ chất liệu nhẹ, êm, mềm dẻo, chống nước, thông thoáng và được tính toán kỹ lưỡng trên bàn chân người dùng. Thân trên giày Với thiết kế đầy đủ dây giày, khách hàng có thể điều chỉnh tự do phù hợp với sự thoải mái của mình. Thiết kế cải thiện vải canva mềm mại, thông thoáng mà không gây hầm bí. Công nghệ đan 2 sợi: Nhẹ thoáng bền chặt, giữ đúng form dáng. Mang vẻ đẹp hiện đại, dễ dàng phối đồ trong nhiều hoàn cảnh ví dụ như đi chơi, đi dạo, Đường chỉ may chắc chắn, bền bỉ. Phần thân có các nét vẽ tự do, họa tiết lưỡi có màu sắc đẹp và logo của nhà Biti’s để trang trí trên giày. Màu sắc Hiện nay, sản phẩm có màu cam, màu đen và màu nâu, rất phù hợp với phong cách thể hiện và tinh thần của thiết kế này. Vì màn hình và điều kiện ánh sáng khác nhau, màu sắc thực tế của sản phẩm có thể chênh lệch khoảng 3-5%. Size giày Hiện nay với thiết kế này Biti’s cung cấp đầy đủ các size tương ứng với kích cỡ bàn chân của nam và nữ bao gồm size 35, size 36, size 37, size 38, size 39, size 40, size 41, size 42, size 43, size 44, size 45. Khách hàng nên đo chính xác kích cỡ bàn chân và so sánh với bảng size gợi ý từ Biti’s để chọn đôi giày ưng ý. Độ bền và bảo hành Sản phẩm được bảo hành trong vòng 3 tháng kể từ thời điểm mua hàng. Ngoài ra sản phẩm còn được bảo hành trọn đời với lỗi bong keo, đứt chỉ (vật tư của sản phẩm đủ điều kiện tái chế không bị rách,…) Đổi size trong vòng 7 ngày, đổi sản phẩm lỗi trong vòng 7 ngày, kể từ thời điểm mua hàng, nếu sản phẩm vẫn đáp ứng chính sách đổi trả. Điều kiện và quy định đổi trả, quý khách vui lòng tham khảo trên website chính thức. Tính năng và lợi ích nổi bật Thiết kế đẹp mắt, sở hữu những nét vẽ tự do đậm chất đường phố và hiện đại. Sản phẩm có màu sắc trẻ trung, năng động một cách riêng biệt. Chất liệu cao cấp mang đến sự thoải mái, êm ái cho người dùng. Thiết kế có dây giày dễ dàng điều chỉnh cho thoải mái. Đế giày có độ đàn hồi tốt, chống nước, chống trơn trượt trên nhiều địa hình, đảm bảo hiệu quả an toàn cho người sử dụng. Thích hợp với nhiều phong cách, có thể kết hợp với áo thun đen trắng, áo khoác bomber, quần jeans, Sản phẩm bao gồm Trong mỗi hộp giày của nhà Biti’s bạn sẽ nhận được: Hộp giày giấy bìa cứng cáp giúp bảo quản giày tốt hơn. Giày. Dây giày chắc chắn. Túi chống ẩm. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Biti''s Nam (39-44)', 315000, N'Sự thuận tiện của những mẫu giày lười nam là kiểu dáng đơn giản, lược bỏ dây buộc trên thân giày. Nhờ đó, người dùng thao tác lên chân rất nhanh gọn – xỏ chân vào là xong Độ co giãn bốn chiều cùng chất vải dệt mịn, mềm, êm ái giữ cho đôi chân không kích ứng, không đau nhức, co bóp hay lơi lỏng khỏi chiếc giày. Cách dệt đan chéo sợi vào nhau bện chặt tạo sự liên kết khăng khít, giữ cho mặt vải kín, không hở lọt khe, đảm bảo sự dày dặn, cứng cáp đủ để giữ phom dáng sản phẩm. Cấu trúc sợi dệt tại các vị trí khác nhau trên giày được làm khác nhau, mang đến điểm nhấn trang trí nổi bật cùng sự đảm bảo đúng mục đích thoáng khí khi lên chân. Mặt đế – nơi tiếp xúc trực tiếp nền đường được tạo hình khe rãnh để tăng khả năng ma sát, giúp giày bám dính tốt và tránh tình trạng trơn trượt gây chấn thương cho chân. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Biti''s Nam (39-44)', 315000, N'Sự thuận tiện của những mẫu giày lười nam là kiểu dáng đơn giản, lược bỏ dây buộc trên thân giày. Nhờ đó, người dùng thao tác lên chân rất nhanh gọn – xỏ chân vào là xong Độ co giãn bốn chiều cùng chất vải dệt mịn, mềm, êm ái giữ cho đôi chân không kích ứng, không đau nhức, co bóp hay lơi lỏng khỏi chiếc giày. Cách dệt đan chéo sợi vào nhau bện chặt tạo sự liên kết khăng khít, giữ cho mặt vải kín, không hở lọt khe, đảm bảo sự dày dặn, cứng cáp đủ để giữ phom dáng sản phẩm. Cấu trúc sợi dệt tại các vị trí khác nhau trên giày được làm khác nhau, mang đến điểm nhấn trang trí nổi bật cùng sự đảm bảo đúng mục đích thoáng khí khi lên chân. Mặt đế – nơi tiếp xúc trực tiếp nền đường được tạo hình khe rãnh để tăng khả năng ma sát, giúp giày bám dính tốt và tránh tình trạng trơn trượt gây chấn thương cho chân. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball Xp Xampo Vanta Mẫu Mới - Chính Hãng', 369000, N'Giày cầu lông , bóng chuyền XP - Xampo VantaThương hiệu: XP Đạt tiêu chuẩn: Hàng Việt Nam chất lượng cao Mã SP: XP - Xampo VantaThông tin chi tiết: - Giày thể thao XP Xampo Vanta là loại giày làm bằng chất liệu PU leather, Eva có kiểu dáng thể thao, bền, đẹp, nhẹ. Giúp cho việc di chuyển nhẹ nhàng, linh hoạt.- Đế giày làm Rubber có độ ma sát tuyệt đối, chống trơn trượt hoàn hảo. - Form giày ôm, tạo cảm giác dễ chịu cho đôi chân - Đủ size từ 36-44 cho cả nam và nữ Hướng dẫn chọn size: chi tiết xem bảng trên ảnh sản phẩm Hướng dẫn bảo quản: Không nên dùng nhiệt độ cao để làm khô giày. Khi giày bị ướt có thể lau hoặc giặt nhẹ với nước. Khuyến cáo thay giày khi các chi tiết gờ nổi ở đế giày bị mòn sau khi đạp đinh hoặc lớp da bên ngoài bị rách. #giay #giaythethao #giaycaulongxp #giayxp #giaycaulong #caulong #thethao #giayxpa #giaycaulongxpa #giaybongchuyen#Giaypickleball#pickleball Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 5)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Tennis/Pickleball Asics Gel Game 9 Cao Cấp - Trắng Xanh - Thiết Kế Thoáng Khí - Độ Bám Tối Ưu - Êm Ái - Bền Bỉ', 2139000, N'Giới thiệu tổng quan về Giày Asics Gel Game 9 Asics, một trong những thương hiệu hàng đầu trong lĩnh vực giày thể thao, luôn mang đến những sản phẩm chất lượng cao. Dòng Gel Game 9 là sự kế thừa và cải tiến từ những mẫu giày trước đó, tập trung vào sự thoải mái và hỗ trợ người chơi. Không chỉ phù hợp cho các trận đấu cường độ trung bình, đôi giày này còn lý tưởng cho những buổi tập luyện hàng ngày nhờ vào trọng lượng nhẹ, độ bền cao và giá cả hợp lý. Thông số kỹ thuật giày Asics GEL-RESOLUTION 9 Màu sắc: Xanh Dương Thiết kế PU và lưới cải tiến độ thoáng khí Đệm công nghệ GEL mang lại khả năng hấp thụ chấn động tuyệt vời Công nghệ TRUSSTIC cải tiến độ ổn định Size: 36 - 44 Ứng dụng: tennis, pickleball Thiết kế và chất liệu giày Asics Gel Game 9 Chất liệu cao cấp Giày Asics Gel Game 9 được chế tác từ các vật liệu tiên tiến để đảm bảo độ bền và sự thoải mái tối đa: Phần upper: Sử dụng lưới thoáng khí, giúp giữ cho bàn chân luôn khô thoáng, đặc biệt khi thi đấu hoặc tập luyện kéo dài. Đế ngoài cao su: Được gia cố để chống mài mòn, đảm bảo độ bám trên nhiều loại mặt sân như sân cứng hoặc sân đất nện. Thiết kế hiện đại Form giày ôm sát bàn chân nhưng không gây khó chịu, giúp người chơi cảm thấy chắc chắn trong từng bước di chuyển. Bên cạnh đó, sự đa dạng về màu sắc và phong cách thiết kế trẻ trung, hiện đại làm cho giày Gel Game 9 trở thành lựa chọn phù hợp với mọi đối tượng người chơi. Công nghệ tích hợp Giày Asics Gel Game 9 Một trong những điểm nổi bật của dòng giày Asics Gel Game 9 chính là các công nghệ tiên tiến được tích hợp để nâng cao hiệu suất và bảo vệ người chơi: Công nghệ GEL – Hấp thụ lực tối ưu Công nghệ GEL đặc trưng của Asics được đặt tại phần gót giày, giúp hấp thụ lực tác động trong mỗi bước chạy. Điều này giảm tải đáng kể cho khớp gối và bàn chân, đặc biệt khi phải di chuyển nhanh trên sân. Lợi ích: Hỗ trợ di chuyển nhẹ nhàng, êm ái. Giảm nguy cơ chấn thương khi tiếp đất mạnh. Trusstic System – Tăng độ ổn định Công nghệ Trusstic System được đặt ở phần giữa đế giày, giúp tăng độ cứng và độ ổn định khi di chuyển. Công nghệ này cực kỳ hữu ích trong các pha đổi hướng nhanh, đảm bảo người chơi luôn giữ được thăng bằng. Lợi ích: Tăng cường sự ổn định trong các pha đánh bóng. Hỗ trợ chuyển động ngang và dọc linh hoạt. Đế ngoài cao su AHAR – Độ bền vượt trội Đế ngoài giày sử dụng cao su AHAR (Asics High Abrasion Rubber), giúp chống mài mòn và tăng độ bám sân. Công nghệ này đảm bảo giày Gel Game 9 có thể sử dụng bền lâu, ngay cả khi chơi trên các mặt sân có độ mài mòn cao. Lợi ích: Bám sân tốt, giảm trượt chân. Phù hợp với mọi bề mặt sân, từ cứng đến đất nện.Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Chơi Thể Thao Pickleball Lefus L029', 629000, N'Thông tin cơ bản: - Tên sản phẩm: Giày cầu lông Lefus L029, mẫu bền bỉ, nhẹ, êm chân - Đối tượng sử dụng: nam, nữ - Chất liệu: + Thân giày được làm từ da PU kết hợp phối lưới, chất liệu da tổng hợp cực bền và chắc chắn, độ bóng của da tốt giúp người sử dụng dễ dàng lau chùi. Phần má trong giày (da sần và có lớp mài) giúp tăng độ bền, tăng khả năng chống mài mòn của giày khi sử dụng. + Đế giữa được làm từ EVA đàn hồi cao, TPU chống xoắn phẳng, sợi carbon ổn định. + Bên ngoài ngoài cấu tạo cao su mặc kháng. + Bên trong thiết kế mặt lưới thoáng khí nhiều lớp kết hợp vải mềm. - Thiết kế hình lục giác trên đế cao su non giúp đôi giày cầu lông Lefus L026 có độ bám sân cao hơn và nhẹ hơn so với vật liệu đế tiêu chuẩn. - Giữa đế giày đánh cầu lông được chèn một tấm Carbon tăng cường độ ổn định tối đa trong mọi bước di chuyển. - Form giày cứng cáp, chất liệu dễ dàng vệ sinh khi bụi bẩn, có thiết kế ôm chân và phù hợp với nhưng người có phần chân dài hơn cho với chiều ngang. - Nhiều màu sắc và kích cỡ mang đến sự lựa chọn đa dạng cho người sử dụng đặc biệt giày phù hợp cho các mặt sân thảm, sân gạch, sân bê tô Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'[Tăng 1 Size] Giày Pickleball Xp Xampo Max - Đế Kếp Chống Xoắn, Chơi Trên Mọi Mặt Sân - Size 36-44', 475000, N'1: THÂN GIÀY - Thân giày làm bằng da PU chống gãy chống nứt da trong quá trình sử dụng - Ngoài ra phần mũi giày được gia cố thêm tấm KPU chống mài mòn giúp mũi giày chắc chắn và bền bỉ hơn. - Phần gót có thanh cống lật cổ chân kéo dài từ sau gót tới hết phần mắt cá chân giúp bảo vệ cổ chân khi vận động 2: ĐẾ GIÀY - Đế giày sẽ được sản xuất trên công nghệ đế kép 2 lớp: + Lớp đế ngoài của giày làm từ cao su tổng hợp giúp tạo độ bền cao &amp khả năng bám tốt lẫn ma sát tốt trên mặt sân. + Lớp đế giữa sử dụng chất liệu Phylon được tạo ra bằng cách cho các hạt EVA dưới dạng nén vào khuôn, dưới nhiệt độ cao các hạt này sẽ giãn nở thành hình đế giữa. Ưu điểm của Phylon là nhẹ và rất đàn hồi. ĐẶC BIỆT MÃ Xampoo Max được gia cố thêm thanh Chống xoắn bằng thanh cacbon (TPU): Công nghệ này sử dụng một thanh Cacbon (TPU) nhẹ cứng và phẳng, đặt ở giữa đế, rộng bằng ½ phần giữa đế giày nối phần gót và gang bàn chân với tác dụng chống xoắn, chống vặn bàn chân trong khi di chuyển với tốc độ cao hoặc khi sử lý các pha đỡ bóng khó. Size từ 36-44 cho cả nam và nữ CHỌN TĂNG 1 SIZE SO VỚI BẢNG NÀY QUÝ KHÁCH NHÉ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball, Cầu Lông Xp Xampo Max Mẫu Mới Đế Kếp Chống Xoắn - Hàng Chính Hãng', 469000, N'Công ty TNHH TP – Việt nam, là công ty chuyên sx và kinh doanh các sản phẩn da giày lớn nhất VN, với kinh nghiêm hơn 30 năm sản xuất giày Bảo hộ lao động (thương hiệu XP) và là đơn vị gia công cho các hãng giày nổi tiếng như Zr, Man-go….. với yêu cầu về chất lượng cực kỳ khắt khe. Nhận thấy tiềm năng nhà máy sẵn có dây truyền sản xuất hiện đại bậc nhất Việt Nam, hàng nghàn công nhận tay nghề cao và công nghệ được cập nhật mới thường xuyên, Công ty đã cho ra mắt dòng giày thể thao XP chuyên dụng chơi cầu lông, Bóng chuyền, Bóng bàn, Pickleball … Mặc dù không được đánh giá quá cao về độ cao cấp nhưng các sản phẩm được làm ra nhận được nhiều sự khen ngợi về độ bền bỉ, êm nhẹ và giá cả phải chăng (các mã đã được khách hàng tin tưởng trên thị trường thời gian qua như XPCL03, cl06, cl09…..) thích hợp sử dụng trong cầu lông phong trào, bóng chuyền, bóng bàn… Đặc biệt sản phẩm mới được cho ra mắt vừa qua chính là mẫu giày Pickleball Xampo Max - Thiết kế thể thao, nổi bật, mạnh mẽ và chắc chắn tạo nên sự bắt mắt ngay từ cái nhìn đầu tiên. Sau đây là một số chia sẻ về những công nghệ tuyệt vời đó: 1: THÂN GIÀY - Thân giày làm bằng da PU chống gãy chống nứt da trong quá trình sử dụng - Ngoài ra phần mũi giày được gia cố thêm tấm KPU chống mài mòn giúp mũi giày chắc chắn và bền bỉ hơn. - Phần gót có thanh cống lật cổ chân kéo dài từ sau gót tới hết phần mắt cá chân giúp bảo vệ cổ chân khi vận động 2: ĐẾ GIÀY - Đế giày sẽ được sản xuất trên công nghệ đế kép 2 lớp: + Lớp đế ngoài của giày làm từ cao su tổng hợp giúp tạo độ bền cao &amp khả năng bám tốt lẫn ma sát tốt trên mặt sân. + Lớp đế giữa sử dụng chất liệu Phylon được tạo ra bằng cách cho các hạt EVA dưới dạng nén vào khuôn, dưới nhiệt độ cao các hạt này sẽ giãn nở thành hình đế giữa. Ưu điểm của Phylon là nhẹ và rất đàn hồi. ĐẶC BIỆT MÃ Xampoo Max được gia cố thêm thanh Chống xoắn bằng thanh cacbon (TPU): Công nghệ này sử dụng một thanh Cacbon (TPU) nhẹ cứng và phẳng, đặt ở giữa đế, rộng bằng ½ phần giữa đế giày nối phần gót và gang bàn chân với tác dụng chống xoắn, chống vặn bàn chân trong khi di chuyển với tốc độ cao hoặc khi sử lý các pha đỡ bóng khó. Size từ 36-44 cho cả nam và nữ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball, Cầu Lông Xp Xampo Max Mẫu Mới - Chính Hãng', 469000, N'Cty TNHH Thành Phát – Việt nam, là cty chuyên sx và kinh doanh các sản phẩn da giày lớn nhất VN, với kinh nghiêm hơn 30 năm sản xuất giày Bảo hộ lao động (thương hiệu XP) và là đơn vị gia công cho các hãng giày nổi tiếng như Zr, Man-go….. với yêu cầu về chất lượng cực kỳ khắt khe. Nhận thấy tiềm năng nhà máy sẵn có dây truyền sản xuất hiện đại bậc nhất Việt Nam, hàng nghàn công nhận tay nghề cao và công nghệ được cập nhật mới thường xuyên, Công ty đã cho ra mắt dòng giày thể thao XP chuyên dụng chơi cầu lông, Bóng chuyền, Bóng bàn, Pickleball … Mặc dù không được đánh giá quá cao về độ cao cấp nhưng các sản phẩm được làm ra nhận được nhiều sự khen ngợi về độ bền bỉ, êm nhẹ và giá cả phải chăng (các mã đã được khách hàng tin tưởng trên thị trường thời gian qua như XPCL03, cl06, cl09…..) thích hợp sử dụng trong cầu lông phong trào, bóng chuyền, bóng bàn… Đặc biệt sản phẩm mới được cho ra mắt vừa qua chính là mẫu giày Pickleball Xampo Max - Thiết kế thể thao, nổi bật, mạnh mẽ và chắc chắn tạo nên sự bắt mắt ngay từ cái nhìn đầu tiên. Sau đây là một số chia sẻ về những công nghệ tuyệt vời đó: 1: THÂN GIÀY - Thân giày làm bằng da PU chống gãy chống nứt da trong quá trình sử dụng - Ngoài ra phần mũi giày được gia cố thêm tấm KPU chống mài mòn giúp mũi giày chắc chắn và bền bỉ hơn. - Phần gót có thanh cống lật cổ chân kéo dài từ sau gót tới hết phần mắt cá chân giúp bảo vệ cổ chân khi vận động 2: ĐẾ GIÀY - Đế giày sẽ được sản xuất trên công nghệ đế kép 2 lớp: + Lớp đế ngoài của giày làm từ cao su tổng hợp giúp tạo độ bền cao &amp khả năng bám tốt lẫn ma sát tốt trên mặt sân. + Lớp đế giữa sử dụng chất liệu Phylon được tạo ra bằng cách cho các hạt EVA dưới dạng nén vào khuôn, dưới nhiệt độ cao các hạt này sẽ giãn nở thành hình đế giữa. Ưu điểm của Phylon là nhẹ và rất đàn hồi. ĐẶC BIỆT MÃ Xampoo Max được gia cố thêm thanh Chống xoắn bằng thanh cacbon (TPU): Công nghệ này sử dụng một thanh Cacbon (TPU) nhẹ cứng và phẳng, đặt ở giữa đế, rộng bằng ½ phần giữa đế giày nối phần gót và gang bàn chân với tác dụng chống xoắn, chống vặn bàn chân trong khi di chuyển với tốc độ cao hoặc khi sử lý các pha đỡ bóng khó. Size từ 36-44 cho cả nam và nữ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball, Cầu Lông Xp Xampo Max Mẫu Mới - Đế Kếp 2 Lớp + Thanh Chống Xoắn - Chính Hãng', 475000, N'1: THÂN GIÀY - Thân giày làm bằng da PU chống gãy chống nứt da trong quá trình sử dụng - Ngoài ra phần mũi giày được gia cố thêm tấm KPU chống mài mòn giúp mũi giày chắc chắn và bền bỉ hơn. - Phần gót có thanh cống lật cổ chân kéo dài từ sau gót tới hết phần mắt cá chân giúp bảo vệ cổ chân khi vận động 2: ĐẾ GIÀY - Đế giày sẽ được sản xuất trên công nghệ đế kép 2 lớp: + Lớp đế ngoài của giày làm từ cao su tổng hợp giúp tạo độ bền cao &amp khả năng bám tốt lẫn ma sát tốt trên mặt sân. + Lớp đế giữa sử dụng chất liệu Phylon được tạo ra bằng cách cho các hạt EVA dưới dạng nén vào khuôn, dưới nhiệt độ cao các hạt này sẽ giãn nở thành hình đế giữa. Ưu điểm của Phylon là nhẹ và rất đàn hồi. ĐẶC BIỆT MÃ Xampoo Max được gia cố thêm thanh Chống xoắn bằng thanh cacbon (TPU): Công nghệ này sử dụng một thanh Cacbon (TPU) nhẹ cứng và phẳng, đặt ở giữa đế, rộng bằng ½ phần giữa đế giày nối phần gót và gang bàn chân với tác dụng chống xoắn, chống vặn bàn chân trong khi di chuyển với tốc độ cao hoặc khi sử lý các pha đỡ bóng khó. Size từ 36-44 cho cả nam và nữ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thời Trang Thể Thao Nike Air Zoom-Type ‘Black Menta’ Cj2033-010 - Hàng Chính Hãng', 4359000, N'Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng Thương hiệu: MỹSản xuất tại: Nhiều quốc giaChất liệu: 6%Synthetic &amp 94%Textile Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 là một trong những dòng giày sử dụng chất liệu cao cấp đảm bảo tính bền vững của sản phẩm. Đây không chỉ được ưa chuộng bởi những người yêu thích giày thể thao mà cuốn hút đốn tim những người đam mê thời trang đường phố. Đôi giày này không chỉ dễ dàng kết hợp với các loại trang phục khác nhau để bạn có phong cách trẻ trung năng động. Sự đa dạng về màu sắc và thiết kế cũng là lựa chọn hoàn hảo dành cho bạn. Chi tiết sản phẩm: Thiết kế: hiện đại thanh lịch mang đến vẻ ngoài tinh tế và phong cách. Chất liệu: Thân giày được làm từ chất liệu lưới (mesh) cao cấp, mang lại sự thông thoáng và thoải mái cho đôi chân. Công nghệ: Zoom Air ở phần gót và mũi giày mang đến sự êm ái và linh hoạt. Đế giày: Đế ngoài được làm từ cao su với các rãnh cắt sâu và hoa văn đa hướng tạo độ ma sát khi di chuyển trên nhiều bề mặt. Thoải mái: Lớp đệm bên trong và lớp lót mềm mại mang lại sự thoải mái tối đa cho người dùng. Phong cách: Đôi giày này dễ dàng kết hợp với nhiều trang phục khác nhau, phù hợp cho cả việc tập luyện và đi dạo hàng ngày. Hướng dẫn bảo quản: Vệ sinh giày bằng khăn ẩm hoặc dùng bàn chải mềm để loại bỏ bụi bẩn. Tránh ngâm giày trong nước hoặc giặt bằng máy để giữ nguyên chất lượng và hình dáng của sản phẩm. Phơi giày ở nơi khô thoáng, tránh tiếp xúc trực tiếp với ánh nắng mặt trời quá lâu để giữ giày luôn bền đẹp. Bảng size giày Nike: Hình ảnh sản phẩm: Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 2, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball Speed Art 28020 Trắng Xanh Dương- Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp', 1160000, N'GIÀY PICKLEBALL SPEED ART 28020 - CHỐNG TRƯỢT, ÊM CHÂN, HIỆU SUẤT CAO, PHONG CÁCH ĐẲNG CẤP Tìm kiếm một đôi giày cầu lông hoàn hảo để bứt phá mọi giới hạn? Speed Art 28020 chính là lựa chọn dành cho bạn! GIỚI THIỆU GIÀY PICKLEBALL SPEED ART 28020 - Speed Art, thương hiệu giày nổi tiếng đến từ Trung Quốc với hơn 25 năm kinh nghiệm trong ngành, hiện đang được phát triển bởi huyền thoại bóng bàn Ma Lin. Thương hiệu này đã mở rộng tầm ảnh hưởng ra khắp thế giới, có mặt tại các quốc gia châu Âu, Mỹ, Hong Kong, Đài Loan và Trung Quốc. - Cam kết với việc mang đến những sản phẩm vượt trội về chất lượng, Speed Art đã ra mắt dòng giày Pickleball Speed Art 28020. Với sự kết hợp tinh tế giữa công nghệ hiện đại và thiết kế đẳng cấp, đây không chỉ là một sản phẩm giày mà còn là trang bị tối ưu giúp nâng cao hiệu suất thi đấu và mang đến sự thoải mái tối đa cho người chơi. CÔNG NGHỆ CÓ TRONG GIÀY SPEED ART 28020 - Đế Cao Su Đúc Nguyên Khối: Thiết kế theo cấu trúc chéo, mang lại độ bền siêu cao và khả năng chống trượt tuyệt đối, giúp người chơi tự tin di chuyển trên mọi bề mặt sân. - Đế Giữa Cao Su Phylon: Khả năng phục hồi biến dạng lên đến 60%, giúp tăng độ nảy và đàn hồi chân hiệu quả khi di chuyển, mang lại cảm giác nhẹ nhàng và linh hoạt. - Lót Giày Hấp Thụ Sốc: Giảm chấn tối ưu cho bàn chân, bảo vệ và mang lại sự thoải mái suốt quá trình thi đấu. - Đế Trong và Ngoài Khác Biệt: Thiết kế khác nhau giúp giữ thăng bằng và tăng độ ổn định cho chân khi di chuyển, đảm bảo hiệu suất tối đa. - Công Nghệ Bảo Vệ Vòm Chân: Ngăn ngừa biến dạng vòm chân khi vận động, bảo vệ và hỗ trợ vòm chân tối ưu. - Thân Giày Microfiber Chống Nước: Kết hợp da Microfiber chống nước và chống mài mòn, với vải dệt và TPU chống xoắn, giúp giày siêu bền, nhẹ nhàng và thoáng khí tối đa cho giày. - Thiết Kế Công Thái Học: Được thiết kế phù hợp với hình dạng vòm chân người châu Á, hỗ trợ tối đa các vấn đề về tĩnh mạch hay xương khớp. KẾT LUẬN - Với các tính năng nổi bật như đế cao su đúc nguyên khối chống trượt, đế giữa cao su Phylon phục hồi biến dạng, lót giày hấp thụ sốc và thiết kế công thái học hỗ trợ vững chắc vòm chân, Speed Art 28020 không chỉ đem đến sự thoải mái mà còn bảo vệ và tối ưu hóa hiệu suất cho người sử dụng. Cho dù bạn là người chơi Pickleball chuyên nghiệp hay người đam mê với môn thể thao này, đôi giày này sẽ là người bạn đồng hành đáng tin cậy trên mọi nền đất sân Pickleball. - Speed Art 28020 - Đôi giày hội tụ đầy đủ yếu tố để bạn tự tin khẳng định bản thân trên mọi sàn đấu! - Hãy sở hữu ngay Speed Art 28020 và bứt phá mọi giới hạn, chinh phục mọi chiến thắng! Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball Speed Art 28020 Trắng Xanh Mint - Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp', 1160000, N'GIÀY PICKLEBALL SPEED ART 28020 - CHỐNG TRƯỢT, ÊM CHÂN, HIỆU SUẤT CAO, PHONG CÁCH ĐẲNG CẤP Tìm kiếm một đôi giày cầu lông hoàn hảo để bứt phá mọi giới hạn? Speed Art 28020 chính là lựa chọn dành cho bạn! GIỚI THIỆU GIÀY PICKLEBALL SPEED ART 28020 - Speed Art, thương hiệu giày nổi tiếng đến từ Trung Quốc với hơn 25 năm kinh nghiệm trong ngành, hiện đang được phát triển bởi huyền thoại bóng bàn Ma Lin. Thương hiệu này đã mở rộng tầm ảnh hưởng ra khắp thế giới, có mặt tại các quốc gia châu Âu, Mỹ, Hong Kong, Đài Loan và Trung Quốc. - Cam kết với việc mang đến những sản phẩm vượt trội về chất lượng, Speed Art đã ra mắt dòng giày Pickleball Speed Art 28020. Với sự kết hợp tinh tế giữa công nghệ hiện đại và thiết kế đẳng cấp, đây không chỉ là một sản phẩm giày mà còn là trang bị tối ưu giúp nâng cao hiệu suất thi đấu và mang đến sự thoải mái tối đa cho người chơi. CÔNG NGHỆ CÓ TRONG GIÀY SPEED ART 28020 - Đế Cao Su Đúc Nguyên Khối: Thiết kế theo cấu trúc chéo, mang lại độ bền siêu cao và khả năng chống trượt tuyệt đối, giúp người chơi tự tin di chuyển trên mọi bề mặt sân. - Đế Giữa Cao Su Phylon: Khả năng phục hồi biến dạng lên đến 60%, giúp tăng độ nảy và đàn hồi chân hiệu quả khi di chuyển, mang lại cảm giác nhẹ nhàng và linh hoạt. - Lót Giày Hấp Thụ Sốc: Giảm chấn tối ưu cho bàn chân, bảo vệ và mang lại sự thoải mái suốt quá trình thi đấu. - Đế Trong và Ngoài Khác Biệt: Thiết kế khác nhau giúp giữ thăng bằng và tăng độ ổn định cho chân khi di chuyển, đảm bảo hiệu suất tối đa. - Công Nghệ Bảo Vệ Vòm Chân: Ngăn ngừa biến dạng vòm chân khi vận động, bảo vệ và hỗ trợ vòm chân tối ưu. - Thân Giày Microfiber Chống Nước: Kết hợp da Microfiber chống nước và chống mài mòn, với vải dệt và TPU chống xoắn, giúp giày siêu bền, nhẹ nhàng và thoáng khí tối đa cho giày. - Thiết Kế Công Thái Học: Được thiết kế phù hợp với hình dạng vòm chân người châu Á, hỗ trợ tối đa các vấn đề về tĩnh mạch hay xương khớp. KẾT LUẬN - Với các tính năng nổi bật như đế cao su đúc nguyên khối chống trượt, đế giữa cao su Phylon phục hồi biến dạng, lót giày hấp thụ sốc và thiết kế công thái học hỗ trợ vững chắc vòm chân, Speed Art 28020 không chỉ đem đến sự thoải mái mà còn bảo vệ và tối ưu hóa hiệu suất cho người sử dụng. Cho dù bạn là người chơi Pickleball chuyên nghiệp hay người đam mê với môn thể thao này, đôi giày này sẽ là người bạn đồng hành đáng tin cậy trên mọi nền đất sân Pickleball. - Speed Art 28020 - Đôi giày hội tụ đầy đủ yếu tố để bạn tự tin khẳng định bản thân trên mọi sàn đấu! - Hãy sở hữu ngay Speed Art 28020 và bứt phá mọi giới hạn, chinh phục mọi chiến thắng! Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball, Cầu Lông Kaiwin Đế Kếp Chống Xoắn Giảm Chấn - Chính Hãng', 420000, N'Tự hào thương hiệu VN chất lượng cao Giày Pickleball, Cầu lông Kaiwin - mẫu mới 2025 với thiết kế tinh tế đẹp mắt, trẻ trung năng động. Hội tụ đủ các công nghệ của một đôi giày Pickleball, cầu lông mà giá cả lại rất phải chăng. Quý khách hãy tham khảo mã giày Kaiwin WITCHER mẫu mới vừa ra mắt với: Phần đế: - Đế kếp 2 lớp +) lớp giữa bằng xốp Eva êm nhẹ tạo độ đàn hồi +) lớp ngoài bằng cao su non với hoa văn chong chóng Ninja giúp dộ bám sàn tốt bền bỉ hơn Phần thân: - Thân giày bằng da PU kết hợp với lớp thoáng khí chống bí mồ hôi chân khi đeo giày thời gian dài - Đặc điểm nổi bật của dòng giày kaiwin nói chung là rất êm và nhẹ hơn hẳn so với các mẫu giày hiện nay trên thị trường - Form giày ôm gọn, thiết kế theo dáng chân người Việt nên sẽ tạo cảm giác dễ chịu cho đôi chân khi vận động. SportsViet cam kết: Cam kết CHẤT LƯỢNG – CHÍNH HÃNG. NHẬN HÀNG - THANH TOÁN tại nhà. Hoàn tiền 100% nếu bán sản phẩm không giống ảnh. Cam kết được đổi hàng trong vòng 15 ngày. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Cầu Lông, Pickleball, Giày Thể Thao Tập Gym Đa Năng Xp Xampo Vanta - Chính Hãng', 469000, N'Giày cầu lông , bóng chuyền XP - V200 Thương hiệu: XP Đạt tiêu chuẩn: Hàng Việt Nam chất lượng cao Mã SP: XP - V200 Thông tin chi tiết: - Giày thể thao XP V200 là loại giày làm bằng chất liệu PU leather, Eva có kiểu dáng thể thao, bền, đẹp, nhẹ. Giúp cho việc di chuyển nhẹ nhàng, linh hoạt. - Đế giày làm Rubber có độ ma sát tuyệt đối, chống trơn trượt hoàn hảo. - Form giày ôm, tạo cảm giác dễ chịu cho đôi chân - Đủ size từ 36-44 cho cả nam và nữ Hướng dẫn chọn size: chi tiết xem bảng trên ảnh sản phẩm Hướng dẫn bảo quản: Không nên dùng nhiệt độ cao để làm khô giày. Khi giày bị ướt có thể lau hoặc giặt nhẹ với nước. Khuyến cáo thay giày khi các chi tiết gờ nổi ở đế giày bị mòn sau khi đạp đinh hoặc lớp da bên ngoài bị rách. #giay #giaythethao #giaycaulongxp #giayxp #giaycaulong #caulong #thethao #giayxpa #giaycaulongxpa #giaybongchuyen#Giaypickleball#pickleballGiá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball Apavi A016, Giày Chơi Thể Thao Chuyên Dụng Đế Kếp 2 Lớp Siêu Bền', 510000, N'Giày cầu lông Apavi APV - A016 các màu, dễ phối đồ, thiết kế Form chân rộng, ôm chân, thoáng khí, bám sàn tốt. Giới thiệu về giày cầu lông Apavi APV - A016 - Thuộc top những dòng giày cá tính, giày cầu lông Apavi APV - A016 sở hữu form dáng cực chuẩn, đem đến sự trẻ trung, năng động cho người chơi. - Phần mũi giày được thiết kế tinh tế để giảm bớt lực ép lên các ngón chân, hỗ trợ người dùng di chuyển linh hoạt, thanh thoát hơn. - Đế giày được dùng công nghệ đệm gót EVA đàn hồi cộng với đệm Phylon có tác dụng giảm chấn và lớp TPU chống xước, chống trơn trượt hỗ trợ tối đa cho người chơi trong việc chuyển hướng. - Giày cầu lông Apavi APV - A016 được thiết kế ôm trọn bàn chân, thoáng khí. - Bề mặt giày cầu lông được làm từ da PU tổng hợp, kết hợp cùng với vải Mesh thoáng khí giúp tạo cảm giác vô cùng dễ chịu cho người mang. - Giày phù hợp với mọi mặt sàn từ thảm cầu lông, thảm thi đấu đa năng, sân xi măng, sân gạch, thích hợp cho những người chơi mới bắt đầu và cả các đối tượng muốn cải thiện tốc độ di chuyển lúc chơi. Tổng quan về giày cầu lông Apavi APV - A016 - Đế ngoài: Rubber - Midsole: Eva - Phía trên: PU leather + Mesh - Tính năng: thiết kế Form chân rộng, ôm chân, thoáng khí, bám sàn tốt. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Pickleball Lefus L301', 670000, N'Thông tin chi tiết giày Lefus L031 Màu sắc: Đen Đỏ/ Xanh Cam/ Trắng Xanh Thân giày/ Upper: Da PU, vải Mesh. Đế giữa/ Midsole: EVA đàn hồi cao, TPU chống xoắn phẳng. Đế ngoài/ Outsole: Cao su mặc kháng, 3D Carbon. Bên trong/ Inner materials: Lưới thoáng khí nhiều lớp. Size: 36 - 46 Ứng dụng: chơi cầu lông, tennis, pickleball + Bề mặt da &amp mũi giày - Giày Lefus L031 được thiết kế với phần thân giày làm từ chất liệu da PU ép nhiệt kết hợp với lưới thoáng khí, mang đến sự thoáng khí và mềm mại cho người dùng. - Lớp lưới giúp giày luôn thông thoáng, giảm thiểu mùi hôi khi vận động lâu dài. + Phần đế giày Lefus L031 - Phần đế giữa: được làm từ EVA đàn hồi, giúp tăng cường độ êm ái và giảm áp lực lên bàn chân trong quá trình di chuyển​. Đây là một điểm mạnh quan trọng, đặc biệt đối với những ai thường xuyên vận động và cần sự thoải mái liên tục. - Phần đế ngoài: được thiết kế với chất liệu cao su cao cấp, giúp tăng cường độ bám trên mọi bề mặt sân, đảm bảo sự ổn định và an toàn khi di chuyển. - Đặc biệt, đế giày được tích hợp thêm lớp đệm khí bên trong, mang đến cảm giác êm ái và dễ chịu trong từng bước đi. Lớp đệm này không chỉ hỗ trợ giảm sốc mà còn giúp bảo vệ đôi chân khỏi các chấn động khi bật nhảy. + Độ bền của giày Lefus L031 - Sản phẩm được thiết kế để chịu được các va chạm mạnh trong điều kiện vận động cường độ cao, đảm bảo độ bền dài lâu. Đây là một yếu tố quan trọng đối với những người thường xuyên chơi các môn thể thao như Cầu lông hay Tennis, Pickleball khi đôi chân phải liên tục di chuyển và chịu áp lực lớn. Đặc biệt, phần đế giày với công nghệ chống trượt và hỗ trợ linh hoạt giúp tăng khả năng di chuyển và phản ứng nhanh nhạy​ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bóng Bàn Asics Hyperbeat 4 Trắng Chính Hãng Nhật Bản - Siêu Bám Sân, Bền Đế, Hỗ Trợ Di Chuyển Cực Nhanh', 2205000, N'Bóng bàn là một môn thể thao đòi hỏi sự nhanh nhẹn, linh hoạt cao và kiểm soát chính xác. Để đạt được thành công trong môn này, bạn cần có một đôi giày đáng tin cậy và chất lượng. Và giờ đây, dòng sản phẩm giày bóng bàn Asics HYPERBEAT 4 sẽ không chỉ giúp bạn đạt được những hiệu suất tốt nhất, mà còn mang lại cảm giác thoải mái tuyệt vời trong từng bước di chuyển trên sân. BIS Sport chuyên bán tất những sản phẩm dụng cụ bóng bàn tại TP.HCM như cốt vợt bóng bàn, mặt vợt bóng bàn, giày bóng bàn, quần áo bóng bàn, phụ kiện bóng bàn. Các sản phẩm đều đến từ các thương hiệu cao cấp nhất như: Butterfly , Donic, Andro, Yasaka, Xiom, Joola, Nittaku…v.v.. 1.Giới Thiệu Giày Bóng Bàn Asics HYPERBEAT 4 Giày Asics ATTACK HYPERBEAT 4 được thiết kế màu trắng viền xanh, sang trọng. Thiết kế đặc biệt với lót đế giày cực bám sân giúp cho vận động viên cảm giác tự tin hơn trong những tình huống di chuyển. Asics thiết kế đôi giày mẫu mã local và dành riêng cho bộ môn bóng bàn, đế giày thấp, lót giày êm, giày chống trơn trượt tốt, hỗ trợ một phần chống lật sơ mi trong những tình huống bóng di chuyển bất ngờ. Những ưu điểm đó giúp cho giày được nhiều người chơi bóng bàn tin dùng. ASICS Hyperbeat 4 được thiết kế đặc biệt để đảm bảo bạn có được đôi giày bóng bàn hoàn hảo. Dưới đây là chi tiết về kết cấu giày để bạn hiểu: Đế giữa Gel: Sử dụng công nghệ Gel tiên tiến, đế giữa của giày HYPERBEAT 4 giúp hấp thụ chấn động và giảm áp lực lên bàn chân của bạn khi di chuyển. Điều này giúp bạn cảm thấy thoải mái hơn và tiết kiệm năng lượng cho những đòn tấn công mạnh mẽ. Điều đặc biệt ở Giày Bóng Bàn Asics thiết kế hỗ trợ cho các bạn di chuyển trái phải tốt hơn, có thể trong sân đấu hoặc những địa hình nguy hiểm, khiến bạn tự tin hơn trong di chuyển Cấu trúc giày ổn định đế giữa đặc biệt giúp bạn hạn chế hiện tượng rung lắc lòng bàn chân khi chạy và di chuyển trong trận đấu. Lớp trên của giày là sự kết hợp hoàn hảo giữa độ bền và khả năng thoáng khí. Giữ cho đôi chân của bạn luôn khô ráo và thoải mái trong suốt trận đấu. Lớp lót EVA: Lớp lót bên trong của giày sử dụng công nghệ EVA mang lại cảm giác mềm mại và hỗ trợ chắc chắn cho đôi chân, giúp bạn tập trung vào trận đấu mà không lo đau chân. Lớp Đế Ngoài: Đế ngoài của giày được thiết kế để không để lại dấu vết trên sàn, điều này đặc biệt quan trọng trong môn bóng bàn, nơi cần có sự linh hoạt và khả năng kiểm soát tối đa. điểm nổi bật xuất sắc 2.GIÀY CHÍNH HÃNG 100% - CHẤT LƯỢNG CAO Với màu sắc tối giản và thiết kế đa năng, đôi giày này phù hợp cho cả nam và nữ và có thể tự tin mang trên sân. Sự kết hợp hoàn hảo giữa khả năng hấp thụ sốc và tính linh hoạt: Đế giữa Gel mang đến sự thoải mái và hỗ trợ, trong khi đế ngoài linh hoạt cho phép bạn di chuyển nhanh chóng và dễ dàng. Nhẹ: Giày này được thiết kế để giảm trọng lượng và mang lại cảm giác nhẹ nhàng cho đôi chân, cho phép bạn duy trì hiệu suất tuyệt vời trong những trận đấu đầy kịch tính và căng thẳng Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 6)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Domba Germany Trainer Trắng-Xám Nhạt (White - Light Grey) Gt-8123', 1240000, N'Giày Domba Germany Trainer Trắng-Xám nhạt (White - Light Grey) GT-8123Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Domba Trắng Tie-Dye Thời Trang Hàn Quốc', 1150000, N'AFRO - Finest Korea Menswear Chuyên hàng thời trang nam Chính hãng Hàn Quốc GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC Màu sắc: White/Tie-dye Chất liệu: Synthetic leather Đặc điểm: Giày Domba không chỉ sở hữu kiểu dáng thời thượng, mà còn có chất lượng hoàn hảo, bền đẹp với thời gian, tạo cảm giác thoải mái và tự tin nhất cho người dùng khi sử dụng Size: 39, 40, 41, 42 ️ Our website: ️ Our store: 207 Phố Huế, Hai Bà Trưng, Hà Nội 12N Cát Linh, Đống Đa, Hà Nội Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 2, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao New Tennis, Chạy Bộ', 675000, N'Giày Chí Phèo là sự lựa chọn tốt cho người chơi tennis thực thụ.Dòng giày Chí Phèo này được đánh giá cao về mẫu mã, chất lượng sử dụng, đặc biệt là độ êm và độ vừa vặn.Ở phiên bản này, Chí Phèo trang bị một hệ thống hỗ trợ phần giữa bàn chân và đệm gót giúp chân vững chãi và không bị lật ngay cả khi di chuyển đổi hướng bất ngờ. Gót chân cũng sẽ cảm thấy độ êm ái với miếng lót ôm lấy gan bàn chân.Chất liệu da PU tổng hợp kết hợp lưới ở phần mặt trên của giầy tạo cảm giác thoáng mát, ở 2 bên cùng phần cổ chân được tăng cường lớp đệm.Mũi giày có tác dụng bảo vệ ngón chân khi di chuyển miết mũi chân xuống mặt sân. Giày rất mềm nên có thể cảm thấy tự nhiên ngay trong lần xỏ giày ra sân đầu tiên.Đế giầy được làm bằng chất liệu cao su cao cấp, thiết kết với các rãnh xương cá chống trơn trượt và đặc biệt là độ bám sân tốt. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Run Star Hike Black High Top | Giày Converse Thể Thao Đế Cao 166800C', 2450000, N'Thương hiệu: Converse Xuất xứ thương hiệu: Mỹ Nhà Phân Phối: CTY TNHH MAGNA MANAGEMENT ASIA (MMA) Phòng 14-02 tầng 14, toà nhà XSKT TPHCM, 77 Trần Nhân Tôn, phường 9, quận 5, Hcm Đt: 02838301111 Fax: 02838301119 ️Sản phẩm bán ra luôn đầy đủ các phụ kiện kèm theo: box - giấy gói - túi xách. ️Hàng chính hãng 100%. Khuyến khích đến trực tiếp shop để xem hàng và mang thử ️ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Sneaker Convere Chuck Taylor All Star 1970S Hi Top 162053C', 1950000, N'Giày Sneaker Unisex Converse Chuck Taylor All Star 1970s Hi 2018 162053C luôn là dòng sản phẩm được lòng khách hàng với thiết kế đơn giản, chưa bao giờ lỗi mốt và mang nét cổ điển hoàn hảo. Sử dụng chất liệu vải canvas dày dặn, bền đẹp với dường chỉ may tinh tế, tỉ mỉ. Phần đế cao hơn dòng Chuck cơ bản, có màu trắng ngà và được phủ lớp bóng. Lót giày Ortholite êm, hỗ trợ di chuyển, thoải mái khi mang. Với đôi giày này bạn có thể chọn quần jeans với áo pull đơn giản. Bạn mix theo kiểu tone xuyệt tone để mang tới sự hài hòa trong phong cách. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Nam Biti''s Hunter Core', 735000, N'- Phần thân trên/ upper dệt/ Knits thoải mái , co giãn. - Đế: Phylon/ Cao su tạo độ uốn gấp tốt. - Có dây buộc - Do màn hình và điều kiện ánh sáng khác nhau, màu sắc thực tế của sản phẩm có thể chênh lệch khoảng 3-5%. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Bitis Hunter Nam (39-45) 969K', 919000, N'(V) Mô tả sản phẩm: Công nghệ đế LiteFlex ứng dụng công nghê sản xuất IP trên nền chất liệu Phylon không chỉ giúp đôi chân cảm giác "Nhẹ như bay" mà còn tăng vượt bậc độ đàn hồi, tạo độ linh hoạt và tự tin hơn khi chiều cao đế đạt tới 5cm. Tem TPU định hình và trợ lực gót chân. Mũ quai liteknit dệt có độ co dãn, thoáng khí tối đa. Đế lót kháng khuẩn, công nghệ 6 điểm giúp massage lòng bàn chân. Đế tiếp đất cao su cấu trúc chia rãnh và gồ ghề đảm bảo tính ma sát tốt nhất trên mọi địa hình. Bộ đế LitFlex: + Chất liệu Phylon ứng dụng công nghệ IP "Nhẹ như bay" chỉ từ 204g + Chiều cao đế đạt tới 3cm + Độ đàn hồi &gt40%. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Chuck 70 Parchment Low | Giày Converse 1970S Kem Cổ Thấp Egret 162062C', 2050000, N'Thương hiệu: Converse Xuất xứ thương hiệu: Mỹ Nhà nhập khẩu: CTY TNHH MAGNA MANAGEMENT ASIA (MMA) Phòng 14-02 tầng 14, toà nhà XSKT TPHCM, 77 Trần Nhân Tôn, phường 9, quận 5, Hcm Đt: 02838301111 Fax: 02838301119 SKU: 162062C Model: Converse Chuck 70 Chất liệu: Vải canvas Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Bitis Hunter (39-45) 969K', 919000, N'(V) Mô tả sản phẩm: Công nghệ đế LiteFlex ứng dụng công nghê sản xuất IP trên nền chất liệu Phylon không chỉ giúp đôi chân cảm giác "Nhẹ như bay" mà còn tăng vượt bậc độ đàn hồi, tạo độ linh hoạt và tự tin hơn khi chiều cao đế đạt tới 5cm. Tem TPU định hình và trợ lực gót chân. Mũ quai liteknit dệt có độ co dãn, thoáng khí tối đa. Đế lót kháng khuẩn, công nghệ 6 điểm giúp massage lòng bàn chân. Đế tiếp đất cao su cấu trúc chia rãnh và gồ ghề đảm bảo tính ma sát tốt nhất trên mọi địa hình. Bộ đế LitFlex: + Chất liệu Phylon ứng dụng công nghệ IP "Nhẹ như bay" chỉ từ 204g + Chiều cao đế đạt tới 3cm + Độ đàn hồi &gt40%. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Chuck 70 Black Low | Giày Converse Đen 1970S Cổ Thấp 162058C', 2050000, N'Tên Sản Phẩm: Chuck 70 Black | Giày Converse Đen 1970s Chất liệu: Canvas Giới tính: Women, Men Price: 1,900,000 VNĐ Thương hiệu: Converse Xuất xứ thương hiệu: Mỹ Nhà Phân Phối: CTY TNHH MAGNA MANAGEMENT ASIA (MMA) Phòng 14-02 tầng 14, toà nhà XSKT TPHCM, 77 Trần Nhân Tôn, phường 9, quận 5, Hcm Đt: 02838301111 Fax: 02838301119 K-CONS chỉ bán hàng chính hãng, phát hiện sản phẩm không chính hãng - cam kết đền x10 giá trị sản phẩm. ️Sản phẩm bán ra luôn đầy đủ các phụ kiện kèm theo: hộp - giấy gói - túi xách. ️Hàng chính hãng 100%. Khuyến khích đến trực tiếp shop để xem hàng và mang thử ️ Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bitis Hunter Nam (39-45)699K', 649000, N'(V) Mô tả sản phẩm: BITI’S HUNTER với xu hướng thiết kế thời thượng mà linh hoạt, để outfit nào cũng chất, hành trình nào cũng cân nhẹ: Với mũ quai chất liệu da tổng hợp cao cấp kết hợp cùng vải poly, sẵn sàng cùng mấy ní cân mọi outfit! Thiết kế thân giày được may âm, độn phồng cùng kỹ thuật bế sắc, dù đi đâu cũng bật chế độ nổi trội Phần đế hoàn toàn mới cùng cấu trúc 2 lớp, với chất liệu phylon được bọc cao su cải tiến cùng đường nét dứt khoát mà uyển chuyển để mọi hành trình vững chắc to the max! Một thế hệ sản phẩm hoàn toàn mới sau thời gian dài ấp ủ, CAO HƠN, ÊM HƠN, CHẤT HƠN - CÂN TẤT MỌI STYLE!!! Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Bitis Hunter Nam (39-45)699K', 649000, N'(V) Mô tả sản phẩm: BITI’S HUNTER với xu hướng thiết kế thời thượng mà linh hoạt, để outfit nào cũng chất, hành trình nào cũng cân nhẹ: Với mũ quai chất liệu da tổng hợp cao cấp kết hợp cùng vải poly, sẵn sàng cùng mấy ní cân mọi outfit! Thiết kế thân giày được may âm, độn phồng cùng kỹ thuật bế sắc, dù đi đâu cũng bật chế độ nổi trội Phần đế hoàn toàn mới cùng cấu trúc 2 lớp, với chất liệu phylon được bọc cao su cải tiến cùng đường nét dứt khoát mà uyển chuyển để mọi hành trình vững chắc to the max! Một thế hệ sản phẩm hoàn toàn mới sau thời gian dài ấp ủ, CAO HƠN, ÊM HƠN, CHẤT HƠN - CÂN TẤT MỌI STYLE!!! Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Converse Run Star Motion Black High | Giày Thể Thao Đế Cao 171545C', 2550000, N'Thương hiệu: Converse Xuất xứ thương hiệu: Mỹ Nhà Phân Phối: CTY TNHH MAGNA MANAGEMENT ASIA (MMA) Phòng 14-02 tầng 14, toà nhà XSKT TPHCM, 77 Trần Nhân Tôn, phường 9, quận 5, Hcm SKU: 171545C Model: Converse Chất liệu: Vải canvas Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Converse Run Star Hike Twisted Classic Foundational 166800C', 2450000, N'Màu sắc: Black/White/Gum Sản phẩm được thiết kế "remix" từ Chuck và Runner khi 2 yếu tố thời trang. Chất liệu canvas và đế Run Star zig-zag được thiết kế với dạng răng cưa to bản, giúp tăng độ bám tạo được điểm nhấn về phong cách và ấn tượng về thời trang. Lớp lót dày tạo cảm giác êm ái khi vận động, vải dày dặn, cứng form hơn. Dây giày dày hơn, cùng màu với phần đế, tem gót đen 1st-tring - đặc trưng. Là biểu tượng của văn hóa thể thao và các loại hình nghệ thuật đường phố kiểu Mỹ, truyền cảm hứng và sức sáng tạo mạnh mẽ đến giới trẻ trên toàn thế giới. Với đôi giày này bạn có thể chọn quần jeans với áo pull đơn giản. Bạn mix theo kiểu tone xuyệt tone để mang tới sự hài hòa trong phong cách. Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 1, 7)
INSERT INTO SanPham ( TenSanPham, DonGia, MoTa, MaDanhMuc, MaThuongHieu) VALUES ( N'Giày Thể Thao Biti''s Hunter Core Nam Hsm009000', 819000, N'Hunter – Đôi giày thể thao chinh phục mọi hành trình! Thương hiệu uy tín: Hunter – dòng giày đình đám luôn nổi bật với thiết kế thời thượng và độ bền vượt trội. Phong cách thể thao hiện đại: ️ Tông màu xanh navy nam tính kết hợp họa tiết tia sét mạnh mẽ – biểu tượng của sự bứt phá tốc độ. ️ Dễ phối đồ, phù hợp với mọi outfit: từ thể thao, năng động đến casual hằng ngày. Chất liệu cao cấp: Thân giày làm từ lưới thoáng khí, giúp giữ chân luôn khô thoáng. Đế phylon siêu nhẹ, đàn hồi cao, hỗ trợ di chuyển linh hoạt, giảm áp lực lên bàn chân. Tính năng vượt trội: Êm chân – bám sàn tốt – di chuyển cực êm ái Thích hợp cho: chạy bộ, tập gym, đi chơi, đi làm Phù hợp với mọi lứa tuổi, đặc biệt là giới trẻ yêu thích sự năng động Sẵn sàng cùng bạn chinh phục mọi thử thách trong cuộc sống! Giá sản phẩm trên Tiki đã bao gồm thuế theo luật hiện hành. Bên cạnh đó, tuỳ vào loại sản phẩm, hình thức và địa chỉ giao hàng mà có thể phát sinh thêm chi phí khác như phí vận chuyển, phụ phí hàng cồng kềnh, thuế nhập khẩu (đối với đơn hàng giao từ nước ngoài có giá trị trên 1 triệu đồng).....', 3, 7)

-- 8. Bảng ảnh sản phẩm
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/main.jpg', 1, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_1.jpg', 0, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_2.jpg', 0, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_3.jpg', 0, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_4.jpg', 0, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_5.jpg', 0, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_6.jpg', 0, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_7.jpg', 0, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_8.jpg', 0, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_9.jpg', 0, 1)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_10.jpg', 0, 1)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/main.jpg', 1, 2)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/sub_1.jpg', 0, 2)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/sub_2.jpg', 0, 2)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/sub_3.jpg', 0, 2)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/sub_4.jpg', 0, 2)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/sub_5.jpg', 0, 2)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/sub_6.jpg', 0, 2)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/sub_7.jpg', 0, 2)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/sub_8.jpg', 0, 2)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thời trang Nữ W NIKE COURT VISION ALTA/sub_9.jpg', 0, 2)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày chạy bộ Nữ NIKE W NIKE AIR ZOOM PEGASUS 40 DV3854/main.jpg', 1, 3)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày chạy bộ Nữ NIKE W NIKE AIR ZOOM PEGASUS 40 DV3854/sub_1.jpg', 0, 3)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày chạy bộ Nữ NIKE W NIKE AIR ZOOM PEGASUS 40 DV3854/sub_2.jpg', 0, 3)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày chạy bộ Nữ NIKE W NIKE AIR ZOOM PEGASUS 40 DV3854/sub_3.jpg', 0, 3)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày chạy bộ Nữ NIKE W NIKE AIR ZOOM PEGASUS 40 DV3854/sub_4.jpg', 0, 3)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày chạy bộ Nữ NIKE W NIKE AIR ZOOM PEGASUS 40 DV3854/sub_5.jpg', 0, 3)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày chạy bộ Nữ NIKE W NIKE AIR ZOOM PEGASUS 40 DV3854/sub_6.jpg', 0, 3)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE WMNS LUNAR APPARENT 908998-404/main.jpg', 1, 4)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE WMNS LUNAR APPARENT 908998-404/sub_1.jpg', 0, 4)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE WMNS LUNAR APPARENT 908998-404/sub_2.jpg', 0, 4)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE WMNS LUNAR APPARENT 908998-404/sub_3.jpg', 0, 4)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE WMNS LUNAR APPARENT 908998-404/sub_4.jpg', 0, 4)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE WMNS LUNAR APPARENT 908998-404/sub_5.jpg', 0, 4)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE WMNS LUNAR APPARENT 908998-404/sub_6.jpg', 0, 4)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE Air Zoom Pegasus 40 DV3854-001- Hàng Chính Hãng/main.jpg', 1, 5)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE Air Zoom Pegasus 40 DV3854-001- Hàng Chính Hãng/sub_1.jpg', 0, 5)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE Air Zoom Pegasus 40 DV3854-001- Hàng Chính Hãng/sub_2.jpg', 0, 5)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE Air Zoom Pegasus 40 DV3854-001- Hàng Chính Hãng/sub_3.jpg', 0, 5)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE Air Zoom Pegasus 40 DV3854-001- Hàng Chính Hãng/sub_4.jpg', 0, 5)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE Air Zoom Pegasus 40 DV3854-001- Hàng Chính Hãng/sub_5.jpg', 0, 5)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Chạy Bộ Nữ NIKE Air Zoom Pegasus 40 DV3854-001- Hàng Chính Hãng/sub_6.jpg', 0, 5)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Sandal Nữ WMNS NIKE Tanjun Sandal 882694-602 - Hàng chính hãng/main.jpg', 1, 6)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Sandal Nữ WMNS NIKE Tanjun Sandal 882694-602 - Hàng chính hãng/sub_1.jpg', 0, 6)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Sandal Nữ WMNS NIKE Tanjun Sandal 882694-602 - Hàng chính hãng/sub_2.jpg', 0, 6)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Sandal Nữ WMNS NIKE Tanjun Sandal 882694-602 - Hàng chính hãng/sub_3.jpg', 0, 6)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Sandal Nữ WMNS NIKE Tanjun Sandal 882694-602 - Hàng chính hãng/sub_4.jpg', 0, 6)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Sandal Nữ WMNS NIKE Tanjun Sandal 882694-602 - Hàng chính hãng/sub_5.jpg', 0, 6)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Sandal Nữ WMNS NIKE Tanjun Sandal 882694-602 - Hàng chính hãng/sub_6.jpg', 0, 6)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày Sandal Nữ WMNS NIKE Tanjun Sandal 882694-602 - Hàng chính hãng/sub_7.jpg', 0, 6)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày leo núi ALTRA TIMP W HIKER GTX BLACK - AL0A85P80001/main.jpg', 1, 7)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày leo núi ALTRA TIMP W HIKER GTX BLACK - AL0A85P80001/sub_1.jpg', 0, 7)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày leo núi ALTRA TIMP W HIKER GTX BLACK - AL0A85P80001/sub_2.jpg', 0, 7)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày leo núi ALTRA TIMP W HIKER GTX BLACK - AL0A85P80001/sub_3.jpg', 0, 7)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày leo núi ALTRA TIMP W HIKER GTX BLACK - AL0A85P80001/sub_4.jpg', 0, 7)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày leo núi ALTRA TIMP W HIKER GTX BLACK - AL0A85P80001/sub_5.jpg', 0, 7)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày leo núi ALTRA TIMP W HIKER GTX BLACK - AL0A85P80001/sub_6.jpg', 0, 7)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/main.jpg', 1, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_1.jpg', 0, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_2.jpg', 0, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_3.jpg', 0, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_4.jpg', 0, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_5.jpg', 0, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_6.jpg', 0, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_7.jpg', 0, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_8.jpg', 0, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_9.jpg', 0, 8)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ, leo núi  phong cách mới – GNA2022/sub_10.jpg', 0, 8)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/main.jpg', 1, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_1.jpg', 0, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_2.jpg', 0, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_3.jpg', 0, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_4.jpg', 0, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_5.jpg', 0, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_6.jpg', 0, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_7.jpg', 0, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_8.jpg', 0, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_9.jpg', 0, 9)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Nike/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_10.jpg', 0, 9)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Sunflower Hi Top - 162054C/main.jpg', 1, 10)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Sunflower Hi Top - 162054C/sub_1.jpg', 0, 10)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Sunflower Hi Top - 162054C/sub_2.jpg', 0, 10)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Sunflower Hi Top - 162054C/sub_3.jpg', 0, 10)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Sunflower Hi Top - 162054C/sub_4.jpg', 0, 10)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Sunflower Hi Top - 162054C/sub_5.jpg', 0, 10)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Sunflower Hi Top - 162054C/sub_6.jpg', 0, 10)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor 1970s ​Archive Paint Splatter 170804C/main.jpg', 1, 11)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor 1970s ​Archive Paint Splatter 170804C/sub_1.jpg', 0, 11)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor 1970s ​Archive Paint Splatter 170804C/sub_2.jpg', 0, 11)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor 1970s ​Archive Paint Splatter 170804C/sub_3.jpg', 0, 11)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor 1970s ​Archive Paint Splatter 170804C/sub_4.jpg', 0, 11)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor 1970s ​Archive Paint Splatter 170804C/sub_5.jpg', 0, 11)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor 1970s ​Archive Paint Splatter 170804C/sub_6.jpg', 0, 11)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121186/main.jpg', 1, 12)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121186/sub_1.jpg', 0, 12)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121186/sub_2.jpg', 0, 12)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121186/sub_3.jpg', 0, 12)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121186/sub_4.jpg', 0, 12)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121186/sub_5.jpg', 0, 12)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121186/sub_6.jpg', 0, 12)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121186/sub_7.jpg', 0, 12)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162058V/main.jpg', 1, 13)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162058V/sub_1.jpg', 0, 13)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162058V/sub_2.jpg', 0, 13)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162058V/sub_3.jpg', 0, 13)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162058V/sub_4.jpg', 0, 13)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162058V/sub_5.jpg', 0, 13)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162058V/sub_6.jpg', 0, 13)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162058V/sub_7.jpg', 0, 13)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162058V/sub_8.jpg', 0, 13)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Sneaker Converse Chuck Taylor All Star 1970s Low Top 162062C/main.jpg', 1, 14)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Sneaker Converse Chuck Taylor All Star 1970s Low Top 162062C/sub_1.jpg', 0, 14)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Sneaker Converse Chuck Taylor All Star 1970s Low Top 162062C/sub_2.jpg', 0, 14)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Sneaker Converse Chuck Taylor All Star 1970s Low Top 162062C/sub_3.jpg', 0, 14)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Sneaker Converse Chuck Taylor All Star 1970s Low Top 162062C/sub_4.jpg', 0, 14)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Sneaker Converse Chuck Taylor All Star 1970s Low Top 162062C/sub_5.jpg', 0, 14)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - M3310V/main.jpg', 1, 15)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - M3310V/sub_1.jpg', 0, 15)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - M3310V/sub_2.jpg', 0, 15)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - M3310V/sub_3.jpg', 0, 15)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - M3310V/sub_4.jpg', 0, 15)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - M3310V/sub_5.jpg', 0, 15)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - M3310V/sub_6.jpg', 0, 15)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121178/main.jpg', 1, 16)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121178/sub_1.jpg', 0, 16)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121178/sub_2.jpg', 0, 16)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121178/sub_3.jpg', 0, 16)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121178/sub_4.jpg', 0, 16)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121178/sub_5.jpg', 0, 16)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121178/sub_6.jpg', 0, 16)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121178/sub_7.jpg', 0, 16)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121176/main.jpg', 1, 17)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121176/sub_1.jpg', 0, 17)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121176/sub_2.jpg', 0, 17)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121176/sub_3.jpg', 0, 17)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121176/sub_4.jpg', 0, 17)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121176/sub_5.jpg', 0, 17)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - 121176/sub_6.jpg', 0, 17)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162065V/main.jpg', 1, 18)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162065V/sub_1.jpg', 0, 18)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162065V/sub_2.jpg', 0, 18)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162065V/sub_3.jpg', 0, 18)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162065V/sub_4.jpg', 0, 18)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162065V/sub_5.jpg', 0, 18)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162065V/sub_6.jpg', 0, 18)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162065V/sub_7.jpg', 0, 18)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Low Top - 162065V/sub_8.jpg', 0, 18)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Low Top 167698C/main.jpg', 1, 19)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Low Top 167698C/sub_1.jpg', 0, 19)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Low Top 167698C/sub_2.jpg', 0, 19)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Low Top 167698C/sub_3.jpg', 0, 19)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Low Top 167698C/sub_4.jpg', 0, 19)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Low Top 167698C/sub_5.jpg', 0, 19)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Low Top 167698C/sub_6.jpg', 0, 19)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Hi Top 167696C/main.jpg', 1, 20)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Hi Top 167696C/sub_1.jpg', 0, 20)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Hi Top 167696C/sub_2.jpg', 0, 20)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Hi Top 167696C/sub_3.jpg', 0, 20)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970S Signature Hi Top 167696C/sub_4.jpg', 0, 20)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121184/main.jpg', 1, 21)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121184/sub_1.jpg', 0, 21)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121184/sub_2.jpg', 0, 21)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121184/sub_3.jpg', 0, 21)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121184/sub_4.jpg', 0, 21)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121184/sub_5.jpg', 0, 21)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121184/sub_6.jpg', 0, 21)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121184/sub_7.jpg', 0, 21)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Hi Top - 121184/sub_8.jpg', 0, 21)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - M5039V/main.jpg', 1, 22)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - M5039V/sub_1.jpg', 0, 22)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - M5039V/sub_2.jpg', 0, 22)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - M5039V/sub_3.jpg', 0, 22)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - M5039V/sub_4.jpg', 0, 22)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - M5039V/sub_5.jpg', 0, 22)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - M5039V/sub_6.jpg', 0, 22)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star Classic Low Top - M5039V/sub_7.jpg', 0, 22)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Hi Top - 162050V/main.jpg', 1, 23)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Hi Top - 162050V/sub_1.jpg', 0, 23)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Hi Top - 162050V/sub_2.jpg', 0, 23)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Hi Top - 162050V/sub_3.jpg', 0, 23)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Hi Top - 162050V/sub_4.jpg', 0, 23)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Hi Top - 162050V/sub_5.jpg', 0, 23)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Hi Top - 162050V/sub_6.jpg', 0, 23)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Converse/Giày Converse Chuck Taylor All Star 1970s Hi Top - 162050V/sub_7.jpg', 0, 23)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash cổ thun xanh biển/main.jpg', 1, 24)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash cổ thun xanh biển/sub_1.jpg', 0, 24)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash cổ thun xanh biển/sub_2.jpg', 0, 24)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash cổ thun xanh biển/sub_3.jpg', 0, 24)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash cổ thun xanh biển/sub_4.jpg', 0, 24)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash cổ thun xanh biển/sub_5.jpg', 0, 24)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wwika flash chính hãng/main.jpg', 1, 25)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wwika flash chính hãng/sub_1.jpg', 0, 25)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wwika flash chính hãng/sub_2.jpg', 0, 25)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wwika flash chính hãng/sub_3.jpg', 0, 25)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wwika flash chính hãng/sub_4.jpg', 0, 25)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wwika flash chính hãng/sub_5.jpg', 0, 25)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wwika flash chính hãng/sub_6.jpg', 0, 25)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá thể thao phủi  Wikkka Flashhh Xanh 2022-2023/main.jpg', 1, 26)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá thể thao phủi  Wikkka Flashhh Xanh 2022-2023/sub_1.jpg', 0, 26)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá thể thao phủi  Wikkka Flashhh Xanh 2022-2023/sub_2.jpg', 0, 26)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá thể thao phủi  Wikkka Flashhh Xanh 2022-2023/sub_3.jpg', 0, 26)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá thể thao phủi  Wikkka Flashhh Xanh 2022-2023/sub_4.jpg', 0, 26)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá thể thao phủi  Wikkka Flashhh Xanh 2022-2023/sub_5.jpg', 0, 26)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá thể thao phủi  Wikkka Flashhh Xanh 2022-2023/sub_6.jpg', 0, 26)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá thể thao phủi  Wikkka Flashhh Xanh 2022-2023/sub_7.jpg', 0, 26)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/giày đá banh galaxy chính hãng/main.jpg', 1, 27)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/giày đá banh galaxy chính hãng/sub_1.jpg', 0, 27)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/giày đá banh galaxy chính hãng/sub_2.jpg', 0, 27)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash xanh biển 2022-2023/main.jpg', 1, 28)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash xanh biển 2022-2023/sub_1.jpg', 0, 28)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash xanh biển 2022-2023/sub_2.jpg', 0, 28)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash xanh biển 2022-2023/sub_3.jpg', 0, 28)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash xanh biển 2022-2023/sub_4.jpg', 0, 28)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWWika Flash xanh biển 2022-2023/sub_5.jpg', 0, 28)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh phủi thể thao  Wikaaa Flash tia chớp xanh blue/main.jpg', 1, 29)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh phủi thể thao  Wikaaa Flash tia chớp xanh blue/sub_1.jpg', 0, 29)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh phủi thể thao  Wikaaa Flash tia chớp xanh blue/sub_2.jpg', 0, 29)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh phủi thể thao  Wikaaa Flash tia chớp xanh blue/sub_3.jpg', 0, 29)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh phủi thể thao  Wikaaa Flash tia chớp xanh blue/sub_4.jpg', 0, 29)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày đá bóng Wwwka Flash xanh/main.jpg', 1, 30)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày đá bóng Wwwka Flash xanh/sub_1.jpg', 0, 30)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày đá bóng Wwwka Flash xanh/sub_2.jpg', 0, 30)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày đá bóng Wwwka Flash xanh/sub_3.jpg', 0, 30)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày đá bóng Wwwka Flash xanh/sub_4.jpg', 0, 30)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày đá bóng Wwwka Flash xanh/sub_5.jpg', 0, 30)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày đá bóng Wwwka Flash xanh/sub_6.jpg', 0, 30)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá Wwika Flash xám/main.jpg', 1, 31)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá Wwika Flash xám/sub_1.jpg', 0, 31)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá Wwika Flash xám/sub_2.jpg', 0, 31)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá Wwika Flash xám/sub_3.jpg', 0, 31)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá Wwika Flash xám/sub_4.jpg', 0, 31)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá Wwika Flash xám/sub_5.jpg', 0, 31)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá Wwika Flash xám/sub_6.jpg', 0, 31)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wika Flash chính hãng/main.jpg', 1, 32)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wika Flash chính hãng/sub_1.jpg', 0, 32)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wika Flash chính hãng/sub_2.jpg', 0, 32)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wika Flash chính hãng/sub_3.jpg', 0, 32)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wika Flash chính hãng/sub_4.jpg', 0, 32)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wika Flash chính hãng/sub_5.jpg', 0, 32)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá wika Flash chính hãng/sub_6.jpg', 0, 32)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá chính hãng wwwWika Flash cổ thun xanh cao cấp/main.jpg', 1, 33)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá chính hãng wwwWika Flash cổ thun xanh cao cấp/sub_1.jpg', 0, 33)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá chính hãng wwwWika Flash cổ thun xanh cao cấp/sub_2.jpg', 0, 33)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá chính hãng wwwWika Flash cổ thun xanh cao cấp/sub_3.jpg', 0, 33)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá chính hãng wwwWika Flash cổ thun xanh cao cấp/sub_4.jpg', 0, 33)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Wika Flash Xanh Biển mẫu giày đá banh thể thao Hot chưa từng Hot/main.jpg', 1, 34)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Wika Flash Xanh Biển mẫu giày đá banh thể thao Hot chưa từng Hot/sub_1.jpg', 0, 34)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Wika Flash Xanh Biển mẫu giày đá banh thể thao Hot chưa từng Hot/sub_2.jpg', 0, 34)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Wika Flash Xanh Biển mẫu giày đá banh thể thao Hot chưa từng Hot/sub_3.jpg', 0, 34)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Wika Flash Xanh Biển mẫu giày đá banh thể thao Hot chưa từng Hot/sub_4.jpg', 0, 34)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Wika Flash Xanh Biển mẫu giày đá banh thể thao Hot chưa từng Hot/sub_5.jpg', 0, 34)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Hãng giày wika fflash Xanh Biển, Giày thể thao đá bóng, đá banh cao cấp nhất năm/main.jpg', 1, 35)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Hãng giày wika fflash Xanh Biển, Giày thể thao đá bóng, đá banh cao cấp nhất năm/sub_1.jpg', 0, 35)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Hãng giày wika fflash Xanh Biển, Giày thể thao đá bóng, đá banh cao cấp nhất năm/sub_2.jpg', 0, 35)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Hãng giày wika fflash Xanh Biển, Giày thể thao đá bóng, đá banh cao cấp nhất năm/sub_3.jpg', 0, 35)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Hãng giày wika fflash Xanh Biển, Giày thể thao đá bóng, đá banh cao cấp nhất năm/sub_4.jpg', 0, 35)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Hãng giày wika fflash Xanh Biển, Giày thể thao đá bóng, đá banh cao cấp nhất năm/sub_5.jpg', 0, 35)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh cao cấp wwika flash/main.jpg', 1, 36)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh cao cấp wwika flash/sub_1.jpg', 0, 36)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh cao cấp wwika flash/sub_2.jpg', 0, 36)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh cao cấp wwika flash/sub_3.jpg', 0, 36)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh cao cấp wwika flash/sub_4.jpg', 0, 36)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Đôi giày đá banh cao cấp wwika flash/sub_5.jpg', 0, 36)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWika Flash cổ thun xanh lá 2022-2023/main.jpg', 1, 37)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWika Flash cổ thun xanh lá 2022-2023/sub_1.jpg', 0, 37)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWika Flash cổ thun xanh lá 2022-2023/sub_2.jpg', 0, 37)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWika Flash cổ thun xanh lá 2022-2023/sub_3.jpg', 0, 37)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWika Flash cổ thun xanh lá 2022-2023/sub_4.jpg', 0, 37)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/Giày bóng đá WWika Flash cổ thun xanh lá 2022-2023/sub_5.jpg', 0, 37)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/2 chiếc giày bóng đá wwika Flash Xanh biển 2022 2023/main.jpg', 1, 38)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/2 chiếc giày bóng đá wwika Flash Xanh biển 2022 2023/sub_1.jpg', 0, 38)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/2 chiếc giày bóng đá wwika Flash Xanh biển 2022 2023/sub_2.jpg', 0, 38)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/2 chiếc giày bóng đá wwika Flash Xanh biển 2022 2023/sub_3.jpg', 0, 38)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/2 chiếc giày bóng đá wwika Flash Xanh biển 2022 2023/sub_4.jpg', 0, 38)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Fila/2 chiếc giày bóng đá wwika Flash Xanh biển 2022 2023/sub_5.jpg', 0, 38)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Authentic Vans VN000EE3BLK - Black (Size/main.jpg', 1, 39)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Authentic Vans VN000EE3BLK - Black (Size/sub_1.jpg', 0, 39)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Authentic Vans VN000EE3BLK - Black (Size/sub_2.jpg', 0, 39)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Authentic Vans VN000EE3BLK - Black (Size/sub_3.jpg', 0, 39)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Authentic Vans VN000EE3BLK - Black (Size/sub_4.jpg', 0, 39)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Authentic Vans VN000EE3BLK - Black (Size/sub_5.jpg', 0, 39)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HNVY/main.jpg', 1, 40)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HNVY/sub_1.jpg', 0, 40)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HNVY/sub_2.jpg', 0, 40)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HNVY/sub_3.jpg', 0, 40)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HNVY/sub_4.jpg', 0, 40)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HNVY/sub_5.jpg', 0, 40)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HY28/main.jpg', 1, 41)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HY28/sub_1.jpg', 0, 41)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HY28/sub_2.jpg', 0, 41)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HY28/sub_3.jpg', 0, 41)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HY28/sub_4.jpg', 0, 41)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HY28/sub_5.jpg', 0, 41)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HY28/sub_6.jpg', 0, 41)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Sneaker Unisex Old Skool Vans - VN000D3HY28/sub_7.jpg', 0, 41)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBWW/main.jpg', 1, 42)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBWW/sub_1.jpg', 0, 42)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBWW/sub_2.jpg', 0, 42)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBWW/sub_3.jpg', 0, 42)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBWW/sub_4.jpg', 0, 42)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBWW/sub_5.jpg', 0, 42)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBWW/sub_6.jpg', 0, 42)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBLK/main.jpg', 1, 43)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBLK/sub_1.jpg', 0, 43)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBLK/sub_2.jpg', 0, 43)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBLK/sub_3.jpg', 0, 43)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBLK/sub_4.jpg', 0, 43)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBLK/sub_5.jpg', 0, 43)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Slip On Unisex Vans - VN000EYEBLK/sub_6.jpg', 0, 43)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Authentic SF Abalone VN0A5HYPAXQ/main.jpg', 1, 44)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Authentic SF Abalone VN0A5HYPAXQ/sub_1.jpg', 0, 44)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Authentic SF Abalone VN0A5HYPAXQ/sub_2.jpg', 0, 44)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Authentic SF Abalone VN0A5HYPAXQ/sub_3.jpg', 0, 44)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Authentic SF Abalone VN0A5HYPAXQ/sub_4.jpg', 0, 44)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Authentic SF Abalone VN0A5HYPAXQ/sub_5.jpg', 0, 44)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Classic Slip-On Eco Theory - VN000XG8AS1/main.jpg', 1, 45)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Classic Slip-On Eco Theory - VN000XG8AS1/sub_1.jpg', 0, 45)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Classic Slip-On Eco Theory - VN000XG8AS1/sub_2.jpg', 0, 45)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Classic Slip-On Eco Theory - VN000XG8AS1/sub_3.jpg', 0, 45)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Classic Slip-On Eco Theory - VN000XG8AS1/sub_4.jpg', 0, 45)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Classic Slip-On Eco Theory - VN000XG8AS1/sub_5.jpg', 0, 45)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Vans Classic Slip-On Eco Theory - VN000XG8AS1/sub_6.jpg', 0, 45)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Chuck 70 Natural White  Giày Converse Trắng 1970s Canvas/main.jpg', 1, 46)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Chuck 70 Natural White  Giày Converse Trắng 1970s Canvas/sub_1.jpg', 0, 46)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Chuck 70 Natural White  Giày Converse Trắng 1970s Canvas/sub_2.jpg', 0, 46)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Chuck 70 Natural White  Giày Converse Trắng 1970s Canvas/sub_3.jpg', 0, 46)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Chuck 70 Natural White  Giày Converse Trắng 1970s Canvas/sub_4.jpg', 0, 46)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball XP V200 mẫu mới/main.jpg', 1, 47)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball XP V200 mẫu mới/sub_1.jpg', 0, 47)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball XP V200 mẫu mới/sub_2.jpg', 0, 47)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball XP V200 mẫu mới/sub_3.jpg', 0, 47)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball XP V200 mẫu mới/sub_4.jpg', 0, 47)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball XP V200 mẫu mới/sub_5.jpg', 0, 47)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, pickleball XP V200 NamNữ size 36-44 chơi trên mọi mặt sân/main.jpg', 1, 48)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, pickleball XP V200 NamNữ size 36-44 chơi trên mọi mặt sân/sub_1.jpg', 0, 48)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, pickleball XP V200 NamNữ size 36-44 chơi trên mọi mặt sân/sub_2.jpg', 0, 48)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, pickleball XP V200 NamNữ size 36-44 chơi trên mọi mặt sân/sub_3.jpg', 0, 48)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, pickleball XP V200 NamNữ size 36-44 chơi trên mọi mặt sân/sub_4.jpg', 0, 48)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, pickleball XP V200 NamNữ size 36-44 chơi trên mọi mặt sân/sub_5.jpg', 0, 48)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Bata Thượng Đình trắng sọc xanh tặng kèm tất đá bóng/main.jpg', 1, 49)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Bata Thượng Đình trắng sọc xanh tặng kèm tất đá bóng/sub_1.jpg', 0, 49)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Bata Thượng Đình trắng sọc xanh tặng kèm tất đá bóng/sub_2.jpg', 0, 49)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Bata Thượng Đình trắng sọc xanh tặng kèm tất đá bóng/sub_3.jpg', 0, 49)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Bata Thượng Đình trắng sọc xanh tặng kèm tất đá bóng/sub_4.jpg', 0, 49)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball, cầu lông XP V200/main.jpg', 1, 50)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball, cầu lông XP V200/sub_1.jpg', 0, 50)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball, cầu lông XP V200/sub_2.jpg', 0, 50)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball, cầu lông XP V200/sub_3.jpg', 0, 50)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball, cầu lông XP V200/sub_4.jpg', 0, 50)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball, cầu lông XP V200/sub_5.jpg', 0, 50)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Pickleball, cầu lông XP V200/sub_6.jpg', 0, 50)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Mới Nhất 3 Màu Nổi Bật/main.jpg', 1, 51)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Mới Nhất 3 Màu Nổi Bật/sub_1.jpg', 0, 51)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Mới Nhất 3 Màu Nổi Bật/sub_2.jpg', 0, 51)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Mới Nhất 3 Màu Nổi Bật/sub_3.jpg', 0, 51)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Mới Nhất 3 Màu Nổi Bật/sub_4.jpg', 0, 51)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Mới Nhất 3 Màu Nổi Bật/sub_5.jpg', 0, 51)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, bóng chuyền VHD sói đầu đàn cổ thấp Infiniti - hàng công ty/main.jpg', 1, 52)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, bóng chuyền VHD sói đầu đàn cổ thấp Infiniti - hàng công ty/sub_1.jpg', 0, 52)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, bóng chuyền VHD sói đầu đàn cổ thấp Infiniti - hàng công ty/sub_2.jpg', 0, 52)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, bóng chuyền VHD sói đầu đàn cổ thấp Infiniti - hàng công ty/sub_3.jpg', 0, 52)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày cầu lông, bóng chuyền VHD sói đầu đàn cổ thấp Infiniti - hàng công ty/sub_4.jpg', 0, 52)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Nam Nữ/main.jpg', 1, 53)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Nam Nữ/sub_1.jpg', 0, 53)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Nam Nữ/sub_2.jpg', 0, 53)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Vans/Giày Tennis Nam Nữ/sub_3.jpg', 0, 53)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày bóng đá thể thao chính hãng WIKAAA FLASH xanh biển/main.jpg', 1, 54)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày bóng đá thể thao chính hãng WIKAAA FLASH xanh biển/sub_1.jpg', 0, 54)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày bóng đá thể thao chính hãng WIKAAA FLASH xanh biển/sub_2.jpg', 0, 54)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày bóng đá thể thao chính hãng WIKAAA FLASH xanh biển/sub_3.jpg', 0, 54)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày bóng đá thể thao chính hãng WIKAAA FLASH xanh biển/sub_4.jpg', 0, 54)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/main.jpg', 1, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_1.jpg', 0, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_2.jpg', 0, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_3.jpg', 0, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_4.jpg', 0, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_5.jpg', 0, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_6.jpg', 0, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_7.jpg', 0, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_8.jpg', 0, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_9.jpg', 0, 55)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao nam, giày chạy bộ đế êm nhẹ, thoáng khí đế cao su đúc, chống trơn trượt hạn chế mòn – BEE GEE – GNA1022B/sub_10.jpg', 0, 55)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng - PMCV/main.jpg', 1, 56)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng - PMCV/sub_1.jpg', 0, 56)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng - PMCV/sub_2.jpg', 0, 56)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng - PMCV/sub_3.jpg', 0, 56)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng - PMCV/sub_4.jpg', 0, 56)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng Futsanl 004/main.jpg', 1, 57)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng Futsanl 004/sub_1.jpg', 0, 57)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng Futsanl 004/sub_2.jpg', 0, 57)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng Futsanl 004/sub_3.jpg', 0, 57)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng Futsanl 004/sub_4.jpg', 0, 57)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Bóng Futsanl 004/sub_5.jpg', 0, 57)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Banh Cổ Cao 044CCDD/main.jpg', 1, 58)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Banh Cổ Cao 044CCDD/sub_1.jpg', 0, 58)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Banh Cổ Cao 044CCDD/sub_2.jpg', 0, 58)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Đá Banh Cổ Cao 044CCDD/sub_3.jpg', 0, 58)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/main.jpg', 1, 59)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/sub_1.jpg', 0, 59)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/sub_2.jpg', 0, 59)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/sub_3.jpg', 0, 59)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/sub_4.jpg', 0, 59)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/sub_5.jpg', 0, 59)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/sub_6.jpg', 0, 59)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/sub_7.jpg', 0, 59)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/sub_8.jpg', 0, 59)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s Hunter nam (40-44)869k/sub_9.jpg', 0, 59)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá banh Wika Tiger TGX - đế TF/main.jpg', 1, 60)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá banh Wika Tiger TGX - đế TF/sub_1.jpg', 0, 60)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá banh Wika Tiger TGX - đế TF/sub_2.jpg', 0, 60)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá banh Wika Tiger TGX - đế TF/sub_3.jpg', 0, 60)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá banh Wika Tiger TGX - đế TF/sub_4.jpg', 0, 60)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá banh Wika Tiger TGX - đế TF/sub_5.jpg', 0, 60)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/main.jpg', 1, 61)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/sub_1.jpg', 0, 61)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/sub_2.jpg', 0, 61)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/sub_3.jpg', 0, 61)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/sub_4.jpg', 0, 61)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/sub_5.jpg', 0, 61)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/sub_6.jpg', 0, 61)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/sub_7.jpg', 0, 61)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/sub_8.jpg', 0, 61)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam 869k(40-44)/sub_9.jpg', 0, 61)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Bóng Bàn Cầu Lông Asics Rivre CS Chính Hãng - Trắng Xanh - Chống Lật, Bám Sân, Thoáng Khí, Bền Bỉ/main.jpg', 1, 62)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Bóng Bàn Cầu Lông Asics Rivre CS Chính Hãng - Trắng Xanh - Chống Lật, Bám Sân, Thoáng Khí, Bền Bỉ/sub_1.jpg', 0, 62)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá bóng nam Wika Tiger TGX - Chính hãng/main.jpg', 1, 63)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá bóng nam Wika Tiger TGX - Chính hãng/sub_1.jpg', 0, 63)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá bóng nam Wika Tiger TGX - Chính hãng/sub_2.jpg', 0, 63)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá bóng nam Wika Tiger TGX - Chính hãng/sub_3.jpg', 0, 63)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày đá bóng nam Wika Tiger TGX - Chính hãng/sub_4.jpg', 0, 63)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/giày đá banh galaxy chính hãng/main.jpg', 1, 64)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/giày đá banh galaxy chính hãng/sub_1.jpg', 0, 64)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/giày đá banh galaxy chính hãng/sub_2.jpg', 0, 64)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày cầu lông, bóng bàn VHD sói đầu đàn Infiniti cổ thấp - Chính hãng/main.jpg', 1, 65)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày cầu lông, bóng bàn VHD sói đầu đàn Infiniti cổ thấp - Chính hãng/sub_1.jpg', 0, 65)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày cầu lông, bóng bàn VHD sói đầu đàn Infiniti cổ thấp - Chính hãng/sub_2.jpg', 0, 65)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày cầu lông, bóng bàn VHD sói đầu đàn Infiniti cổ thấp - Chính hãng/sub_3.jpg', 0, 65)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày cầu lông, bóng bàn VHD sói đầu đàn Infiniti cổ thấp - Chính hãng/sub_4.jpg', 0, 65)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/main.jpg', 1, 66)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/sub_1.jpg', 0, 66)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/sub_2.jpg', 0, 66)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/sub_3.jpg', 0, 66)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/sub_4.jpg', 0, 66)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/sub_5.jpg', 0, 66)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/sub_6.jpg', 0, 66)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/sub_7.jpg', 0, 66)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/sub_8.jpg', 0, 66)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày Thể Thao Nam Biti''s Hunter Street HSU000100DEN (Đen)/sub_9.jpg', 0, 66)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/main.jpg', 1, 67)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_1.jpg', 0, 67)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_2.jpg', 0, 67)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_3.jpg', 0, 67)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_4.jpg', 0, 67)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_5.jpg', 0, 67)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_6.jpg', 0, 67)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_7.jpg', 0, 67)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_8.jpg', 0, 67)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_9.jpg', 0, 67)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/main.jpg', 1, 68)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_1.jpg', 0, 68)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_2.jpg', 0, 68)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_3.jpg', 0, 68)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_4.jpg', 0, 68)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_5.jpg', 0, 68)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_6.jpg', 0, 68)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_7.jpg', 0, 68)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_8.jpg', 0, 68)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/MLB/Giày thể thao Biti''s nam (39-44)/sub_9.jpg', 0, 68)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball XP Xampo Vanta mẫu mới - Chính hãng/main.jpg', 1, 69)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball XP Xampo Vanta mẫu mới - Chính hãng/sub_1.jpg', 0, 69)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball XP Xampo Vanta mẫu mới - Chính hãng/sub_2.jpg', 0, 69)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball XP Xampo Vanta mẫu mới - Chính hãng/sub_3.jpg', 0, 69)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball XP Xampo Vanta mẫu mới - Chính hãng/sub_4.jpg', 0, 69)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball XP Xampo Vanta mẫu mới - Chính hãng/sub_5.jpg', 0, 69)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball XP Xampo Vanta mẫu mới - Chính hãng/sub_6.jpg', 0, 69)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày TennisPickleball ASICS Gel Game 9 Cao Cấp - Trắng Xanh - Thiết Kế Thoáng Khí - Độ Bám Tối Ưu - Êm Ái - Bền Bỉ/main.jpg', 1, 70)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày TennisPickleball ASICS Gel Game 9 Cao Cấp - Trắng Xanh - Thiết Kế Thoáng Khí - Độ Bám Tối Ưu - Êm Ái - Bền Bỉ/sub_1.jpg', 0, 70)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày chơi thể thao pickleball Lefus L029/main.jpg', 1, 71)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày chơi thể thao pickleball Lefus L029/sub_1.jpg', 0, 71)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày chơi thể thao pickleball Lefus L029/sub_2.jpg', 0, 71)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày chơi thể thao pickleball Lefus L029/sub_3.jpg', 0, 71)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày chơi thể thao pickleball Lefus L029/sub_4.jpg', 0, 71)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày chơi thể thao pickleball Lefus L029/sub_5.jpg', 0, 71)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/[Tăng 1 size] Giày pickleball XP Xampo Max - Đế kếp chống xoắn, chơi trên mọi mặt sân - Size 36-44/main.jpg', 1, 72)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/[Tăng 1 size] Giày pickleball XP Xampo Max - Đế kếp chống xoắn, chơi trên mọi mặt sân - Size 36-44/sub_1.jpg', 0, 72)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/[Tăng 1 size] Giày pickleball XP Xampo Max - Đế kếp chống xoắn, chơi trên mọi mặt sân - Size 36-44/sub_2.jpg', 0, 72)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/[Tăng 1 size] Giày pickleball XP Xampo Max - Đế kếp chống xoắn, chơi trên mọi mặt sân - Size 36-44/sub_3.jpg', 0, 72)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/[Tăng 1 size] Giày pickleball XP Xampo Max - Đế kếp chống xoắn, chơi trên mọi mặt sân - Size 36-44/sub_4.jpg', 0, 72)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/[Tăng 1 size] Giày pickleball XP Xampo Max - Đế kếp chống xoắn, chơi trên mọi mặt sân - Size 36-44/sub_5.jpg', 0, 72)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới đế kếp chống xoắn - Hàng chính hãng/main.jpg', 1, 73)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới đế kếp chống xoắn - Hàng chính hãng/sub_1.jpg', 0, 73)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới đế kếp chống xoắn - Hàng chính hãng/sub_2.jpg', 0, 73)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới đế kếp chống xoắn - Hàng chính hãng/sub_3.jpg', 0, 73)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới đế kếp chống xoắn - Hàng chính hãng/sub_4.jpg', 0, 73)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới đế kếp chống xoắn - Hàng chính hãng/sub_5.jpg', 0, 73)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball, cầu lông XP Xampo Max mẫu mới - Chính hãng/main.jpg', 1, 74)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball, cầu lông XP Xampo Max mẫu mới - Chính hãng/sub_1.jpg', 0, 74)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball, cầu lông XP Xampo Max mẫu mới - Chính hãng/sub_2.jpg', 0, 74)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball, cầu lông XP Xampo Max mẫu mới - Chính hãng/sub_3.jpg', 0, 74)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball, cầu lông XP Xampo Max mẫu mới - Chính hãng/sub_4.jpg', 0, 74)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới - đế kếp 2 lớp + thanh chống xoắn - Chính hãng/main.jpg', 1, 75)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới - đế kếp 2 lớp + thanh chống xoắn - Chính hãng/sub_1.jpg', 0, 75)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới - đế kếp 2 lớp + thanh chống xoắn - Chính hãng/sub_2.jpg', 0, 75)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông XP Xampo Max mẫu mới - đế kếp 2 lớp + thanh chống xoắn - Chính hãng/sub_3.jpg', 0, 75)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/main.jpg', 1, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_1.jpg', 0, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_2.jpg', 0, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_3.jpg', 0, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_4.jpg', 0, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_5.jpg', 0, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_6.jpg', 0, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_7.jpg', 0, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_8.jpg', 0, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_9.jpg', 0, 76)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày thời trang thể thao Nike Air Zoom-Type ‘Black Menta’ CJ2033-010 - Hàng chính hãng/sub_10.jpg', 0, 76)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Speed Art 28020 Trắng Xanh Dương- Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp/main.jpg', 1, 77)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Speed Art 28020 Trắng Xanh Dương- Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp/sub_1.jpg', 0, 77)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Speed Art 28020 Trắng Xanh Dương- Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp/sub_2.jpg', 0, 77)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Speed Art 28020 Trắng Xanh Dương- Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp/sub_3.jpg', 0, 77)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Speed Art 28020 Trắng Xanh Mint - Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp/main.jpg', 1, 78)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Speed Art 28020 Trắng Xanh Mint - Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp/sub_1.jpg', 0, 78)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Speed Art 28020 Trắng Xanh Mint - Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp/sub_2.jpg', 0, 78)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Speed Art 28020 Trắng Xanh Mint - Chống Trượt, Êm Chân, Hiệu Suất Cao, Phong Cách Đẳng Cấp/sub_3.jpg', 0, 78)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông Kaiwin đế kếp chống xoắn giảm chấn - chính hãng/main.jpg', 1, 79)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông Kaiwin đế kếp chống xoắn giảm chấn - chính hãng/sub_1.jpg', 0, 79)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông Kaiwin đế kếp chống xoắn giảm chấn - chính hãng/sub_2.jpg', 0, 79)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball, cầu lông Kaiwin đế kếp chống xoắn giảm chấn - chính hãng/sub_3.jpg', 0, 79)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày cầu lông, pickleball, giày thể thao tập gym đa năng XP Xampo Vanta - Chính hãng/main.jpg', 1, 80)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày cầu lông, pickleball, giày thể thao tập gym đa năng XP Xampo Vanta - Chính hãng/sub_1.jpg', 0, 80)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày cầu lông, pickleball, giày thể thao tập gym đa năng XP Xampo Vanta - Chính hãng/sub_2.jpg', 0, 80)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày cầu lông, pickleball, giày thể thao tập gym đa năng XP Xampo Vanta - Chính hãng/sub_3.jpg', 0, 80)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày cầu lông, pickleball, giày thể thao tập gym đa năng XP Xampo Vanta - Chính hãng/sub_4.jpg', 0, 80)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày cầu lông, pickleball, giày thể thao tập gym đa năng XP Xampo Vanta - Chính hãng/sub_5.jpg', 0, 80)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball Apavi A016, giày chơi thể thao chuyên dụng đế kếp 2 lớp siêu bền/main.jpg', 1, 81)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball Apavi A016, giày chơi thể thao chuyên dụng đế kếp 2 lớp siêu bền/sub_1.jpg', 0, 81)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball Apavi A016, giày chơi thể thao chuyên dụng đế kếp 2 lớp siêu bền/sub_2.jpg', 0, 81)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball Apavi A016, giày chơi thể thao chuyên dụng đế kếp 2 lớp siêu bền/sub_3.jpg', 0, 81)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball Apavi A016, giày chơi thể thao chuyên dụng đế kếp 2 lớp siêu bền/sub_4.jpg', 0, 81)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball Apavi A016, giày chơi thể thao chuyên dụng đế kếp 2 lớp siêu bền/sub_5.jpg', 0, 81)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày pickleball Apavi A016, giày chơi thể thao chuyên dụng đế kếp 2 lớp siêu bền/sub_6.jpg', 0, 81)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Lefus L301/main.jpg', 1, 82)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Lefus L301/sub_1.jpg', 0, 82)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Lefus L301/sub_2.jpg', 0, 82)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Lefus L301/sub_3.jpg', 0, 82)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Lefus L301/sub_4.jpg', 0, 82)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Pickleball Lefus L301/sub_5.jpg', 0, 82)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Bóng Bàn Asics Hyperbeat 4 Trắng Chính Hãng Nhật Bản - Siêu Bám Sân, Bền Đế, Hỗ Trợ Di Chuyển Cực Nhanh/main.jpg', 1, 83)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Puma/Giày Bóng Bàn Asics Hyperbeat 4 Trắng Chính Hãng Nhật Bản - Siêu Bám Sân, Bền Đế, Hỗ Trợ Di Chuyển Cực Nhanh/sub_1.jpg', 0, 83)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Domba Germany Trainer Trắng-Xám nhạt (White - Light Grey) GT-8123/main.jpg', 1, 84)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Domba Germany Trainer Trắng-Xám nhạt (White - Light Grey) GT-8123/sub_1.jpg', 0, 84)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Domba Germany Trainer Trắng-Xám nhạt (White - Light Grey) GT-8123/sub_2.jpg', 0, 84)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Domba Germany Trainer Trắng-Xám nhạt (White - Light Grey) GT-8123/sub_3.jpg', 0, 84)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC/main.jpg', 1, 85)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC/sub_1.jpg', 0, 85)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC/sub_2.jpg', 0, 85)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC/sub_3.jpg', 0, 85)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC/sub_4.jpg', 0, 85)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC/sub_5.jpg', 0, 85)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC/sub_6.jpg', 0, 85)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC/sub_7.jpg', 0, 85)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY DOMBA TRẮNG TIE-DYE THỜI TRANG HÀN QUỐC/sub_8.jpg', 0, 85)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY THỂ THAO NEW TENNIS, CHẠY BỘ/main.jpg', 1, 86)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY THỂ THAO NEW TENNIS, CHẠY BỘ/sub_1.jpg', 0, 86)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY THỂ THAO NEW TENNIS, CHẠY BỘ/sub_2.jpg', 0, 86)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY THỂ THAO NEW TENNIS, CHẠY BỘ/sub_3.jpg', 0, 86)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/GIÀY THỂ THAO NEW TENNIS, CHẠY BỘ/sub_4.jpg', 0, 86)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Run Star Hike Black High Top  Giày Converse Thể Thao Đế Cao 166800C/main.jpg', 1, 87)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Run Star Hike Black High Top  Giày Converse Thể Thao Đế Cao 166800C/sub_1.jpg', 0, 87)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Run Star Hike Black High Top  Giày Converse Thể Thao Đế Cao 166800C/sub_2.jpg', 0, 87)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Run Star Hike Black High Top  Giày Converse Thể Thao Đế Cao 166800C/sub_3.jpg', 0, 87)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Run Star Hike Black High Top  Giày Converse Thể Thao Đế Cao 166800C/sub_4.jpg', 0, 87)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Sneaker Convere Chuck Taylor All Star 1970s Hi Top 162053C/main.jpg', 1, 88)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Sneaker Convere Chuck Taylor All Star 1970s Hi Top 162053C/sub_1.jpg', 0, 88)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Sneaker Convere Chuck Taylor All Star 1970s Hi Top 162053C/sub_2.jpg', 0, 88)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Sneaker Convere Chuck Taylor All Star 1970s Hi Top 162053C/sub_3.jpg', 0, 88)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Sneaker Convere Chuck Taylor All Star 1970s Hi Top 162053C/sub_4.jpg', 0, 88)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Sneaker Convere Chuck Taylor All Star 1970s Hi Top 162053C/sub_5.jpg', 0, 88)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Nam Biti''s Hunter Core/main.jpg', 1, 89)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Nam Biti''s Hunter Core/sub_1.jpg', 0, 89)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Nam Biti''s Hunter Core/sub_2.jpg', 0, 89)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Nam Biti''s Hunter Core/sub_3.jpg', 0, 89)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Nam Biti''s Hunter Core/sub_4.jpg', 0, 89)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Nam Biti''s Hunter Core/sub_5.jpg', 0, 89)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Nam Biti''s Hunter Core/sub_6.jpg', 0, 89)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Nam Biti''s Hunter Core/sub_7.jpg', 0, 89)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter nam (39-45) 969k/main.jpg', 1, 90)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter nam (39-45) 969k/sub_1.jpg', 0, 90)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter nam (39-45) 969k/sub_2.jpg', 0, 90)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter nam (39-45) 969k/sub_3.jpg', 0, 90)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter nam (39-45) 969k/sub_4.jpg', 0, 90)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter nam (39-45) 969k/sub_5.jpg', 0, 90)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter nam (39-45) 969k/sub_6.jpg', 0, 90)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter nam (39-45) 969k/sub_7.jpg', 0, 90)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter nam (39-45) 969k/sub_8.jpg', 0, 90)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Parchment Low  Giày Converse 1970s Kem Cổ Thấp Egret 162062C/main.jpg', 1, 91)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Parchment Low  Giày Converse 1970s Kem Cổ Thấp Egret 162062C/sub_1.jpg', 0, 91)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Parchment Low  Giày Converse 1970s Kem Cổ Thấp Egret 162062C/sub_2.jpg', 0, 91)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Parchment Low  Giày Converse 1970s Kem Cổ Thấp Egret 162062C/sub_3.jpg', 0, 91)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Parchment Low  Giày Converse 1970s Kem Cổ Thấp Egret 162062C/sub_4.jpg', 0, 91)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Parchment Low  Giày Converse 1970s Kem Cổ Thấp Egret 162062C/sub_5.jpg', 0, 91)

INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter (39-45) 969k/main.jpg', 1, 92)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter (39-45) 969k/sub_1.jpg', 0, 92)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter (39-45) 969k/sub_2.jpg', 0, 92)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter (39-45) 969k/sub_3.jpg', 0, 92)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter (39-45) 969k/sub_4.jpg', 0, 92)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter (39-45) 969k/sub_5.jpg', 0, 92)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter (39-45) 969k/sub_6.jpg', 0, 92)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter (39-45) 969k/sub_7.jpg', 0, 92)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày thể thao Bitis Hunter (39-45) 969k/sub_8.jpg', 0, 92)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Black Low  Giày Converse Đen 1970s Cổ Thấp 162058C/main.jpg', 1, 93)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Black Low  Giày Converse Đen 1970s Cổ Thấp 162058C/sub_1.jpg', 0, 93)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Black Low  Giày Converse Đen 1970s Cổ Thấp 162058C/sub_2.jpg', 0, 93)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Black Low  Giày Converse Đen 1970s Cổ Thấp 162058C/sub_3.jpg', 0, 93)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Black Low  Giày Converse Đen 1970s Cổ Thấp 162058C/sub_4.jpg', 0, 93)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Black Low  Giày Converse Đen 1970s Cổ Thấp 162058C/sub_5.jpg', 0, 93)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Chuck 70 Black Low  Giày Converse Đen 1970s Cổ Thấp 162058C/sub_6.jpg', 0, 93)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/main.jpg', 1, 94)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_1.jpg', 0, 94)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_2.jpg', 0, 94)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_3.jpg', 0, 94)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_4.jpg', 0, 94)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_5.jpg', 0, 94)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_6.jpg', 0, 94)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_7.jpg', 0, 94)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_8.jpg', 0, 94)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_9.jpg', 0, 94)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/main.jpg', 1, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_1.jpg', 0, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_2.jpg', 0, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_3.jpg', 0, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_4.jpg', 0, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_5.jpg', 0, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_6.jpg', 0, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_7.jpg', 0, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_8.jpg', 0, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_9.jpg', 0, 95)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Bitis Hunter nam (39-45)699k/sub_10.jpg', 0, 95)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Converse Run Star Motion Black High  Giày Thể Thao Đế Cao 171545C/main.jpg', 1, 96)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Converse Run Star Motion Black High  Giày Thể Thao Đế Cao 171545C/sub_1.jpg', 0, 96)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Converse Run Star Motion Black High  Giày Thể Thao Đế Cao 171545C/sub_2.jpg', 0, 96)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Converse Run Star Motion Black High  Giày Thể Thao Đế Cao 171545C/sub_3.jpg', 0, 96)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Converse Run Star Motion Black High  Giày Thể Thao Đế Cao 171545C/sub_4.jpg', 0, 96)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Converse Run Star Hike Twisted Classic Foundational 166800C/main.jpg', 1, 97)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Converse Run Star Hike Twisted Classic Foundational 166800C/sub_1.jpg', 0, 97)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Converse Run Star Hike Twisted Classic Foundational 166800C/sub_2.jpg', 0, 97)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Converse Run Star Hike Twisted Classic Foundational 166800C/sub_3.jpg', 0, 97)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Converse Run Star Hike Twisted Classic Foundational 166800C/sub_4.jpg', 0, 97)


INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Biti''s Hunter Core Nam HSM009000/main.jpg', 1, 98)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Biti''s Hunter Core Nam HSM009000/sub_1.jpg', 0, 98)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Biti''s Hunter Core Nam HSM009000/sub_2.jpg', 0, 98)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Biti''s Hunter Core Nam HSM009000/sub_3.jpg', 0, 98)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Biti''s Hunter Core Nam HSM009000/sub_4.jpg', 0, 98)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Biti''s Hunter Core Nam HSM009000/sub_5.jpg', 0, 98)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Biti''s Hunter Core Nam HSM009000/sub_6.jpg', 0, 98)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Biti''s Hunter Core Nam HSM009000/sub_7.jpg', 0, 98)
INSERT INTO AnhSanPham (HinhAnh, MacDinh, MaSanPham) VALUES (N'Images/Reebok/Giày Thể Thao Biti''s Hunter Core Nam HSM009000/sub_8.jpg', 0, 98)

-- 9. Bảng biến thể sản phẩm
INSERT INTO BienTheSanPham (MaSanPham, MaKichCo, MaMau, SoLuongTon) VALUES
(1,3,1,67),(1,4,1,89),(1,5,1,104),(1,6,1,112),(1,7,1,98),(1,8,1,76),(1,9,1,53),
(1,3,2,55),(1,4,2,78),(1,5,2,93),(1,6,2,101),(1,7,2,87),(1,8,2,65),
(1,4,3,71),(1,5,3,86),(1,6,3,94),(1,7,3,82),(1,8,3,61),
(1,5,5,59),(1,6,5,77),(1,7,5,85),(1,8,5,63),
(1,5,4,48),(1,6,4,66),(1,7,4,74),

(2,1,2,138),(2,2,2,159),(2,3,2,172),(2,4,2,155),(2,5,2,131),(2,6,2,98),
(2,1,1,122),(2,2,1,144),(2,3,1,157),(2,4,1,139),(2,5,1,116),(2,6,1,83),
(2,1,7,105),(2,2,7,127),(2,3,7,141),(2,4,7,124),(2,5,7,100),
(2,2,10,88),(2,3,10,102),(2,4,10,115),(2,5,10,91),
(2,1,8,76),(2,2,8,94),

(3,1,5,95),(3,2,5,116),(3,3,5,129),(3,4,5,142),(3,5,5,118),(3,6,5,84),
(3,1,2,107),(3,2,2,128),(3,3,2,141),(3,4,2,124),(3,5,2,100),
(3,1,1,99),(3,2,1,113),(3,3,1,126),(3,4,1,109),
(3,2,7,82),(3,3,7,96),(3,4,7,79),

(4,1,4,82),(4,2,4,103),(4,3,4,116),(4,4,4,129),(4,5,4,105),(4,6,4,71),
(4,1,1,94),(4,2,1,108),(4,3,1,121),(4,4,1,104),
(4,2,2,87),(4,3,2,101),(4,4,2,114),

(5,2,1,112),(5,3,1,133),(5,4,1,146),(5,5,1,129),(5,6,1,95),
(5,2,2,101),(5,3,2,122),(5,4,2,135),(5,5,2,118),(5,6,2,84),
(5,2,5,88),(5,3,5,102),(5,4,5,115),(5,5,5,98),
(5,3,3,77),(5,4,3,91),

(6,1,7,165),(6,2,7,178),(6,3,7,191),(6,4,7,174),(6,5,7,150),(6,6,7,116),
(6,1,2,148),(6,2,2,161),(6,3,2,174),(6,4,2,157),(6,5,2,133),
(6,1,1,137),(6,2,1,150),(6,3,1,163),

(7,5,1,88),(7,6,1,104),(7,7,1,119),(7,8,1,132),(7,9,1,108),
(7,5,3,77),(7,6,3,93),(7,7,3,108),(7,8,3,121),(7,9,3,97),
(7,5,2,66),(7,6,2,82),(7,7,2,95),(7,8,2,108),
(7,6,5,71),(7,7,5,84),

(8,4,2,99),(8,5,2,115),(8,6,2,130),(8,7,2,143),(8,8,2,126),(8,9,2,102),
(8,4,1,91),(8,5,1,107),(8,6,1,122),(8,7,1,135),(8,8,1,118),
(8,5,3,80),(8,6,3,96),(8,7,3,109),

(9,5,1,105),(9,6,1,121),(9,7,1,136),(9,8,1,149),(9,9,1,125),
(9,5,2,94),(9,6,2,110),(9,7,2,123),(9,8,2,136),
(9,6,4,83),(9,7,4,99),(9,8,4,112),

(10,1,1,192),(10,2,1,208),(10,3,1,221),(10,4,1,204),(10,5,1,180),(10,6,1,155),
(10,1,2,178),(10,2,2,194),(10,3,2,207),(10,4,2,190),(10,5,2,166),
(10,2,3,141),(10,3,3,157),(10,4,3,170),(10,5,3,153),
(10,3,10,128),(10,4,10,144),

(11,1,2,199),(11,2,2,215),(11,3,2,228),(11,4,2,211),(11,5,2,187),
(11,1,1,166),(11,2,1,182),(11,3,1,195),(11,4,1,178),
(11,2,7,152),(11,3,7,168),(11,4,7,181),

(12,1,1,185),(12,2,1,201),(12,3,1,214),(12,4,1,197),(12,5,1,173),
(12,1,2,171),(12,2,2,187),(12,3,2,200),(12,4,2,183),
(12,2,3,136),(12,3,3,152),

(13,3,1,148),(13,4,1,164),(13,5,1,177),(13,6,1,160),
(13,3,2,133),(13,4,2,149),(13,5,2,162),(13,6,2,145),
(13,4,3,118),(13,5,3,134),(13,6,3,147),

(14,4,2,155),(14,5,2,171),(14,6,2,184),(14,7,2,167),
(14,4,1,144),(14,5,1,160),(14,6,1,173),(14,7,1,156),
(14,5,3,129),(14,6,3,145),

(15,2,1,205),(15,3,1,221),(15,4,1,234),(15,5,1,210),
(15,2,2,191),(15,3,2,207),(15,4,2,220),(15,5,2,196),
(15,3,10,174),(15,4,10,190),

(16,1,2,188),(16,2,2,204),(16,3,2,217),(16,4,2,200),
(16,1,1,177),(16,2,1,193),(16,3,1,206),(16,4,1,189),
(16,2,7,159),(16,3,7,175),

(17,3,3,144),(17,4,3,160),(17,5,3,173),(17,6,3,156),
(17,3,1,133),(17,4,1,149),(17,5,1,162),
(17,4,2,138),(17,5,2,154),

(18,4,1,172),(18,5,1,188),(18,6,1,201),(18,7,1,184),
(18,4,2,161),(18,5,2,177),(18,6,2,190),(18,7,2,173),
(18,5,3,146),(18,6,3,162),

(19,2,2,194),(19,3,2,210),(19,4,2,223),(19,5,2,206),
(19,2,1,183),(19,3,1,199),(19,4,1,212),(19,5,1,195),
(19,3,7,168),(19,4,7,184),

(20,3,1,151),(20,4,1,167),(20,5,1,180),(20,6,1,163),(20,7,1,146),
(20,3,2,140),(20,4,2,156),(20,5,2,169),(20,6,2,152),(20,7,2,135),
(20,4,3,125),(20,5,3,141),(20,6,3,154),
(20,4,10,114),(20,5,10,130),(20,6,10,143),
(20,5,5,103),(20,6,5,119),

(21,4,2,177),(21,5,2,193),(21,6,2,206),(21,7,2,189),(21,8,2,165),
(21,4,1,166),(21,5,1,182),(21,6,1,195),(21,7,1,178),
(21,5,3,155),(21,6,3,171),(21,7,3,184),
(21,5,7,133),(21,6,7,149),

(22,3,1,159),(22,4,1,175),(22,5,1,188),(22,6,1,171),(22,7,1,154),
(22,3,2,148),(22,4,2,164),(22,5,2,177),(22,6,2,160),
(22,4,5,137),(22,5,5,153),(22,6,5,166),
(22,4,4,126),(22,5,4,142),

(23,2,2,183),(23,3,2,199),(23,4,2,212),(23,5,2,195),(23,6,2,171),
(23,2,1,172),(23,3,1,188),(23,4,1,201),(23,5,1,184),
(23,3,3,161),(23,4,3,177),(23,5,3,190),

(24,4,1,139),(24,5,1,155),(24,6,1,168),(24,7,1,151),(24,8,1,127),
(24,4,2,128),(24,5,2,144),(24,6,2,157),(24,7,2,140),
(24,5,10,116),(24,6,10,132),(24,7,10,145),

(25,5,1,112),(25,6,1,128),(25,7,1,141),(25,8,1,154),(25,9,1,137),(25,5,2,101),(25,6,2,117),(25,7,2,130),(25,8,2,143),(25,9,2,126),
(25,5,3,90),(25,6,3,106),(25,7,3,119),(25,8,3,132),

(26,4,3,119),(26,5,3,135),(26,6,3,148),(26,7,3,161),(26,8,3,144),(26,9,3,127),
(26,4,1,108),(26,5,1,124),(26,6,1,137),(26,7,1,150),

(27,5,5,106),(27,6,5,122),(27,7,5,135),(27,8,5,148),(27,9,5,131),
(27,5,2,95),(27,6,2,111),(27,7,2,124),(27,8,2,137),

(28,5,2,129),(28,6,2,145),(28,7,2,158),(28,8,2,171),(28,9,2,154),
(28,5,1,118),(28,6,1,134),(28,7,1,147),(28,8,1,160),(28,9,1,143),
(28,6,3,107),(28,7,3,123),

(29,5,1,118),(29,6,1,134),(29,7,1,147),(29,8,1,160),(29,9,1,143),
(29,5,2,107),(29,6,2,123),(29,7,2,136),(29,8,2,149),
(29,6,4,96),(29,7,4,112),

(30,4,4,125),(30,5,4,141),(30,6,4,154),(30,7,4,137),(30,8,4,120),
(30,4,1,114),(30,5,1,130),(30,6,1,143),(30,7,1,126),
(30,5,2,103),(30,6,2,119),

(31,5,6,99),(31,6,6,115),(31,7,6,128),(31,8,6,141),(31,9,6,124),
(31,5,1,88),(31,6,1,104),(31,7,1,117),(31,8,1,130),

(32,5,1,133),(32,6,1,149),(32,7,1,162),(32,8,1,145),(32,9,1,128),
(32,5,2,122),(32,6,2,138),(32,7,2,151),(32,8,2,134),

(33,4,2,141),(33,5,2,157),(33,6,2,170),(33,7,2,153),(33,8,2,136),
(33,4,1,130),(33,5,1,146),(33,6,1,159),(33,7,1,142),

(34,5,3,116),(34,6,3,132),(34,7,3,145),(34,8,3,128),(34,9,3,111),
(34,5,1,105),(34,6,1,121),(34,7,1,134),

(35,5,1,127),(35,6,1,143),(35,7,1,156),(35,8,1,139),(35,9,1,122),
(35,5,2,116),(35,6,2,132),(35,7,2,145),(35,8,2,128),

(36,4,7,108),(36,5,7,124),(36,6,7,137),(36,7,7,120),(36,8,7,103),
(36,4,2,97),(36,5,2,113),(36,6,2,126),(36,7,2,109),

(37,5,2,144),(37,6,2,160),(37,7,2,173),(37,8,2,156),(37,9,2,139),
(37,5,1,133),(37,6,1,149),(37,7,1,162),

(38,5,1,105),(38,6,1,121),(38,7,1,134),(38,8,1,117),(38,9,1,100),
(38,5,3,94),(38,6,3,110),(38,7,3,123),(38,8,3,106),

(39,4,5,137),(39,5,5,153),(39,6,5,166),(39,7,5,149),(39,8,5,132),
(39,4,1,126),(39,5,1,142),(39,6,1,155),

(40,5,4,121),(40,6,4,137),(40,7,4,150),(40,8,4,133),(40,9,4,116),
(40,5,2,110),(40,6,2,126),(40,7,2,139),

(41,5,1,114),(41,6,1,130),(41,7,1,143),(41,8,1,126),(41,9,1,109),
(41,5,2,103),(41,6,2,119),(41,7,2,132),(41,8,2,115),

(42,4,2,149),(42,5,2,165),(42,6,2,178),(42,7,2,161),(42,8,2,144),
(42,4,1,138),(42,5,1,154),(42,6,1,167),(42,7,1,150),

(43,5,3,131),(43,6,3,147),(43,7,3,160),(43,8,3,143),(43,9,3,126),
(43,5,1,120),(43,6,1,136),(43,7,1,149),

(44,5,1,123),(44,6,1,139),(44,7,1,152),(44,8,1,135),(44,9,1,118),
(44,5,2,112),(44,6,2,128),(44,7,2,141),

(45,4,2,156),(45,5,2,172),(45,6,2,185),(45,7,2,168),(45,8,2,151),
(45,4,1,145),(45,5,1,161),(45,6,1,174),(45,7,1,157),

(46,5,5,110),(46,6,5,126),(46,7,5,139),(46,8,5,122),(46,9,5,105),
(46,5,1,99),(46,6,1,115),(46,7,1,128),

(47,5,1,142),(47,6,1,158),(47,7,1,171),(47,8,1,154),(47,9,1,137),
(47,5,2,131),(47,6,2,147),(47,7,2,160),(47,8,2,143),

(48,4,2,135),(48,5,2,151),(48,6,2,164),(48,7,2,147),(48,8,2,130),
(48,4,1,124),(48,5,1,140),(48,6,1,153),(48,7,1,136),

(49,5,3,118),(49,6,3,134),(49,7,3,147),(49,8,3,130),(49,9,3,113),
(49,5,1,107),(49,6,1,123),(49,7,1,136),

(50,5,1,136),(50,6,1,152),(50,7,1,165),(50,8,1,148),(50,9,1,131),
(50,5,2,125),(50,6,2,141),(50,7,2,154),(50,8,2,137),

(51,4,2,143),(51,5,2,159),(51,6,2,172),(51,7,2,155),(51,8,2,138),
(51,4,1,132),(51,5,1,148),(51,6,1,161),(51,7,1,144),

(52,5,1,111),(52,6,1,127),(52,7,1,140),(52,8,1,123),(52,9,1,106),
(52,5,3,100),(52,6,3,116),(52,7,3,129),

(53,5,4,129),(53,6,4,145),(53,7,4,158),(53,8,4,141),(53,9,4,124),
(53,5,1,118),(53,6,1,134),(53,7,1,147),

(54,4,2,161),(54,5,2,177),(54,6,2,190),(54,7,2,173),(54,8,2,156),
(54,4,1,150),(54,5,1,166),(54,6,1,179),

(55,5,1,119),(55,6,1,135),(55,7,1,148),(55,8,1,131),(55,9,1,114),
(55,5,2,108),(55,6,2,124),(55,7,2,137),

(56,5,3,113),(56,6,3,129),(56,7,3,142),(56,8,3,125),(56,9,3,108),
(56,5,1,102),(56,6,1,118),(56,7,1,131),

(57,4,5,146),(57,5,5,162),(57,6,5,175),(57,7,5,158),(57,8,5,141),
(57,4,1,135),(57,5,1,151),(57,6,1,164),

(58,5,2,132),(58,6,2,148),(58,7,2,161),(58,8,2,144),(58,9,2,127),
(58,5,1,121),(58,6,1,137),(58,7,1,150),

(59,5,1,125),(59,6,1,141),(59,7,1,154),(59,8,1,137),(59,9,1,120),
(59,5,2,114),(59,6,2,130),(59,7,2,143),

(60,4,2,152),(60,5,2,168),(60,6,2,181),(60,7,2,164),(60,8,2,147),
(60,4,1,141),(60,5,1,157),(60,6,1,170),(60,7,1,153),

(61,5,1,98),(61,6,1,114),(61,7,1,127),(61,8,1,140),(61,9,1,123),
(61,5,2,87),(61,6,2,103),(61,7,2,116),(61,8,2,129),
(61,6,3,76),(61,7,3,92),

(62,4,2,159),(62,5,2,175),(62,6,2,188),(62,7,2,171),(62,8,2,154),
(62,4,1,148),(62,5,1,164),(62,6,1,177),(62,7,1,160),

(63,5,3,122),(63,6,3,138),(63,7,3,151),(63,8,3,134),(63,9,3,117),
(63,5,1,111),(63,6,1,127),(63,7,1,140),

(64,5,1,141),(64,6,1,157),(64,7,1,170),(64,8,1,153),(64,9,1,136),
(64,5,2,130),(64,6,2,146),(64,7,2,159),

(65,4,2,148),(65,5,2,164),(65,6,2,177),(65,7,2,160),(65,8,2,143),
(65,4,1,137),(65,5,1,153),(65,6,1,166),

(66,5,1,107),(66,6,1,123),(66,7,1,136),(66,8,1,119),(66,9,1,102),
(66,5,3,96),(66,6,3,112),(66,7,3,125),

(67,5,4,135),(67,6,4,151),(67,7,4,164),(67,8,4,147),(67,9,4,130),
(67,5,1,124),(67,6,1,140),(67,7,1,153),

(68,4,2,166),(68,5,2,182),(68,6,2,195),(68,7,2,178),(68,8,2,161),
(68,4,1,155),(68,5,1,171),(68,6,1,184),

(69,5,1,116),(69,6,1,132),(69,7,1,145),(69,8,1,128),(69,9,1,111),
(69,5,2,105),(69,6,2,121),(69,7,2,134),

(70,5,2,149),(70,6,2,165),(70,7,2,178),(70,8,2,161),(70,9,2,144),
(70,5,1,138),(70,6,1,154),(70,7,1,167),

(71,4,1,153),(71,5,1,169),(71,6,1,182),(71,7,1,165),(71,8,1,148),
(71,4,2,142),(71,5,2,158),(71,6,2,171),

(72,5,3,129),(72,6,3,145),(72,7,3,158),(72,8,3,141),(72,9,3,124),
(72,5,1,118),(72,6,1,134),(72,7,1,147),

(73,5,2,137),(73,6,2,153),(73,7,2,166),(73,8,2,149),(73,9,2,132),
(73,5,1,126),(73,6,1,142),(73,7,1,155),

(74,4,1,160),(74,5,1,176),(74,6,1,189),(74,7,1,172),(74,8,1,155),
(74,4,2,149),(74,5,2,165),(74,6,2,178),

(75,5,4,124),(75,6,4,140),(75,7,4,153),(75,8,4,136),(75,9,4,119),
(75,5,1,113),(75,6,1,129),(75,7,1,142),

(76,5,1,148),(76,6,1,164),(76,7,1,177),(76,8,1,160),(76,9,1,143),
(76,5,2,137),(76,6,2,153),(76,7,2,166),

(77,4,5,131),(77,5,5,147),(77,6,5,160),(77,7,5,143),(77,8,5,126),
(77,4,1,120),(77,5,1,136),(77,6,1,149),

(78,5,6,117),(78,6,6,133),(78,7,6,146),(78,8,6,129),(78,9,6,112),
(78,5,2,106),(78,6,2,122),(78,7,2,135),

(79,5,2,155),(79,6,2,171),(79,7,2,184),(79,8,2,167),(79,9,2,150),
(79,5,1,144),(79,6,1,160),(79,7,1,173),

(80,4,1,162),(80,5,1,178),(80,6,1,191),(80,7,1,174),(80,8,1,157),
(80,4,2,151),(80,5,2,167),(80,6,2,180),(80,7,2,163),

(81,5,1,119),(81,6,1,135),(81,7,1,148),(81,8,1,131),(81,9,1,114),
(81,5,2,108),(81,6,2,124),(81,7,2,137),(81,8,2,120),
(81,6,3,97),(81,7,3,113),

(82,4,2,166),(82,5,2,182),(82,6,2,195),(82,7,2,178),(82,8,2,161),
(82,4,1,155),(82,5,1,171),(82,6,1,184),(82,7,1,167),

(83,5,2,133),(83,6,2,149),(83,7,2,162),(83,8,2,145),(83,9,2,128),
(83,5,1,122),(83,6,1,138),(83,7,1,151),

(84,4,3,140),(84,5,3,156),(84,6,3,169),(84,7,3,152),(84,8,3,135),
(84,4,1,129),(84,5,1,145),(84,6,1,158),

(85,5,1,127),(85,6,1,143),(85,7,1,156),(85,8,1,139),(85,9,1,122),
(85,5,2,116),(85,6,2,132),(85,7,2,145),

(86,4,2,173),(86,5,2,189),(86,6,2,202),(86,7,2,185),(86,8,2,168),
(86,4,1,162),(86,5,1,178),(86,6,1,191),

(87,5,1,136),(87,6,1,152),(87,7,1,165),(87,8,1,148),(87,9,1,131),
(87,5,2,125),(87,6,2,141),(87,7,2,154),

(88,4,2,159),(88,5,2,175),(88,6,2,188),(88,7,2,171),(88,8,2,154),
(88,4,1,148),(88,5,1,164),(88,6,1,177),

(89,5,1,144),(89,6,1,160),(89,7,1,173),(89,8,1,156),(89,9,1,139),
(89,5,3,133),(89,6,3,149),(89,7,3,162),

(90,4,3,151),(90,5,3,167),(90,6,3,180),(90,7,3,163),(90,8,3,146),
(90,4,1,140),(90,5,1,156),(90,6,1,169),

(91,5,2,138),(91,6,2,154),(91,7,2,167),(91,8,2,150),(91,9,2,133),
(91,5,1,127),(91,6,1,143),(91,7,1,156),

(92,4,1,170),(92,5,1,186),(92,6,1,199),(92,7,1,182),(92,8,1,165),
(92,4,2,159),(92,5,2,175),(92,6,2,188),

(93,5,1,132),(93,6,1,148),(93,7,1,161),(93,8,1,144),(93,9,1,127),
(93,5,3,121),(93,6,3,137),(93,7,3,150),

(94,4,3,157),(94,5,3,173),(94,6,3,186),(94,7,3,169),(94,8,3,152),
(94,4,1,146),(94,5,1,162),(94,6,1,175),

(95,5,1,149),(95,6,1,165),(95,7,1,178),(95,8,1,161),(95,9,1,144),
(95,5,2,138),(95,6,2,154),(95,7,2,167),

(96,4,2,176),(96,5,2,192),(96,6,2,205),(96,7,2,188),(96,8,2,171),
(96,4,1,165),(96,5,1,181),(96,6,1,194),

(97,5,1,141),(97,6,1,157),(97,7,1,170),(97,8,1,153),(97,9,1,136),
(97,5,2,130),(97,6,2,146),(97,7,2,159),

(98,4,2,163),(98,5,2,179),(98,6,2,192),(98,7,2,175),(98,8,2,158),
(98,4,1,152),(98,5,1,168),(98,6,1,181),(98,7,1,164),
(98,5,3,141),(98,6,3,157)
GO

-- 10. Bảng giỏ hàng
INSERT INTO GioHang (MaNguoiDung) VALUES
(3), 
(4)  
GO

-- 11. Bảng chi tiết giỏ hàng 
INSERT INTO ChiTietGioHang (MaGioHang, MaBienTheSP, SoLuong) VALUES
-- khachhang1 (MaGioHang = 1)
(1, 57, 1),  
(1, 31, 2),  
(1, 89, 1),   
-- khachhang2 (MaGioHang = 2)
(2, 12, 1),  
(2, 128, 2),  
(2, 15, 1)    
GO

-- 12. Bảng đơn hàng
INSERT INTO DonHang (MaNguoiDung, TenNguoiNhan, DienThoai, DiaChi, GhiChu, TongTien, TrangThai, NgayDatHang, NgayGiaoHang) VALUES
(3, N'Phạm Văn Mua',      '0912345678', N'12 Lê Lợi, Gò Vấp, TP.HCM',      N'Giao buổi tối', 10057000, N'Đã giao',    '2025-11-10 10:30:00', '2025-11-12 14:20:00'),
(3, N'Phạm Văn Mua',      '0912345678', N'12 Lê Lợi, Gò Vấp, TP.HCM',      NULL,             3698000,  N'Đã giao',    '2025-11-15 15:45:00', '2025-11-16 11:10:00'),
(4, N'Hoàng Thị Hậu',     '0987654321', N'34 Nguyễn Trãi, Q5, TP.HCM',     N'Giao nhanh',     7268000,  N'Đã giao',    '2025-11-18 19:20:00', '2025-11-20 09:30:00'),
(4, N'Hoàng Thị Hậu',     '0987654321', N'34 Nguyễn Trãi, Q5, TP.HCM',      NULL,             4359000,  N'Đang giao',   '2025-11-21 14:20:00', NULL)
GO

-- 13. Bảng chi tiết đơn hàng
INSERT INTO ChiTietDonHang (MaDonHang, MaBienTheSP, SoLuong, DonGia, ThanhTien) VALUES
-- Đơn 1 – khachhang1 
(1, 57, 1, 4359000, 4359000),
(1, 31, 2, 1849000, 3698000),

-- Đơn 2 – khachhang1 
(2, 89, 1, 1990000, 1990000),
(2, 31, 1, 1849000, 1849000),

-- Đơn 3 – khachhang2
(3, 12, 1, 1449000, 1449000),
(3, 128, 2, 2909500, 5819000),

-- Đơn 4 – khachhang2 
(4, 15, 1, 1369000, 1369000),
(4, 128, 1, 2990000, 2990000)
GO

-- 14. Bảng giảm giá
INSERT INTO GiamGia (MaSanPham, PhanTramGiam, NgayBatDau, NgayKetThuc, MoTa) VALUES
(1, 25.00, '2025-11-20', '2025-11-30', N'Black Friday – Nike Air Zoom-Type giảm 25%'),
(10, 20.00, '2025-11-15', '2025-12-15', N'Converse Chuck 70s giảm 20%'),
(25, 15.00, '2025-11-21', '2025-12-31', N'Vans Old Skool toàn màu giảm 15%')
GO

-- 15. Bảng đánh giá
INSERT INTO DanhGia (MaDonHang, MaBienTheSP, MaNguoiDung, DiemSo, NhanXet,NgayDanhGia) VALUES
(1, 57, 3, 5, N'Cực êm, đi thích mê luôn ạ!','2025-11-13 10:00:00'),
(1, 31, 3, 5, N'Chính hãng, form chuẩn đẹp, 10 điểm!', '2025-11-13 10:05:00'),
(2, 89, 3, 3, N'Đẹp nhưng size hơi rộng, hộp bị móp nhẹ', '2025-11-17 09:30:00'),
(3, 12, 4, 5, N'Màu đỏ quá so với hình, đi rất thoải mái', '2025-11-21 11:15:00')
GO

-- 16. Bảng khiếu nại
INSERT INTO KhieuNai (MaNguoiDung, MaDonHang, MaBienTheSP, TieuDe, NoiDung, TrangThai) VALUES
(3, 2, 89,  N'Vans size không chuẩn & hộp móp', N'Size 42 hơi rộng và hộp bị móp do vận chuyển, mong shop hỗ trợ', N'Đã xử lý'),
(3, 2, 31,  N'Converse màu hơi khác hình',     N'Màu thực tế đậm hơn hình một chút, không giống quảng cáo',        N'Chờ xử lý')
GO

-- 17. Bảng Phản hồi khiếu nại
INSERT INTO PhanHoiKhieuNai (MaKhieuNai, MaNguoiTraLoi, NoiDung) VALUES
(1, 2, N'Chào anh, shop xin lỗi vì size và hộp bị móp! Shop đổi mới size 41 và hộp mới miễn phí ngay hôm nay ạ!'),
(2, 2, N'Chào anh, màu có thể khác do ánh sáng chụp, shop hỗ trợ đổi màu khác hoặc hoàn tiền 100% nhé!')
GO

select * from ChiTietGioHang
select * from ChiTietDonHang
select * from KhieuNai
select * from PhanHoiKhieuNai
select * from GioHang
select * from NguoiDung
select * from DonHang

select * from GiamGia
select * from DanhGia