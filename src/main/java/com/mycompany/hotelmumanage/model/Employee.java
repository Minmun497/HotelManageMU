package com.mycompany.hotelmumanage.model;

public class Employee {
    private int id;
    private String hoTen;
    private String chucVu;
    private Integer taiKhoanId;
    private String tenDangNhap; // lấy từ bảng tai_khoan qua JOIN
    private String vaiTro;      // QUAN_LY / LE_TAN
    private String trangThai;   // HOAT_DONG / KHOA

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getHoTen() { return hoTen; }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }
    public String getChucVu() { return chucVu; }
    public void setChucVu(String chucVu) { this.chucVu = chucVu; }
    public Integer getTaiKhoanId() { return taiKhoanId; }
    public void setTaiKhoanId(Integer taiKhoanId) { this.taiKhoanId = taiKhoanId; }
    public String getTenDangNhap() { return tenDangNhap; }
    public void setTenDangNhap(String tenDangNhap) { this.tenDangNhap = tenDangNhap; }
    public String getVaiTro() { return vaiTro; }
    public void setVaiTro(String vaiTro) { this.vaiTro = vaiTro; }
    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
}