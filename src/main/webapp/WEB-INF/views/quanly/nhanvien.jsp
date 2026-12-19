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
    <title>Quản lý nhân viên - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .inline-card {
            background: #faf7f2;
            border: 1px solid #d5bfa6;
            border-radius: 8px;
            padding: 16px 18px;
            margin-bottom: 18px;
        }
        .inline-card h4 {
            margin: 0 0 14px 0;
            font-size: 16px;
            font-weight: 600;
            color: #4a3525;
        }
        .inline-form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 12px;
            margin-bottom: 14px;
        }
        .field-box {
            display: flex;
            flex-direction: column;
            gap: 5px;
            font-size: 12px;
            font-weight: 600;
            color: #4a3525;
        }
        .field-box input,
        .field-box select {
            padding: 8px 11px;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            background: #fff;
            color: #2c1e16;
            font-size: 13px;
        }
        .field-box input:focus,
        .field-box select:focus {
            outline: none;
            border-color: #b8926a;
        }
        .filter-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
        }
        .filter-group {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
        }
        .filter-group input {
            padding: 8px 12px;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            background: #fff;
            color: #2c1e16;
            font-size: 13px;
            min-width: 240px;
        }
        .btn-primary {
            display: inline-block;
            padding: 8px 14px;
            background: #b8926a;
            color: #faf7f2;
            border: 1px solid #b8926a;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-primary:hover { background: #a37e58; }
        .btn-outline {
            display: inline-block;
            padding: 6px 12px;
            background: #fff;
            color: #2c1e16;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
            cursor: pointer;
        }
        .btn-outline:hover { background: #efe8de; }
        .btn-danger {
            display: inline-block;
            padding: 6px 12px;
            background: #fff;
            color: #b91c1c;
            border: 1px solid #f5c2c2;
            border-radius: 6px;
            font-size: 13px;
            cursor: pointer;
        }
        .btn-danger:hover { background: #fdf2f2; }
        .badge {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
        }
        .badge-active { background: #dcfce7; color: #166534; }
        .badge-locked { background: #fee2e2; color: #991b1b; }
        .badge-role { background: #efe8de; color: #4a3525; }
        .alert-error {
            background: #fdf2f2;
            color: #991b1b;
            padding: 10px 14px;
            border-radius: 6px;
            margin-bottom: 14px;
            border: 1px solid #f5c2c2;
            font-size: 13px;
        }
        .actions-cell {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            align-items: center;
        }
        .reset-pw-form {
            display: inline-flex;
            gap: 4px;
            align-items: center;
        }
        .reset-pw-form input[type="password"] {
            padding: 5px 8px;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            font-size: 12px;
            width: 120px;
            background: #fff;
            color: #2c1e16;
        }
        .reset-pw-form input[type="password"]:focus {
            outline: none;
            border-color: #b8926a;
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
            <h2>Quản lý nhân viên</h2>
            <div class="user">
                <span><c:out value="${sessionScope.user.tenDangNhap}"/> (Quản lý)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <div class="panel">

                <c:if test="${not empty loi}">
                    <div class="alert-error"><c:out value="${loi}"/></div>
                </c:if>

                <div class="filter-bar" style="justify-content: flex-end;">
                    <a href="<%= baseUrl %>?action=them" class="btn-primary">+ Thêm lễ tân</a>
                </div>

                <table>
                    <thead>
                        <tr>
                            <th>Mã</th>
                            <th>Họ tên</th>
                            <th>SĐT</th>
                            <th>Chức vụ</th>
                            <th>Tài khoản</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty dsNhanVien}">
                                <tr>
                                    <td colspan="7" class="empty">Chưa có dữ liệu</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="nv" items="${dsNhanVien}">
                                    <tr>
                                        <td><strong>#NV<c:out value="${nv.id}"/></strong></td>
                                        <td><strong><c:out value="${nv.hoTen}"/></strong></td>
                                        <td><c:out value="${not empty nv.sdt ? nv.sdt : '-'}"/></td>
                                        <td><span class="badge badge-role"><c:out value="${not empty nv.chucVu ? nv.chucVu : (nv.vaiTro == 'QUAN_LY' ? 'Quản lý' : 'Lễ tân')}"/></span></td>
                                        <td><c:out value="${not empty nv.tenDangNhap ? nv.tenDangNhap : '-'}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${nv.trangThai == 'KHOA'}">
                                                    <span class="badge badge-locked">Đã khóa</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge badge-active">Hoạt động</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <div class="actions-cell">
                                                <a href="<%= baseUrl %>?action=sua&id=<c:out value='${nv.id}'/>" class="btn-outline">Sửa</a>
                                                <c:if test="${nv.taiKhoanId > 0 and nv.taiKhoanId != sessionScope.user.id}">
                                                    <form method="post" action="<%= baseUrl %>" style="display:inline;"
                                                          data-hanh-dong="${nv.trangThai == 'KHOA' ? 'mở khóa' : 'khóa'}"
                                                          data-ten="<c:out value='${nv.hoTen}'/>"
                                                          onsubmit="return confirm('Xác nhận ' + this.dataset.hanhDong + ' tài khoản của ' + this.dataset.ten + '?');">
                                                        <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                                                        <input type="hidden" name="action" value="doitrangthai">
                                                        <input type="hidden" name="id" value="<c:out value='${nv.id}'/>">
                                                        <input type="hidden" name="trangThai" value="${nv.trangThai == 'KHOA' ? 'HOAT_DONG' : 'KHOA'}">
                                                        <button type="submit" class="${nv.trangThai == 'KHOA' ? 'btn-outline' : 'btn-danger'}">
                                                            ${nv.trangThai == 'KHOA' ? 'Mở khóa' : 'Khóa'}
                                                        </button>
                                                    </form>
                                                </c:if>
                                                <c:if test="${nv.vaiTro == 'LE_TAN'}">
                                                    <form method="post" action="<%= baseUrl %>" class="reset-pw-form">
                                                        <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                                                        <input type="hidden" name="action" value="datlaimatkhau">
                                                        <input type="hidden" name="id" value="<c:out value='${nv.id}'/>">
                                                        <input type="password" name="matKhauMoi" minlength="6" maxlength="72" placeholder="Mật khẩu mới" required>
                                                        <button type="submit" class="btn-outline">Đặt lại MK</button>
                                                    </form>
                                                </c:if>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>

            </div>
        </div>
    </div>

</div>
</body>
</html>