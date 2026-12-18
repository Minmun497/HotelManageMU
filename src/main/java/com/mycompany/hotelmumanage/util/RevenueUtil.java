package com.mycompany.hotelmumanage.util;

import com.mycompany.hotelmumanage.model.RevenueRow;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

// Các hàm gộp doanh thu, không đụng tới database.
public final class RevenueUtil {

    private static final DateTimeFormatter DANG_NGAY = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    private static final DateTimeFormatter DANG_THANG = DateTimeFormatter.ofPattern("MM/yyyy");

    private RevenueUtil() {
    }

    // Gộp danh sách từng hóa đơn thành từng NGÀY (giữ thứ tự thời gian của danh sách vào)
    public static List<RevenueRow> gomTheoNgay(List<RevenueRow> dsHoaDon) {
        Map<LocalDate, RevenueRow> nhom = new LinkedHashMap<>();
        for (RevenueRow h : dsHoaDon) {
            RevenueRow dong = nhom.get(h.getNgay());
            if (dong == null) {
                dong = new RevenueRow();
                dong.setNgay(h.getNgay());
                dong.setNhan(h.getNgay().format(DANG_NGAY));
                nhom.put(h.getNgay(), dong);
            }
            dong.cong(h);
        }
        return new ArrayList<>(nhom.values());
    }

    // Gộp danh sách từng hóa đơn thành từng THÁNG
    public static List<RevenueRow> gomTheoThang(List<RevenueRow> dsHoaDon) {
        Map<YearMonth, RevenueRow> nhom = new LinkedHashMap<>();
        for (RevenueRow h : dsHoaDon) {
            YearMonth thang = YearMonth.from(h.getNgay());
            RevenueRow dong = nhom.get(thang);
            if (dong == null) {
                dong = new RevenueRow();
                dong.setNgay(thang.atDay(1));
                dong.setNhan(thang.format(DANG_THANG));
                nhom.put(thang, dong);
            }
            dong.cong(h);
        }
        return new ArrayList<>(nhom.values());
    }

    // Một dòng tổng cộng tất cả
    public static RevenueRow tong(List<RevenueRow> ds) {
        RevenueRow t = new RevenueRow();
        t.setNhan("Tổng");
        for (RevenueRow r : ds) {
            t.cong(r);
        }
        return t;
    }
}
