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
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (Quản lý)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <div id="boxThemNhanVien" class="inline-card" style="display: ${not empty loiThem ? 'block' : 'none'};">
                <h4>Thêm nhân viên mới</h4>

                <c:if test="${not empty loiThem}">
                    <div class="alert-error"><c:out value="${loiThem}"/></div>
                </c:if>

                <form method="post" action="<%= baseUrl %>">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">

                    <div class="inline-form-grid">
                        <div class="field-box">
                            <label>Họ tên nhân viên *</label>
                            <input type="text" name="hoTen" value="<c:out value='${nvNhap.hoTen}'/>" placeholder="Nhập họ tên..." required>
                        </div>

                        <div class="field-box">
                            <label>Chức vụ *</label>
                            <select name="vaiTro" required>
                                <option value="LE_TAN" ${nvNhap.vaiTro == 'LE_TAN' ? 'selected' : ''}>Lễ tân</option>
                                <option value="QUAN_LY" ${nvNhap.vaiTro == 'QUAN_LY' ? 'selected' : ''}>Quản lý</option>
                            </select>
                        </div>

                        <div class="field-box">
                            <label>Tên đăng nhập *</label>
                            <input type="text" name="tenDangNhap" value="<c:out value='${nvNhap.tenDangNhap}'/>" placeholder="VD: letan02" required>
                        </div>

                        <div class="field-box">
                            <label>Mật khẩu *</label>
                            <input type="password" name="matKhau" placeholder="Tối thiểu 4 ký tự..." required>
                        </div>
                    </div>

                    <div style="display: flex; gap: 8px;">
                        <button type="submit" class="btn-primary">Lưu nhân viên</button>
                        <button type="button" class="btn-outline" onclick="toggleThemNhanVien()">Hủy</button>
                    </div>
                </form>
            </div>

            <div class="panel">

                <c:if test="${not empty loi}">
                    <div class="alert-error"><c:out value="${loi}"/></div>
                </c:if>

                <div class="filter-bar">
                    <form method="get" action="<%= baseUrl %>" class="filter-group">
                        <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>" placeholder="Tìm nhân viên...">
                        <button type="submit" class="btn-outline">Tìm</button>
                        <c:if test="${not empty tuKhoa}">
                            <a href="<%= baseUrl %>" class="btn-outline">Xóa lọc</a>
                        </c:if>
                    </form>

                    <div>
                        <button type="button" class="btn-primary" onclick="toggleThemNhanVien()">+ Thêm nhân viên</button>
                    </div>
                </div>

                <table>
                    <thead>
                        <tr>
                            <th>Mã</th>
                            <th>Họ tên</th>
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
                                    <td colspan="6" class="empty">Chưa có dữ liệu</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="nv" items="${dsNhanVien}">
                                    <tr>
                                        <td><strong>#NV${nv.id}</strong></td>
                                        <td><strong><c:out value="${nv.hoTen}"/></strong></td>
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
                                        <td style="white-space: nowrap;">
                                            <a href="<%= baseUrl %>?action=sua&id=${nv.id}" class="btn-outline">Sửa</a>
                                            <c:if test="${nv.taiKhoanId != null}">
                                                <form method="post" action="<%= baseUrl %>" style="display:inline;"
                                                      onsubmit="return confirm('${nv.trangThai == 'KHOA' ? 'Mở khóa' : 'Khóa'} tài khoản của ${nv.hoTen}?');">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                    <input type="hidden" name="action" value="doiTrangThai">
                                                    <input type="hidden" name="id" value="${nv.id}">
                                                    <button type="submit" class="${nv.trangThai == 'KHOA' ? 'btn-outline' : 'btn-danger'}">
                                                        ${nv.trangThai == 'KHOA' ? 'Mở khóa' : 'Khóa'}
                                                    </button>
                                                </form>
                                            </c:if>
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

<script>
    function toggleThemNhanVien() {
        var box = document.getElementById("boxThemNhanVien");
        if (box) {
            var mo = (box.style.display === "none");
            box.style.display = mo ? "block" : "none";
            if (mo) {
                var input = box.querySelector("input[name='hoTen']");
                if (input) input.focus();
            }
        }
    }
</script>
</body>
</html>