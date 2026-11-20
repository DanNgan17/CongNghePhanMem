# Nạp dữ liệu và chạy website bán giày

**Máy cần có:** .NET SDK 8 và SQL Server.

1. Tải và giải nén kho. Mở thư mục có `KhoiTao.ps1`, gõ `powershell` vào thanh địa chỉ rồi nhấn Enter.
2. Nạp dữ liệu mẫu bằng lệnh:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\KhoiTao.ps1 -SqlServer '.\SQLEXPRESS'
   ```

   Đổi `.\SQLEXPRESS` theo tên SQL Server của máy. Nếu đã có database của đúng bản website này, thêm `-SuDungDuLieuHienCo`. Database cũ không tương thích được giữ nguyên; có thể dùng `-Database QLBanGiay_Moi` để tạo bộ mẫu riêng.
3. Chạy website:

   ```powershell
   dotnet run --project .\WebsiteGiay\WebsiteGiay --launch-profile http
   ```

4. Mở **http://localhost:5072**, chọn **Đăng nhập**. Tài khoản mẫu: **`khachhang1` / `123456`**.

**Lần sau:** chỉ chạy lệnh ở bước 3. Giữ tệp `appsettings.Local.json` đã tạo trên máy, ngoài GitHub.

Đây là dữ liệu mẫu. Ảnh không có trong source sẽ hiện ảnh thay thế. Quy tắc SQL gốc trừ kho khi đơn chuyển sang **Đang giao**.

Source `WebsiteGiay` được khôi phục từ đúng commit [`dcd49b9` của pchnqoc/ShoeStore](https://github.com/pchnqoc/ShoeStore/commit/dcd49b97be5d1e0a4c22d99ea705a59c3f39b6a9) mà kho gốc đã trỏ tới; hiện đã có trực tiếp trong thư mục, không cần tải submodule riêng.
