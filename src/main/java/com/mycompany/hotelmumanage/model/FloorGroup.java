package com.mycompany.hotelmumanage.model;

import java.util.ArrayList;
import java.util.List;

// Một nhóm trên sơ đồ: "Tầng 1", "Chưa gán tầng" hoặc "Phòng họp"
public class FloorGroup {
    private String ten;
    private final List<FloorRoom> dsPhong = new ArrayList<>();

    public FloorGroup(String ten) {
        this.ten = ten;
    }

    public String getTen() { return ten; }
    public List<FloorRoom> getDsPhong() { return dsPhong; }
    public int getSoPhong() { return dsPhong.size(); }
}
