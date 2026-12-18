package com.mycompany.hotelmumanage.model;

// Lượng khách trong một khoảng ngày
public class GuestStats {
    private int soDon;     // số đơn đã nhận phòng
    private int soKhach;   // số khách khác nhau

    public int getSoDon() { return soDon; }
    public void setSoDon(int soDon) { this.soDon = soDon; }
    public int getSoKhach() { return soKhach; }
    public void setSoKhach(int soKhach) { this.soKhach = soKhach; }
}
