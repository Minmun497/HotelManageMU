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
<c:set var="laThemMoi" value="${empty nhanVien or nhanVien.id == 0}"/>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${laThemMoi ? 'Thêm lễ tân mới' : 'Sửa thông tin nhân viên'} - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            <h2>${laThemMoi ? 'Thêm lễ tân mới' : 'Sửa thông tin nhân viên'}</h2>
            <div class="user">
                <span><c:out value="${sessionScope.user.tenDangNhap}"/> (Quản lý)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">
            <div class="panel">
                <div class="toolbar">
                    <h3 style="margin:0;">
                        <c:choose>
                            <c:when test="${laThemMoi}">Thêm lễ tân mới</c:when>
                            <c:otherwise>Cập nhật nhân viên: <c:out value="${nhanVien.hoTen}"/></c:otherwise>
                        </c:choose>
                    </h3>
                    <a href="<%= baseUrl %>" class="btn-outline">&laquo; Về danh sách nhân viên</a>
                </div>

                <c:if test="${not empty loi}">
                    <div class="alert-loi"><c:out value="${loi}"/></div>
                </c:if>

                <form method="post" action="<%= baseUrl %>">
                    <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                    <input type="hidden" name="action" value="luu">
                    <c:choose>
                        <c:when test="${laThemMoi}">
                            <input type="hidden" name="id" value="">
                        </c:when>
                        <c:otherwise>
                            <input type="hidden" name="id" value="<c:out value='${nhanVien.id}'/>">
                        </c:otherwise>
                    </c:choose>

                    <div class="form-grid">
                        <div class="form-field">
                            <label>Tên đăng nhập${laThemMoi ? ' *' : ''}</label>
                            <c:choose>
                                <c:when test="${laThemMoi}">
                                    <input type="text" name="tenDangNhap" value="<c:out value='${nhanVien.tenDangNhap}'/>" minlength="4" maxlength="50" placeholder="VD: letan02" required>
                                </c:when>
                                <c:otherwise>
                                    <input type="text" value="<c:out value='${nhanVien.tenDangNhap}'/>" readonly>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <c:if test="${laThemMoi}">
                            <div class="form-field">
                                <label>Mật khẩu *</label>
                                <input type="password" name="matKhau" minlength="6" maxlength="72" placeholder="Tối thiểu 6 ký tự" required>
                            </div>
                        </c:if>

                        <div class="form-field">
                            <label>Họ tên nhân viên *</label>
                            <input type="text" name="hoTen" value="<c:out value='${nhanVien.hoTen}'/>" maxlength="100" required>
                        </div>

                        <div class="form-field">
                            <label>Số điện thoại</label>
                            <input type="text" name="sdt" value="<c:out value='${nhanVien.sdt}'/>" pattern="0[0-9]{9}" maxlength="10" title="SĐT phải đúng 10 số và bắt đầu bằng 0" placeholder="VD: 0912345678">
                        </div>

                        <div class="form-field">
                            <label>Chức vụ</label>
                            <input type="text" name="chucVu" value="<c:out value='${nhanVien.chucVu}'/>" maxlength="50" placeholder="VD: Lễ tân ca sáng">
                        </div>
                    </div>

                    <div style="display: flex; gap: 10px;">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">${laThemMoi ? 'Thêm lễ tân' : 'Lưu thay đổi'}</button>
                        <a href="<%= baseUrl %>" class="btn-outline">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</div>
</body>
</html>