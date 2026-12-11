package com.mycompany.hotelmumanage.model;

public class Equipment {
    private int id;
    private String tenThietBi;  // bắt buộc, ví dụ "Tivi Samsung 43 inch"
    private String loai;        // có thể null, ví dụ "Điện tử"
    private String moTa;        // có thể null

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTenThietBi() { return tenThietBi; }
    public void setTenThietBi(String tenThietBi) { this.tenThietBi = tenThietBi; }
    public String getLoai() { return loai; }
    public void setLoai(String loai) { this.loai = loai; }
    public String getMoTa() { return moTa; }
    public void setMoTa(String moTa) { this.moTa = moTa; }
}