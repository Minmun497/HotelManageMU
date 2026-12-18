package com.mycompany.hotelmumanage.model;

// Một nhân viên = một dòng nhan_vien + tài khoản đăng nhập của họ (JOIN tai_khoan)
public class Staff {
    private int id;
    private String hoTen;
    private String sdt;           // có thể null
    private String chucVu;        // có thể null
    private int taiKhoanId;
    private String tenDangNhap;   // lấy từ tai_khoan
    private String vaiTro;        // QUAN_LY / LE_TAN
    private String trangThai;     // HOAT_DONG / KHOA (trạng thái tài khoản)

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getHoTen() { return hoTen; }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }
    public String getSdt() { return sdt; }
    public void setSdt(String sdt) { this.sdt = sdt; }
    public String getChucVu() { return chucVu; }
    public void setChucVu(String chucVu) { this.chucVu = chucVu; }
    public int getTaiKhoanId() { return taiKhoanId; }
    public void setTaiKhoanId(int taiKhoanId) { this.taiKhoanId = taiKhoanId; }
    public String getTenDangNhap() { return tenDangNhap; }
    public void setTenDangNhap(String tenDangNhap) { this.tenDangNhap = tenDangNhap; }
    public String getVaiTro() { return vaiTro; }
    public void setVaiTro(String vaiTro) { this.vaiTro = vaiTro; }
    public String getTrangThai() { return trangThai; }
    public void setTrangThai(String trangThai) { this.trangThai = trangThai; }
}