package com.mycompany.hotelmumanage.model;

import java.time.LocalDateTime;

public class Booking {
    private int id;
    private int khachHangId;
    private int phongId;
    private Integer nhanVienId;
    private LocalDateTime ngayDen;
    private LocalDateTime ngayDi;
    private long tienCoc;
    private String trangThai;   // CHO_XAC_NHAN / DA_XAC_NHAN / DA_NHAN_PHONG / DA_TRA_PHONG / HUY
    private String nguon;       // KHACH / LE_TAN
    // 2 trường dưới chỉ để hiển thị danh sách ở STT 22 (lấy qua JOIN)
    private String tenKhach;
    private String soPhong;
    private boolean quaNgayDen;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getKhachHangId() { return khachHangId; }
    public void setKhachHangId(int khachHangId) { this.khachHangId = khachHangId; }
    public int getPhongId() { return phongId; }
    public void setPhongId(int phongId) { this.phongId = phongId; }
    public Integer getNhanVienId() { return nhanVienId; }
    public void setNhanVienId(Integer nhanVienId) { this.nhanVienId = nhanVienId; }
    public LocalDateTime getNgayDen() { return ngayDen; }
    public void setNgayDen(LocalDateTime ngayDen) { this.ngayDen = ngayDen; }
    public LocalDateTime getNgayDi() { return ngayDi; }
    public void setNgayDi(LocalDateTime ngayDi) { this.ngayDi = ngayDi; }
    public long getTienCoc() { return tienCoc; }
    public void setTienCoc(long tienCoc) { this.tienCoc = tienCoc; }
    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
    public String getNguon() { return nguon; }
    public void setNguon(String nguon) { this.nguon = nguon; }
    public String getTenKhach() { return tenKhach; }
    public void setTenKhach(String tenKhach) { this.tenKhach = tenKhach; }
    public String getSoPhong() { return soPhong; }
    public void setSoPhong(String soPhong) { this.soPhong = soPhong; }
    public boolean isQuaNgayDen() { return quaNgayDen; }
    public void setQuaNgayDen(boolean quaNgayDen) { this.quaNgayDen = quaNgayDen; }
    
    private static final java.time.format.DateTimeFormatter DANG_HIEN_THI =
        java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    public String getNgayDenHienThi() { return ngayDen == null ? "" : ngayDen.format(DANG_HIEN_THI); }
    public String getNgayDiHienThi() { return ngayDi == null ? "" : ngayDi.format(DANG_HIEN_THI); }

    public String getTrangThaiHienThi() {
    if (trangThai == null) return "";
    return switch (trangThai) {
        case "CHO_XAC_NHAN" -> "Chờ xác nhận";
        case "DA_XAC_NHAN" -> "Đã xác nhận";
        case "DA_NHAN_PHONG" -> "Đã nhận phòng";
        case "DA_TRA_PHONG" -> "Đã trả phòng";
        case "HUY" -> "Đã hủy";
        default -> trangThai;
    };
    }
    
        // true nếu hôm nay được phép nhận phòng.
    // Phòng qua đêm: hôm nay nằm trong [ngày đến, ngày đi).
    // Phòng họp (ngày đến = ngày đi): đúng ngày họp.
    public boolean isDenNgayNhan() {
        if (ngayDen == null || ngayDi == null) return false;
        java.time.LocalDate homNay = java.time.LocalDate.now();
        java.time.LocalDate ngayDenD = ngayDen.toLocalDate();
        java.time.LocalDate ngayDiD = ngayDi.toLocalDate();
        if (homNay.isBefore(ngayDenD)) return false;
        if (ngayDenD.equals(ngayDiD)) return homNay.equals(ngayDenD);
        return homNay.isBefore(ngayDiD);
    }
}