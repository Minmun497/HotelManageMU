package com.mycompany.hotelmumanage.model;

import java.time.LocalDate;

/**
 * Thiết bị trong khách sạn. Khớp bảng thiet_bi.
 */
public class Equipment {

    private int id;
    private String ten;          // "Tivi Samsung 43 inch"
    private String loai;         // TIVI / MAY_LANH / TU_LANH ...
    private Integer phongId;     // null = đang ở kho
    private String soPhong;      // lấy thêm từ JOIN với bảng phong (chỉ để hiển thị)
    private String trangThai;    // TOT / HONG / DANG_SUA / THANH_LY
    private LocalDate ngayMua;   // có thể null
    private String ghiChu;

    public Equipment() {
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTen() { return ten; }
    public void setTen(String ten) { this.ten = ten; }

    public String getLoai() { return loai; }
    public void setLoai(String loai) { this.loai = loai; }

    public Integer getPhongId() { return phongId; }
    public void setPhongId(Integer phongId) { this.phongId = phongId; }

    public String getSoPhong() { return soPhong; }
    public void setSoPhong(String soPhong) { this.soPhong = soPhong; }

    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }

    public LocalDate getNgayMua() { return ngayMua; }
    public void setNgayMua(LocalDate ngayMua) { this.ngayMua = ngayMua; }

    public String getGhiChu() { return ghiChu; }
    public void setGhiChu(String ghiChu) { this.ghiChu = ghiChu; }

    @Override
    public String toString() {
        return "Device{id=" + id + ", ten=" + ten + ", loai=" + loai
                + ", phongId=" + phongId + ", trangThai=" + trangThai + "}";
    }
}