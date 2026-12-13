<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";
    String home = prefix + "/home";
    String baseUrl = prefix + "/loaiphong";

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
    <title>${loaiPhong != null && loaiPhong.id > 0 ? 'Sửa loại phòng' : 'Thêm loại phòng'} - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            margin-bottom: 14px;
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
        %>
            <a href="<%= linkMenu %>" class="<%= "phong".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>${loaiPhong != null && loaiPhong.id > 0 ? 'Sửa loại phòng' : 'Thêm loại phòng mới'}</h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (Quản lý)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">
            <div class="panel">
                <div class="toolbar">
                    <h3 style="margin:0;">
                        ${loaiPhong != null && loaiPhong.id > 0 ? 'Cập nhật: ' : 'Thông tin loại phòng'}
                        <c:if test="${loaiPhong != null && loaiPhong.id > 0}"><c:out value="${loaiPhong.tenLoai}"/></c:if>
                    </h3>
                    <a href="<%= baseUrl %>" class="btn-outline">&laquo; Về danh sách loại phòng</a>
                </div>

                <c:if test="${not empty loi}">
                    <div class="alert-loi"><c:out value="${loi}"/></div>
                </c:if>

                <form method="post" action="<%= baseUrl %>">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">
                    <c:if test="${loaiPhong != null && loaiPhong.id > 0}">
                        <input type="hidden" name="id" value="${loaiPhong.id}">
                    </c:if>

                    <div class="form-grid">
                        <div class="form-field">
                            <label>Tên loại phòng *</label>
                            <input type="text" name="tenLoai" value="<c:out value='${loaiPhong.tenLoai}'/>" required>
                        </div>

                        <div class="form-field">
                            <label>Hình thức thuê *</label>
                            <select name="hinhThuc" required>
                                <option value="QUA_DEM" ${loaiPhong != null && loaiPhong.hinhThuc == 'QUA_DEM' ? 'selected' : ''}>Qua đêm</option>
                                <option value="THEO_GIO" ${loaiPhong != null && loaiPhong.hinhThuc == 'THEO_GIO' ? 'selected' : ''}>Theo giờ</option>
                            </select>
                        </div>

                        <div class="form-field">
                            <label>Đơn giá (VNĐ) *</label>
                            <input type="number" name="donGia" min="0" step="1000" value="${loaiPhong != null ? loaiPhong.donGia : ''}" required>
                        </div>

                        <div class="form-field">
                            <label>Sức chứa (người) *</label>
                            <input type="number" name="sucChua" min="1" value="${loaiPhong != null && loaiPhong.sucChua > 0 ? loaiPhong.sucChua : 2}" required>
                        </div>

                        <div class="form-field" style="grid-column: 1 / -1;">
                            <label>Mô tả</label>
                            <input type="text" name="moTa" value="<c:out value='${loaiPhong.moTa}'/>" placeholder="VD: 1 giường đôi, view hướng phố...">
                        </div>
                    </div>

                    <div style="display: flex; gap: 10px;">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Lưu</button>
                        <a href="<%= baseUrl %>" class="btn-outline">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</div>
</body>
</html>