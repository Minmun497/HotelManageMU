package com.mycompany.hotelmumanage.model;

// Hiệu suất phòng = số đêm có khách / (số phòng qua đêm x số ngày)
public class Occupancy {
    private long soDemCoKhach;
    private int soPhong;     // số phòng QUA_DEM
    private long soNgay;     // số ngày trong khoảng lọc (tính cả hai đầu)

    public long getSoDemCoKhach() { return soDemCoKhach; }
    public void setSoDemCoKhach(long soDemCoKhach) { this.soDemCoKhach = soDemCoKhach; }
    public int getSoPhong() { return soPhong; }
    public void setSoPhong(int soPhong) { this.soPhong = soPhong; }
    public long getSoNgay() { return soNgay; }
    public void setSoNgay(long soNgay) { this.soNgay = soNgay; }

    // Tổng số đêm-phòng có thể bán trong khoảng (mẫu số)
    public long getTongDemCoThe() {
        return soPhong * soNgay;
    }

    // Tỉ lệ phần trăm; mẫu số bằng 0 thì trả về 0 (tránh chia cho 0)
    public double getTyLe() {
        long mau = getTongDemCoThe();
        return (mau == 0) ? 0 : soDemCoKhach * 100.0 / mau;
    }
}
