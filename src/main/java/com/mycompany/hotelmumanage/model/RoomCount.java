package com.mycompany.hotelmumanage.model;

// Số phòng theo từng trạng thái (cho một nhóm: phòng ở hoặc phòng họp)
public class RoomCount {
    private int trong;
    private int dangO;
    private int dangDonDep;
    private int baoTri;

    public int getTrong() { return trong; }
    public void setTrong(int trong) { this.trong = trong; }
    public int getDangO() { return dangO; }
    public void setDangO(int dangO) { this.dangO = dangO; }
    public int getDangDonDep() { return dangDonDep; }
    public void setDangDonDep(int dangDonDep) { this.dangDonDep = dangDonDep; }
    public int getBaoTri() { return baoTri; }
    public void setBaoTri(int baoTri) { this.baoTri = baoTri; }

    public int getTong() {
        return trong + dangO + dangDonDep + baoTri;
    }
}
