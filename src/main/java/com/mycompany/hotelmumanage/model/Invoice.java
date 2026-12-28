package com.mycompany.hotelmumanage.model;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class Invoice {
    private int id;
    private int datPhongId;
    private long giamGia;
    private String phuongThuc;   // TIEN_MAT / CHUYEN_KHOAN / null
    private String trangThai;    // CHUA_THANH_TOAN / DA_THANH_TOAN
    private Long tongTien;
    private LocalDateTime ngayTao;

    // Các trường lấy qua JOIN để hiển thị trên danh sách hóa đơn
    private String tenKhach;
    private String sdtKhach;
    private String soPhong;
    private long tienCoc;
    private long tamTinh;
    private long tienDenBu;

    public long getTienDenBu() { return tienDenBu; }
    public void setTienDenBu(long tienDenBu) { this.tienDenBu = tienDenBu; }
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getDatPhongId() { return datPhongId; }
    public void setDatPhongId(int datPhongId) { this.datPhongId = datPhongId; }
    public long getGiamGia() { return giamGia; }
    public void setGiamGia(long giamGia) { this.giamGia = giamGia; }
    public String getPhuongThuc() { return phuongThuc; }
    public void setPhuongThuc(String phuongThuc) { this.phuongThuc = phuongThuc; }
    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
    public Long getTongTien() { return tongTien; }
    public void setTongTien(Long tongTien) { this.tongTien = tongTien; }
    public LocalDateTime getNgayTao() { return ngayTao; }
    public void setNgayTao(LocalDateTime ngayTao) { this.ngayTao = ngayTao; }

    public String getTenKhach() { return tenKhach; }
    public void setTenKhach(String tenKhach) { this.tenKhach = tenKhach; }
    public String getSdtKhach() { return sdtKhach; }
    public void setSdtKhach(String sdtKhach) { this.sdtKhach = sdtKhach; }
    public String getSoPhong() { return soPhong; }
    public void setSoPhong(String soPhong) { this.soPhong = soPhong; }
    public long getTienCoc() { return tienCoc; }
    public void setTienCoc(long tienCoc) { this.tienCoc = tienCoc; }
    public long getTamTinh() { return tamTinh; }
    public void setTamTinh(long tamTinh) { this.tamTinh = tamTinh; }

    // ---- chỉ để hiển thị ----
    public boolean isDaThanhToan() { return "DA_THANH_TOAN".equals(trangThai); }

    public long getTongHienThi() {
        return (isDaThanhToan() && tongTien != null) ? tongTien : tamTinh;
    }

    public long getKhachCanTra() {
        return getTongHienThi() - giamGia - tienCoc;
    }

    public String getNgayTaoHienThi() {
        return ngayTao == null ? "" : ngayTao.format(DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm"));
    }

    public String getPhuongThucHienThi() {
        if (phuongThuc == null) return "";
        return switch (phuongThuc) {
            case "TIEN_MAT" -> "Tiền mặt";
            case "CHUYEN_KHOAN" -> "Chuyển khoản";
            default -> phuongThuc;
        };
    }
}