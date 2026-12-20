package com.mycompany.hotelmumanage.util;

import com.mycompany.hotelmumanage.model.FloorGroup;
import com.mycompany.hotelmumanage.model.FloorRoom;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

// Gom danh sách phòng thành các nhóm cho sơ đồ. Không đụng tới database.
public final class FloorPlanUtil {

    public static final String NHOM_CHUA_GAN_TANG = "Chưa gán tầng";
    public static final String NHOM_PHONG_HOP = "Phòng họp";

    private FloorPlanUtil() {
    }

    // Thứ tự nhóm: Tầng nhỏ đến lớn, rồi "Chưa gán tầng", cuối cùng "Phòng họp"
    public static List<FloorGroup> nhomTheoTang(List<FloorRoom> dsPhong) {
        Map<Integer, FloorGroup> theoTang = new TreeMap<>();   // TreeMap: tự sắp xếp tầng theo SỐ
        FloorGroup chuaGan = new FloorGroup(NHOM_CHUA_GAN_TANG);
        FloorGroup phongHop = new FloorGroup(NHOM_PHONG_HOP);

        for (FloorRoom p : dsPhong) {
            if (p.isPhongHop()) {
                phongHop.getDsPhong().add(p);        // phòng họp luôn vào nhóm riêng, bất kể tầng
            } else if (p.getTang() == null) {
                chuaGan.getDsPhong().add(p);
            } else {
                FloorGroup g = theoTang.get(p.getTang());
                if (g == null) {
                    g = new FloorGroup("Tầng " + p.getTang());
                    theoTang.put(p.getTang(), g);
                }
                g.getDsPhong().add(p);
            }
        }

        List<FloorGroup> ketQua = new ArrayList<>(theoTang.values());
        if (!chuaGan.getDsPhong().isEmpty()) ketQua.add(chuaGan);
        if (!phongHop.getDsPhong().isEmpty()) ketQua.add(phongHop);
        for (FloorGroup g : ketQua) {
            g.getDsPhong().sort(Comparator.comparing(FloorRoom::getSoPhong, FloorPlanUtil::soSanhSoPhong));
        }
        return ketQua;
    }

    // Hai số phòng đều là số thì so theo GIÁ TRỊ (9 trước 10); còn lại so theo chữ
    static int soSanhSoPhong(String a, String b) {
        boolean aSo = a != null && a.matches("[0-9]{1,18}");
        boolean bSo = b != null && b.matches("[0-9]{1,18}");
        if (aSo && bSo) {
            int kq = Long.compare(Long.parseLong(a), Long.parseLong(b));
            if (kq != 0) return kq;
        }
        String x = (a == null) ? "" : a;
        String y = (b == null) ? "" : b;
        return x.compareToIgnoreCase(y);
    }
}
