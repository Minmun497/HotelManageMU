package com.mycompany.hotelmumanage.model;

import java.time.LocalDate;

public class ServiceUsage {
    private int id;
    private int datPhongId;
    private int dichVuId;
    private int soLuong;
    private LocalDate ngaySuDung;
    private String ghiChu;
    private String trangThai;
    // lấy qua JOIN từ bảng dich_vu
    private String tenDichVu;
    private long donGia;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getDatPhongId() { return datPhongId; }
    public void setDatPhongId(int datPhongId) { this.datPhongId = datPhongId; }
    public int getDichVuId() { return dichVuId; }
    public void setDichVuId(int dichVuId) { this.dichVuId = dichVuId; }
    public int getSoLuong() { return soLuong; }
    public void setSoLuong(int soLuong) { this.soLuong = soLuong; }
    public LocalDate getNgaySuDung() { return ngaySuDung; }
    public void setNgaySuDung(LocalDate ngaySuDung) { this.ngaySuDung = ngaySuDung; }
    public String getGhiChu() { return ghiChu; }
    public void setGhiChu(String ghiChu) { this.ghiChu = ghiChu; }
    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
    public String getTenDichVu() { return tenDichVu; }
    public void setTenDichVu(String tenDichVu) { this.tenDichVu = tenDichVu; }
    public long getDonGia() { return donGia; }
    public void setDonGia(long donGia) { this.donGia = donGia; }

    public long getThanhTien() { return soLuong * donGia; }   // số lượng × đơn giá
}