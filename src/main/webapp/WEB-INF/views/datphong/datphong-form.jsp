<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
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
    <title>Tạo đặt phòng mới - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .info-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 12px 20px; background: #faf7f2; border: 1px solid #e6ddd2;
            border-radius: 8px; padding: 14px 16px; margin-bottom: 18px; font-size: 14px;
        }
        .form-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 16px; margin-bottom: 16px;
        }
        .form-field { display: flex; flex-direction: column; gap: 6px; font-size: 13px; font-weight: 600; color: #4a3525; }
        .form-field input, .form-field select {
            padding: 9px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
        }
        .btn-outline {
            padding: 7px 14px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 13px; background: #faf7f2;
            display: inline-block;
        }
        .btn-outline:hover { background: #efe8de; }
        .alert-loi { color: #b91c1c; background: #fdf2f2; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #f5c2c2; }
    </style>
</head>
<body>
<div class="app">

    <aside class="sidebar">
        <div class="brand">
            <h1>YOU'LL NEVER WALK ALONE </h1>
            <span>HOTEL</span>
        </div>
        <% for (String[] m : menu) {
            if ("nhanvien".equals(m[0]) && !quanLy) continue;
            String linkMenu = home + "?trang=" + m[0];
            if ("phong".equals(m[0])) linkMenu = prefix + "/phong";
            if ("datphong".equals(m[0])) linkMenu = prefix + "/datphong";
            if ("checkin".equals(m[0])) linkMenu = prefix + "/checkin";
            if ("khachhang".equals(m[0])) linkMenu = prefix + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = prefix + "/dichvu";
            if ("hoadon".equals(m[0])) linkMenu = prefix + "/hoadon";
        %>
            <a href="<%= linkMenu %>" class="<%= "datphong".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Xác nhận đặt phòng</h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>

            <div class="panel">
                <div class="toolbar">
                    <h3 style="margin:0;">Thông tin phòng &amp; khách hàng</h3>
                    <div style="display: flex; gap: 8px;">
                        <a href="<%= prefix %>/phongtrong?ngayDen=${ngayDen}&ngayDi=${ngayDi}" class="btn-outline">&laquo; Chọn phòng khác</a>
                        <a href="${base}" class="btn-outline">Danh sách đặt phòng</a>
                    </div>
                </div>

                <div class="info-grid">
                    <div>Phòng: <strong>Phòng <c:out value="${phong.soPhong}"/></strong> (<c:out value="${phong.tenLoai}"/>)</div>
                    <div>Đơn giá: <strong><fmt:formatNumber value="${phong.donGia}" pattern="#,##0"/> đ / đêm</strong></div>
                    <div>Nhận phòng: <strong>${ngayDen} (14:00)</strong></div>
                    <div>Trả phòng: <strong>${ngayDi} (12:00)</strong></div>
                    <div>Thời gian ở: <strong>${soDem} đêm</strong></div>
                    <div>Tạm tính tiền phòng: <strong><fmt:formatNumber value="${tamTinh}" pattern="#,##0"/> đ</strong></div>
                </div>

                <form action="${base}" method="post">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="phongId" value="${phong.id}">
                    <input type="hidden" name="ngayDen" value="${ngayDen}">
                    <input type="hidden" name="ngayDi" value="${ngayDi}">

                    <div class="form-grid">
                        <div class="form-field">
                            <label>Khách hàng * (<a href="<%= prefix %>/khachhang" style="color:#b8926a;">+ Thêm khách mới</a>)</label>
                            <select name="khachHangId" required>
                                <option value="0">-- Chọn khách hàng --</option>
                                <c:forEach var="k" items="${dsKhach}">
                                    <option value="${k.id}" ${khachChon == k.id ? 'selected' : ''}>
                                        <c:out value="${k.hoTen}"/> - <c:out value="${k.sdt}"/>
                                        <c:if test="${not empty k.cccd}"> (CCCD: <c:out value="${k.cccd}"/>)</c:if>
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-field">
                            <label>Tiền đặt cọc (VNĐ, tối đa <fmt:formatNumber value="${tamTinh}" pattern="#,##0"/> đ)</label>
                            <input type="text" name="tienCoc" placeholder="VD: 200000 (để trống nếu không cọc)"
                                   value="<c:out value='${tienCocNhap}'/>">
                        </div>
                    </div>

                    <div style="display: flex; gap: 10px;">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Xác nhận đặt phòng</button>
                        <a href="${base}" class="btn-outline">Hủy</a>
                    </div>
                </form>
            </div>

        </div>
    </div>

</div>
</body>
</html>