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
    <title>Quản lý khách hàng - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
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
        .field-box input {
            padding: 8px 11px;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            background: #fff;
            color: #2c1e16;
            font-size: 13px;
        }
        .field-box input:focus {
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
        .badge-yes { background: #dcfce7; color: #166534; }
        .badge-no { background: #efe8de; color: #6e5034; }
        .alert-error {
            background: #fdf2f2;
            color: #991b1b;
            padding: 10px 14px;
            border-radius: 6px;
            margin-bottom: 14px;
            border: 1px solid #f5c2c2;
            font-size: 13px;
        }
        .pagination {
            display: flex;
            gap: 6px;
            align-items: center;
            justify-content: flex-end;
            margin-top: 16px;
            font-size: 13px;
        }
        .pagination a {
            padding: 6px 11px;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            text-decoration: none;
            color: #2c1e16;
            background: #fff;
        }
        .pagination .active-page {
            background: #b8926a;
            color: #fff;
            border-color: #b8926a;
            font-weight: 600;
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
            <h2>Quản lý khách hàng</h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <div id="boxThemKhach" class="inline-card" style="display: ${not empty loiThem ? 'block' : 'none'};">
                <h4>Thêm khách hàng mới</h4>

                <c:if test="${not empty loiThem}">
                    <div class="alert-error"><c:out value="${loiThem}"/></div>
                </c:if>

                <form method="post" action="<%= baseUrl %>">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">

                    <div class="inline-form-grid">
                        <div class="field-box">
                            <label>Họ tên *</label>
                            <input type="text" name="hoTen" value="<c:out value='${khachNhap.hoTen}'/>" placeholder="Nhập họ tên khách..." required>
                        </div>

                        <div class="field-box">
                            <label>Số điện thoại *</label>
                            <input type="text" name="sdt" value="<c:out value='${khachNhap.sdt}'/>" placeholder="VD: 0912345678" required>
                        </div>

                        <div class="field-box">
                            <label>CCCD</label>
                            <input type="text" name="cccd" value="<c:out value='${khachNhap.cccd}'/>" placeholder="Số căn cước công dân...">
                        </div>

                        <div class="field-box">
                            <label>Email</label>
                            <input type="email" name="email" value="<c:out value='${khachNhap.email}'/>" placeholder="example@gmail.com">
                        </div>

                        <div class="field-box">
                            <label>Địa chỉ</label>
                            <input type="text" name="diaChi" value="<c:out value='${khachNhap.diaChi}'/>" placeholder="Tỉnh / Thành phố...">
                        </div>
                    </div>

                    <div style="display: flex; gap: 8px;">
                        <button type="submit" class="btn-primary">Lưu khách hàng</button>
                        <button type="button" class="btn-outline" onclick="toggleThemKhach()">Hủy</button>
                    </div>
                </form>
            </div>

            <div class="panel">

                <c:if test="${not empty loi}">
                    <div class="alert-error"><c:out value="${loi}"/></div>
                </c:if>

                <div class="filter-bar">
                    <form method="get" action="<%= baseUrl %>" class="filter-group">
                        <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>" placeholder="Tìm tên, số điện thoại, CCCD...">
                        <button type="submit" class="btn-outline">Tìm</button>
                        <c:if test="${not empty tuKhoa}">
                            <a href="<%= baseUrl %>" class="btn-outline">Xóa lọc</a>
                        </c:if>
                    </form>

                    <div>
                        <button type="button" class="btn-primary" onclick="toggleThemKhach()">+ Thêm khách hàng</button>
                    </div>
                </div>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Họ tên</th>
                            <th>CCCD</th>
                            <th>SĐT</th>
                            <th>Email</th>
                            <th>Địa chỉ</th>
                            <th>Tài khoản</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty dsKhachHang}">
                                <tr>
                                    <td colspan="8" class="empty">Không tìm thấy khách hàng phù hợp</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="kh" items="${dsKhachHang}">
                                    <tr>
                                        <td><strong>#${kh.id}</strong></td>
                                        <td><strong><c:out value="${kh.hoTen}"/></strong></td>
                                        <td><c:out value="${kh.cccd}"/></td>
                                        <td><c:out value="${kh.sdt}"/></td>
                                        <td><c:out value="${kh.email}"/></td>
                                        <td><c:out value="${kh.diaChi}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${kh.taiKhoanId != null}">
                                                    <span class="badge badge-yes">Có</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="badge badge-no">Không</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td style="white-space: nowrap;">
                                            <a href="<%= baseUrl %>?action=sua&id=${kh.id}" class="btn-outline">Sửa</a>
                                            <form method="post" action="<%= baseUrl %>" style="display:inline;"
                                                  onsubmit="return confirm('Xóa khách hàng ${kh.hoTen}?');">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="xoa">
                                                <input type="hidden" name="id" value="${kh.id}">
                                                <button type="submit" class="btn-danger">Xóa</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>

                <c:if test="${tongTrang > 1}">
                    <div class="pagination">
                        <c:forEach begin="1" end="${tongTrang}" var="i">
                            <c:url var="pageUrl" value="<%= baseUrl %>">
                                <c:param name="tuKhoa" value="${tuKhoa}"/>
                                <c:param name="trang" value="${i}"/>
                            </c:url>
                            <a href="${pageUrl}" class="${i == trang ? 'active-page' : ''}">${i}</a>
                        </c:forEach>
                    </div>
                </c:if>

            </div>
        </div>
    </div>

</div>

<script>
    function toggleThemKhach() {
        var box = document.getElementById("boxThemKhach");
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