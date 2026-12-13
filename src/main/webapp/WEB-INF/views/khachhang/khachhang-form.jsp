<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
    String home = prefix + "/home";
    String baseUrl = prefix + "/khachhang";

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
    <title>${khachHang != null && khachHang.id > 0 ? 'Sửa thông tin khách hàng' : 'Thêm khách hàng'} - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 16px;
            margin-bottom: 18px;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            font-size: 13px;
            font-weight: 600;
            color: #4a3525;
        }
        .form-field input {
            padding: 9px 12px;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            font-size: 14px;
            background: #fff;
            color: #2c1e16;
        }
        .form-field input:focus {
            outline: none;
            border-color: #b8926a;
        }
        .btn-outline {
            padding: 7px 14px;
            border: 1px solid #b8926a;
            border-radius: 6px;
            color: #6e5034;
            text-decoration: none;
            font-size: 13px;
            background: #faf7f2;
            display: inline-block;
        }
        .btn-outline:hover { background: #efe8de; }
        .alert-loi {
            color: #b91c1c;
            background: #fdf2f2;
            padding: 10px 14px;
            border-radius: 6px;
            margin-bottom: 16px;
            border: 1px solid #f5c2c2;
            font-size: 13px;
            font-weight: 500;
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
            if ("phong".equals(m[0])) linkMenu = prefix + "/phong";
            if ("datphong".equals(m[0])) linkMenu = prefix + "/datphong";
            if ("checkin".equals(m[0])) linkMenu = prefix + "/checkin";
            if ("khachhang".equals(m[0])) linkMenu = prefix + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = prefix + "/dichvu";
            if ("hoadon".equals(m[0])) linkMenu = prefix + "/hoadon";
        %>
            <a href="<%= linkMenu %>" class="<%= "khachhang".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>${khachHang != null && khachHang.id > 0 ? 'Sửa thông tin khách hàng' : 'Thêm khách hàng mới'}</h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">
            <div class="panel">
                <div class="toolbar">
                    <h3 style="margin:0;">
                        ${khachHang != null && khachHang.id > 0 ? 'Cập nhật khách hàng: ' : 'Thông tin khách hàng'}
                        <c:if test="${khachHang != null && khachHang.id > 0}"><c:out value="${khachHang.hoTen}"/></c:if>
                    </h3>
                    <a href="<%= baseUrl %>" class="btn-outline">&laquo; Về danh sách khách hàng</a>
                </div>

                <c:if test="${not empty loi}">
                    <div class="alert-loi"><c:out value="${loi}"/></div>
                </c:if>

                <form method="post" action="<%= baseUrl %>">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">
                    <c:if test="${khachHang != null && khachHang.id > 0}">
                        <input type="hidden" name="id" value="${khachHang.id}">
                    </c:if>

                    <div class="form-grid">
                        <div class="form-field">
                            <label>Họ tên *</label>
                            <input type="text" name="hoTen" value="<c:out value='${khachHang.hoTen}'/>" placeholder="Nhập họ tên khách..." required>
                        </div>

                        <div class="form-field">
                            <label>Số điện thoại *</label>
                            <input type="text" name="sdt" value="<c:out value='${khachHang.sdt}'/>" placeholder="VD: 0912345678" required>
                        </div>

                        <div class="form-field">
                            <label>CCCD (12 chữ số)</label>
                            <input type="text" name="cccd" value="<c:out value='${khachHang.cccd}'/>" placeholder="Nhập đủ 12 chữ số...">
                        </div>

                        <div class="form-field">
                            <label>Email</label>
                            <input type="email" name="email" value="<c:out value='${khachHang.email}'/>" placeholder="example@gmail.com">
                        </div>

                        <div class="form-field" style="grid-column: 1 / -1;">
                            <label>Địa chỉ</label>
                            <input type="text" name="diaChi" value="<c:out value='${khachHang.diaChi}'/>" placeholder="Tỉnh / Thành phố...">
                        </div>
                    </div>

                    <div style="display: flex; gap: 10px;">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Lưu khách hàng</button>
                        <a href="<%= baseUrl %>" class="btn-outline">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</div>
</body>
</html>