package com.mycompany.hotelmumanage.model;

// Hồ sơ cá nhân của người đang đăng nhập.
// Nhân viên (QUAN_LY, LE_TAN) chỉ dùng hoTen và sdt; khách dùng thêm email và diaChi.
public class Profile {
    private String hoTen;
    private String sdt;      // có thể null
    private String email;    // chỉ khách, có thể null
    private String diaChi;   // chỉ khách, có thể null

    public String getHoTen() { return hoTen; }
    public void setHoTen(String hoTen) { this.hoTen = hoTen; }
    public String getSdt() { return sdt; }
    public void setSdt(String sdt) { this.sdt = sdt; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getDiaChi() { return diaChi; }
    public void setDiaChi(String diaChi) { this.diaChi = diaChi; }
}