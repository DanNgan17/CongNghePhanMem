using Microsoft.EntityFrameworkCore;

namespace WebsiteGiay.Models;

public partial class AppDbContext
{
    partial void OnModelCreatingPartial(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<DanhMucGiay>().ToTable("DanhMuc");
        modelBuilder.Entity<GioHangItem>().ToTable("ChiTietGioHang");
        modelBuilder.Entity<SanPham>().Property(x => x.Gia).HasColumnName("DonGia");
        modelBuilder.Entity<DonHang>().Property(x => x.DiaChiGiaoHang).HasColumnName("DiaChi");
        modelBuilder.Entity<DanhGia>().Property(x => x.IdDanhGia).HasColumnName("MaDanhGia");
        modelBuilder.Entity<GiamGia>().Property(x => x.IdGiamGia).HasColumnName("MaGiamGia");
        modelBuilder.Entity<PhanHoiKhieuNai>().Property(x => x.IdPhanHoi).HasColumnName("MaPhanHoi");
        modelBuilder.Entity<NguoiDung>().Property(x => x.SoLanMua).HasDefaultValue(0);
    }
}
