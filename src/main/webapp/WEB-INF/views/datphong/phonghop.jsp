<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User u = (User) session.getAttribute("user");
    boolean quanLy = u != null && "QUAN_LY".equals(u.getVaiTro());
    String ctx = request.getContextPath();
    String home = ctx + (quanLy ? "/quanly" : "/letan") + "/home";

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
    <title>Đặt phòng họp theo giờ - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .form-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 14px; align-items: end;
        }
        .form-field { display: flex; flex-direction: column; gap: 6px; font-size: 13px; font-weight: 600; color: #4a3525; }
        .form-field input, .form-field select {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
        }
        .btn-outline {
            padding: 7px 14px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 13px; background: #faf7f2;
            display: inline-block;
        }
        .btn-outline:hover { background: #efe8de; }
        .alert-loi {
            color: #b91c1c; background: #fdf2f2; padding: 10px 14px;
            border-radius: 6px; margin-bottom: 14px; border: 1px solid #f5c2c2;
        }
        .room-list { display: grid; gap: 14px; margin-top: 14px; }
        .room-card {
            border: 1px solid #e2d8cc; background: #fdfbf8; border-radius: 8px;
            padding: 16px;
        }
        .room-info {
            display: flex; flex-wrap: wrap; gap: 16px; align-items: center;
            margin-bottom: 12px; font-size: 14px; color: #2c1e16;
        }
        .room-book-row {
            display: flex; flex-wrap: wrap; gap: 10px; align-items: center;
        }
        .room-book-row select {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16; min-width: 240px;
        }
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
            if ("phong".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly/phong" : "/letan/phong");
            if ("datphong".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly" : "/letan") + "/datphong";
            if ("khachhang".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly" : "/letan") + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly/dichvu" : "/letan/dichvu");
        %>
            <a href="<%= linkMenu %>" class="<%= "datphong".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Đặt phòng họp theo giờ</h2>
            <div class="user">
                <span><c:out value="${sessionScope.user.tenDangNhap}"/> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <p class="alert-loi" style="color: red;"><c:out value="${loi}"/></p>
            </c:if>

            <div class="panel">
                <div class="toolbar" style="margin-bottom: 14px;">
                    <h3 style="margin: 0;">Tìm phòng họp trống (07:00 - 22:00, bội 30 phút, tối thiểu 60 phút)</h3>
                    <a href="${base.replace('/phonghop', '/datphong')}" class="btn-outline">&laquo; Về danh sách đặt phòng</a>
                </div>

                <form action="${base}" method="get">
                    <div class="form-grid">
                        <div class="form-field">
                            <label>Ngày *</label>
                            <input type="date" name="ngay" value="<c:out value='${ngayNhap}'/>" required>
                        </div>
                        <div class="form-field">
                            <label>Giờ bắt đầu *</label>
                            <input type="time" name="batDau" step="1800" value="<c:out value='${batDauNhap}'/>" required>
                        </div>
                        <div class="form-field">
                            <label>Giờ kết thúc *</label>
                            <input type="time" name="ketThuc" step="1800" value="<c:out value='${ketThucNhap}'/>" required>
                        </div>
                        <div>
                            <button type="submit" class="btn-sm" style="cursor: pointer;">Tìm phòng trống</button>
                        </div>
                    </div>
                </form>
            </div>

            <c:if test="${dsPhongTrong != null}">
                <div class="panel">
                    <h3>Kết quả phòng họp trống</h3>
                    <c:choose>
                        <c:when test="${empty dsPhongTrong}">
                            <p class="empty">Không còn phòng họp trống trong khung giờ này.</p>
                        </c:when>
                        <c:otherwise>
                            <div class="room-list">
                                <c:forEach var="p" items="${dsPhongTrong}">
                                    <div class="room-card">
                                        <form action="${base}" method="post">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="phongId" value="${p.id}">
                                            <input type="hidden" name="ngay" value="<c:out value='${ngayNhap}'/>">
                                            <input type="hidden" name="batDau" value="<c:out value='${batDauNhap}'/>">
                                            <input type="hidden" name="ketThuc" value="<c:out value='${ketThucNhap}'/>">

                                            <div class="room-info">
                                                <span>Số phòng: <strong><c:out value="${p.soPhong}"/></strong> (<c:out value="${p.tenLoai}"/>)</span>
                                                <span>Sức chứa: <strong>${dsSucChua[p.id]}</strong> người</span>
                                                <span>Số block: <strong>${soBlock}</strong> block (30 phút/block)</span>
                                                <span>Thành tiền: <strong>${dsTienPhong[p.id]}</strong> VNĐ</span>
                                            </div>

                                            <div class="room-book-row">
                                                <select name="khachHangId" required>
                                                    <option value="0">-- Chọn khách hàng --</option>
                                                    <c:forEach var="k" items="${dsKhach}">
                                                        <option value="${k.id}" ${khachChon == k.id ? 'selected' : ''}>
                                                            <c:out value="${k.hoTen}"/> - <c:out value="${k.sdt}"/>
                                                        </option>
                                                    </c:forEach>
                                                </select>
                                                <button type="submit" class="btn-sm" style="cursor: pointer;">Đặt phòng</button>
                                            </div>
                                        </form>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:if>

        </div>
    </div>
</div>
</body>
</html>
