<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";
    String home = prefix + "/home";
    String baseUrl = prefix + "/nhanvien";

    String[][] menu = {
        {"tongquan", "Dashboard"},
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
    <title>Sửa thông tin nhân viên - YOU'LL NEVER WALK ALONE HOTEL</title>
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
        .form-field input, .form-field select {
            padding: 9px 12px;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            font-size: 14px;
            background: #fff;
            color: #2c1e16;
        }
        .form-field input[readonly] {
            background: #f3efe9;
            color: #6e5034;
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
            String linkMenu = home + "?trang=" + m[0];
            if ("phong".equals(m[0])) linkMenu = prefix + "/phong";
            if ("datphong".equals(m[0])) linkMenu = prefix + "/datphong";
            if ("checkin".equals(m[0])) linkMenu = prefix + "/checkin";
            if ("khachhang".equals(m[0])) linkMenu = prefix + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = prefix + "/dichvu";
            if ("hoadon".equals(m[0])) linkMenu = prefix + "/hoadon";
            if ("nhanvien".equals(m[0])) linkMenu = prefix + "/nhanvien";
        %>
            <a href="<%= linkMenu %>" class="<%= "nhanvien".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Sửa thông tin nhân viên</h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (Quản lý)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">
            <div class="panel">
                <div class="toolbar">
                    <h3 style="margin:0;">Cập nhật nhân viên: <c:out value="${nhanVien.hoTen}"/></h3>
                    <a href="<%= baseUrl %>" class="btn-outline">&laquo; Về danh sách nhân viên</a>
                </div>

                <c:if test="${not empty loi}">
                    <div class="alert-loi"><c:out value="${loi}"/></div>
                </c:if>

                <form method="post" action="<%= baseUrl %>">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">
                    <input type="hidden" name="id" value="${nhanVien.id}">

                    <div class="form-grid">
                        <div class="form-field">
                            <label>Tên đăng nhập</label>
                            <input type="text" value="<c:out value='${nhanVien.tenDangNhap}'/>" readonly>
                        </div>

                        <div class="form-field">
                            <label>Họ tên nhân viên *</label>
                            <input type="text" name="hoTen" value="<c:out value='${nhanVien.hoTen}'/>" required>
                        </div>

                        <div class="form-field">
                            <label>Chức vụ *</label>
                            <select name="vaiTro" required>
                                <option value="LE_TAN" ${nhanVien.vaiTro == 'LE_TAN' ? 'selected' : ''}>Lễ tân</option>
                                <option value="QUAN_LY" ${nhanVien.vaiTro == 'QUAN_LY' ? 'selected' : ''}>Quản lý</option>
                            </select>
                        </div>

                        <div class="form-field">
                            <label>Đổi mật khẩu mới (để trống nếu giữ nguyên)</label>
                            <input type="password" name="matKhauMoi" placeholder="Nhập mật khẩu mới nếu cần đổi...">
                        </div>
                    </div>

                    <div style="display: flex; gap: 10px;">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Lưu thay đổi</button>
                        <a href="<%= baseUrl %>" class="btn-outline">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</div>
</body>
</html>