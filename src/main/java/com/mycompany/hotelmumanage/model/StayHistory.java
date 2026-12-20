package com.mycompany.hotelmumanage.model;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

// Một dòng lịch sử lưu trú = một đơn đặt phòng (dat_phong) của khách, kèm tình trạng hóa đơn nếu có
public class StayHistory {
    private static final DateTimeFormatter DANG_HIEN_THI = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private int datPhongId;
    private String soPhong;
    private LocalDateTime ngayDen;
    private LocalDateTime ngayDi;
    private String trangThai;           // CHO_XAC_NHAN / DA_XAC_NHAN / DA_NHAN_PHONG / DA_TRA_PHONG / HUY
    private Integer hoaDonId;           // null = chưa có hóa đơn
    private String trangThaiHoaDon;     // CHUA_THANH_TOAN / DA_THANH_TOAN, null nếu chưa có hóa đơn

    public int getDatPhongId() { return datPhongId; }
    public void setDatPhongId(int datPhongId) { this.datPhongId = datPhongId; }
    public String getSoPhong() { return soPhong; }
    public void setSoPhong(String soPhong) { this.soPhong = soPhong; }
    public LocalDateTime getNgayDen() { return ngayDen; }
    public void setNgayDen(LocalDateTime ngayDen) { this.ngayDen = ngayDen; }
    public LocalDateTime getNgayDi() { return ngayDi; }
    public void setNgayDi(LocalDateTime ngayDi) { this.ngayDi = ngayDi; }
    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
    public Integer getHoaDonId() { return hoaDonId; }
    public void setHoaDonId(Integer hoaDonId) { this.hoaDonId = hoaDonId; }
    public String getTrangThaiHoaDon() { return trangThaiHoaDon; }
    public void setTrangThaiHoaDon(String trangThaiHoaDon) { this.trangThaiHoaDon = trangThaiHoaDon; }

    public String getNgayDenHienThi() { return ngayDen == null ? "" : ngayDen.format(DANG_HIEN_THI); }
    public String getNgayDiHienThi() { return ngayDi == null ? "" : ngayDi.format(DANG_HIEN_THI); }

    // Chữ tiếng Việt cho trạng thái đơn
    public String getTrangThaiHienThi() {
        if ("CHO_XAC_NHAN".equals(trangThai)) return "Chờ xác nhận";
        if ("DA_XAC_NHAN".equals(trangThai)) return "Đã xác nhận";
        if ("DA_NHAN_PHONG".equals(trangThai)) return "Đã nhận phòng";
        if ("DA_TRA_PHONG".equals(trangThai)) return "Đã trả phòng";
        if ("HUY".equals(trangThai)) return "Đã hủy";
        return trangThai;
    }

    // Chữ tiếng Việt cho tình trạng hóa đơn
    public String getHoaDonHienThi() {
        if (hoaDonId == null) return "Chưa có hóa đơn";
        if ("DA_THANH_TOAN".equals(trangThaiHoaDon)) return "Đã thanh toán";
        return "Chưa thanh toán";
    }

    // Chỉ đơn đã trả phòng mới xem được hóa đơn (InvoiceServlet chỉ nhận đơn DA_TRA_PHONG)
    public boolean isCoTheXemHoaDon() {
        return "DA_TRA_PHONG".equals(trangThai);
    }
}
