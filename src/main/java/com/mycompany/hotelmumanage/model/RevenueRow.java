package com.mycompany.hotelmumanage.model;

import java.time.LocalDate;

// Một dòng doanh thu: có thể là MỘT hóa đơn, hoặc một NGÀY / THÁNG đã cộng gộp nhiều hóa đơn.
public class RevenueRow {
    private LocalDate ngay;       // ngày tạo hóa đơn (hoa_don.ngay_tao)
    private String nhan;          // chữ hiển thị: "17/11/2026" hoặc "11/2026"
    private int soHoaDon;         // số hóa đơn đã cộng vào dòng này
    private long tienPhong;
    private long tienDichVu;
    private long giamGia;

    public LocalDate getNgay() { return ngay; }
    public void setNgay(LocalDate ngay) { this.ngay = ngay; }
    public String getNhan() { return nhan; }
    public void setNhan(String nhan) { this.nhan = nhan; }
    public int getSoHoaDon() { return soHoaDon; }
    public void setSoHoaDon(int soHoaDon) { this.soHoaDon = soHoaDon; }
    public long getTienPhong() { return tienPhong; }
    public void setTienPhong(long tienPhong) { this.tienPhong = tienPhong; }
    public long getTienDichVu() { return tienDichVu; }
    public void setTienDichVu(long tienDichVu) { this.tienDichVu = tienDichVu; }
    public long getGiamGia() { return giamGia; }
    public void setGiamGia(long giamGia) { this.giamGia = giamGia; }

    // Doanh thu = tiền phòng + tiền dịch vụ - giảm giá. KHÔNG trừ tiền cọc.
    public long getDoanhThu() {
        return tienPhong + tienDichVu - giamGia;
    }

    // Cộng một dòng khác vào dòng này (dùng khi gộp theo ngày / tháng)
    public void cong(RevenueRow khac) {
        soHoaDon += khac.soHoaDon;
        tienPhong += khac.tienPhong;
        tienDichVu += khac.tienDichVu;
        giamGia += khac.giamGia;
    }
}
