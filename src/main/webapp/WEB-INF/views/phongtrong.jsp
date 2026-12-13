<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String vaiTro = (currentUser != null && currentUser.getVaiTro() != null) ? currentUser.getVaiTro() : "";
    boolean quanLy = "QUAN_LY".equals(vaiTro);
    boolean khachHang = "KHACH_HANG".equals(vaiTro);
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : (khachHang ? "/khach" : "/letan"));
    String home = prefix + "/home";

    String[][] menu = {
        {"tongquan", quanLy ? "Dashboard" : "Trang chủ"},
        {"phong", "Phòng"},
        {"datphong", "Đặt phòng"},
        {"checkin", "Check-in / Check-out"},
        {"khachhang", "Khách hàng"},
        {"dichvu", "Dịch vụ"},
        {"hoadon", "Hoá đơn"},
        {"nhanvien", "Nhân viên"}
    };
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Tìm phòng trống - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .search-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(155px, 1fr));
            gap: 12px; align-items: end;
        }
        .form-field { display: flex; flex-direction: column; gap: 6px; font-size: 13px; font-weight: 600; color: #4a3525; }
        .form-field input, .form-field select {
            padding: 8px 10px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
        }
        .btn-outline {
            padding: 7px 12px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 13px; background: #faf7f2;
            display: inline-block; cursor: pointer;
        }
        .btn-outline:hover { background: #efe8de; }
        .preset-bar { display: flex; gap: 8px; flex-wrap: wrap; margin-bottom: 14px; }
        .alert-loi { color: #b91c1c; background: #fdf2f2; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #f5c2c2; }
        .num-col { text-align: right; font-variant-numeric: tabular-nums; }
    </style>
</head>
<body>
<div class="app">

    <aside class="sidebar">
        <div class="brand">
            <h1>YOU'LL NEVER WALK ALONE </h1>
            <span>HOTEL</span>
        </div>
        <% if (khachHang) { %>
            <a href="<%= ctx %>/khach/home">Trang chủ</a>
            <a href="<%= ctx %>/khach/phongtrong" class="active">Đặt phòng</a>
            <a href="<%= ctx %>/khach/donkhach">Đơn của tôi</a>
            <a href="<%= ctx %>/khach/hoadon">Hoá đơn</a>
        <% } else { %>
            <% for (String[] m : menu) {
                if ("nhanvien".equals(m[0]) && !quanLy) continue;
                String linkMenu = home + "?trang=" + m[0];
                if ("phong".equals(m[0])) linkMenu = prefix + "/phong";
                if ("datphong".equals(m[0])) linkMenu = prefix + "/datphong";
                if ("checkin".equals(m[0])) linkMenu = prefix + "/checkin";
                if ("khachhang".equals(m[0])) linkMenu = prefix + "/khachhang";
                if ("dichvu".equals(m[0])) linkMenu = prefix + "/dichvu";
                if ("hoadon".equals(m[0])) linkMenu = prefix + "/hoadon";
                if ("nhanvien".equals(m[0])) linkMenu = prefix + "/nhanvien";
            %>
                <a href="<%= linkMenu %>" class="<%= "datphong".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
            <% } %>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Tìm phòng trống</h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : (khachHang ? "Khách hàng" : "Lễ tân") %>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>

            <div class="panel">
                <div class="toolbar">
                    <h3 style="margin:0;">Chọn thời gian nhận &amp; trả phòng</h3>
                    <% if (!khachHang) { %>
                        <a href="<%= prefix %>/datphong" class="btn-outline">&laquo; Về danh sách đặt phòng</a>
                    <% } %>
                </div>

                <div class="preset-bar">
                    <button type="button" class="btn-outline" onclick="chonTrongNgay()">Trong ngày</button>
                    <button type="button" class="btn-outline" onclick="chonQuaDem()">Qua đêm</button>
                </div>

                <form method="get" action="${base}" class="search-grid">
                    <div class="form-field">
                        <label>Ngày đến *</label>
                        <input type="date" id="ngayDen" name="ngayDen" value="${ngayDen}" required>
                    </div>
                    <div class="form-field">
                        <label>Giờ đến *</label>
                        <input type="time" id="gioDen" name="gioDen" value="${gioDen}" required>
                    </div>
                    <div class="form-field">
                        <label>Ngày đi *</label>
                        <input type="date" id="ngayDi" name="ngayDi" value="${ngayDi}" required>
                    </div>
                    <div class="form-field">
                        <label>Giờ đi *</label>
                        <input type="time" id="gioDi" name="gioDi" value="${gioDi}" required>
                    </div>
                    <div class="form-field">
                        <label>Loại phòng</label>
                        <select name="loaiPhongId">
                            <option value="0">-- Tất cả loại phòng --</option>
                            <c:forEach var="lp" items="${dsLoaiPhong}">
                                <option value="${lp.id}" ${lp.id == loaiPhongId ? 'selected' : ''}>
                                    <c:out value="${lp.tenLoai}"/> (<fmt:formatNumber value="${lp.donGia}" pattern="#,##0"/> ${lp.hinhThuc == 'THEO_GIO' ? 'đ/giờ' : 'đ/đêm'})
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-field">
                        <button type="submit" class="btn-sm" style="cursor: pointer; height: 38px;">Tìm phòng trống</button>
                    </div>
                </form>
            </div>

            <c:if test="${dsPhongTrong != null}">
                <div class="panel">
                    <h3>
                        Phòng trống từ ${ngayDen} ${gioDen} đến ${ngayDi} ${gioDi}
                        (${trongNgay ? soGio : soDem} ${trongNgay ? 'giờ' : 'đêm'})
                        &mdash; Tìm thấy ${dsPhongTrong.size()} phòng
                    </h3>
                    <table>
                        <tr>
                            <th>Số phòng</th>
                            <th>Tầng</th>
                            <th>Loại phòng</th>
                            <th class="num-col">Đơn giá</th>
                            <th class="num-col">Tạm tính</th>
                            <th>Thao tác</th>
                        </tr>
                        <c:choose>
                            <c:when test="${empty dsPhongTrong}">
                                <tr><td colspan="6" class="empty">Không còn phòng trống phù hợp trong khoảng thời gian này.</td></tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="p" items="${dsPhongTrong}">
                                    <c:set var="ht" value="${mapHinhThuc[p.tenLoai]}"/>
                                    <c:set var="laTheoGio" value="${ht == 'THEO_GIO'}"/>
                                    <c:set var="soDonVi" value="${laTheoGio ? soGio : soDem}"/>
                                    <tr>
                                        <td><strong><c:out value="${p.soPhong}"/></strong></td>
                                        <td>${p.tang != null ? p.tang : '-'}</td>
                                        <td><c:out value="${p.tenLoai}"/></td>
                                        <td class="num-col">
                                            <fmt:formatNumber value="${p.donGia}" pattern="#,##0"/> ${laTheoGio ? 'đ/giờ' : 'đ/đêm'}
                                        </td>
                                        <td class="num-col">
                                            <strong><fmt:formatNumber value="${p.donGia * soDonVi}" pattern="#,##0"/> đ</strong>
                                            (${soDonVi} ${laTheoGio ? 'giờ' : 'đêm'})
                                        </td>
                                        <td>
                                            <a href="${datPhongBase}?phongId=${p.id}&ngayDen=${ngayDen}&gioDen=${gioDen}&ngayDi=${ngayDi}&gioDi=${gioDi}" class="btn-sm">
                                                Chọn đặt phòng
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </table>
                </div>
            </c:if>

        </div>
    </div>

</div>
<script>
    function formatDate(d) {
        var thang = String(d.getMonth() + 1).padStart(2, '0');
        var ngay = String(d.getDate()).padStart(2, '0');
        return d.getFullYear() + '-' + thang + '-' + ngay;
    }
    function chonTrongNgay() {
        var ngayDenEl = document.getElementById('ngayDen');
        var homNay = ngayDenEl.value;
        if (!homNay) {
            homNay = formatDate(new Date());
        }
        ngayDenEl.value = homNay;
        document.getElementById('ngayDi').value = homNay;
    }
    function chonQuaDem() {
        var ngayDenEl = document.getElementById('ngayDen');
        var batDau;
        if (ngayDenEl.value) {
            var parts = ngayDenEl.value.split('-');
            batDau = new Date(Number(parts[0]), Number(parts[1]) - 1, Number(parts[2]));
        } else {
            batDau = new Date();
        }
        var homSau = new Date(batDau);
        homSau.setDate(homSau.getDate() + 1);
        ngayDenEl.value = formatDate(batDau);
        document.getElementById('ngayDi').value = formatDate(homSau);
    }
</script>
</body>
</html>