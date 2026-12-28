package com.mycompany.hotelmumanage.model;

public class Compensation {
    private int id;
    private int datPhongId;
    private int phongId;
    private int thietBiId;
    private int soLuong;
    private long donGia;

    // Lấy qua JOIN để hiển thị
    private String tenThietBi;
    private String loaiThietBi;
    private String soPhong;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getDatPhongId() { return datPhongId; }
    public void setDatPhongId(int datPhongId) { this.datPhongId = datPhongId; }
    public int getPhongId() { return phongId; }
    public void setPhongId(int phongId) { this.phongId = phongId; }
    public int getThietBiId() { return thietBiId; }
    public void setThietBiId(int thietBiId) { this.thietBiId = thietBiId; }
    public int getSoLuong() { return soLuong; }
    public void setSoLuong(int soLuong) { this.soLuong = soLuong; }
    public long getDonGia() { return donGia; }
    public void setDonGia(long donGia) { this.donGia = donGia; }
    public String getTenThietBi() { return tenThietBi; }
    public void setTenThietBi(String tenThietBi) { this.tenThietBi = tenThietBi; }
    public String getLoaiThietBi() { return loaiThietBi; }
    public void setLoaiThietBi(String loaiThietBi) { this.loaiThietBi = loaiThietBi; }
    public String getSoPhong() { return soPhong; }
    public void setSoPhong(String soPhong) { this.soPhong = soPhong; }

    public long getThanhTien() {
        return (long) soLuong * donGia;
    }
}
