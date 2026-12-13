<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";
    String home = prefix + "/home";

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
    <title>${phong != null && phong.id > 0 ? 'Sửa thông tin phòng' : 'Thêm phòng'} - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            <h2>${phong != null && phong.id > 0 ? 'Sửa thông tin phòng' : 'Thêm phòng mới'}</h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (Quản lý)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">
            <div class="panel">
                <div class="toolbar">
                    <h3 style="margin:0;">${phong != null && phong.id > 0 ? 'Cập nhật phòng ' : 'Thông tin phòng mới'}<c:if test="${phong != null && phong.id > 0}"><c:out value="${phong.soPhong}"/></c:if></h3>
                    <a href="<%= prefix %>/phong" class="btn-outline">&laquo; Về danh sách phòng</a>
                </div>

                <c:if test="${not empty loi}">
                    <div class="alert-loi"><c:out value="${loi}"/></div>
                </c:if>

                <form method="post" action="<%= prefix %>/phong">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">
                    <c:if test="${phong != null && phong.id > 0}">
                        <input type="hidden" name="id" value="${phong.id}">
                    </c:if>

                    <div class="form-grid">
                        <div class="form-field">
                            <label>Số phòng *</label>
                            <input type="text" name="soPhong" value="<c:out value='${phong.soPhong}'/>" required>
                        </div>

                        <div class="form-field">
                            <label>Tầng</label>
                            <input type="text" name="tang" value="<c:out value='${tangNhap != null ? tangNhap : phong.tang}'/>" placeholder="VD: 1, 2, 3">
                        </div>

                        <div class="form-field">
                            <label>Loại phòng *</label>
                            <select name="loaiPhongId" required>
                                <option value="">-- Chọn loại phòng --</option>
                                <c:forEach var="lp" items="${dsLoaiPhong}">
                                    <option value="${lp.id}" ${phong != null && phong.loaiPhongId == lp.id ? 'selected' : ''}>
                                        <c:out value="${lp.tenLoai}"/> (<fmt:formatNumber value="${lp.donGia}" pattern="#,##0"/> đ)
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <c:if test="${phong != null && phong.id > 0 && phong.trangThai != 'DANG_O'}">
                            <div class="form-field">
                                <label>Trạng thái</label>
                                <select name="trangThai">
                                    <option value="">Giữ nguyên (${phong.trangThai})</option>
                                    <c:if test="${phong.trangThai == 'DANG_DON_DEP' || phong.trangThai == 'BAO_TRI'}">
                                        <option value="TRONG" ${trangThaiChon == 'TRONG' ? 'selected' : ''}>Trống</option>
                                    </c:if>
                                    <c:if test="${phong.trangThai == 'TRONG' || phong.trangThai == 'DANG_DON_DEP'}">
                                        <option value="BAO_TRI" ${trangThaiChon == 'BAO_TRI' ? 'selected' : ''}>Bảo trì</option>
                                    </c:if>
                                </select>
                            </div>
                        </c:if>
                    </div>

                    <div style="display: flex; gap: 10px;">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Lưu</button>
                        <a href="<%= prefix %>/phong" class="btn-outline">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</div>
</body>
</html>