package com.mycompany.hotelmumanage.model;

// Một dòng của bảng phong_thiet_bi: "phòng X có N cái thiết bị Y, tình trạng Z"
public class RoomEquipment {
    private int id;
    private int phongId;
    private int thietBiId;
    private int soLuong;        // >= 1
    private String tinhTrang;   // TOT / HONG / DANG_SUA
    private String ghiChu;      // có thể null

    // Lấy thêm từ bảng thiet_bi và phong (JOIN) để hiển thị, không lưu vào phong_thiet_bi
    private String tenThietBi;
    private String loai;
    private long giaDenBu; // lấy từ thiet_bi.don_gia
    private String soPhong;


    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getPhongId() { return phongId; }
    public void setPhongId(int phongId) { this.phongId = phongId; }
    public int getThietBiId() { return thietBiId; }
    public void setThietBiId(int thietBiId) { this.thietBiId = thietBiId; }
    public int getSoLuong() { return soLuong; }
    public void setSoLuong(int soLuong) { this.soLuong = soLuong; }
    public String getTinhTrang() { return tinhTrang; }
    public void setTinhTrang(String tinhTrang) { this.tinhTrang = tinhTrang; }
    public String getGhiChu() { return ghiChu; }
    public void setGhiChu(String ghiChu) { this.ghiChu = ghiChu; }
    public String getTenThietBi() { return tenThietBi; }
    public void setTenThietBi(String tenThietBi) { this.tenThietBi = tenThietBi; }
    public String getLoai() { return loai; }
    public void setLoai(String loai) { this.loai = loai; }
    public long getGiaDenBu() { return giaDenBu; }
    public void setGiaDenBu(long giaDenBu) { this.giaDenBu = giaDenBu; }
    public String getSoPhong() { return soPhong; }
    public void setSoPhong(String soPhong) { this.soPhong = soPhong; }

}