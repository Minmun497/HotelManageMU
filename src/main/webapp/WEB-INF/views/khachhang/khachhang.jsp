<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String home = ctx + (quanLy ? "/quanly" : "/letan") + "/home";

    String[][] menu = {
        {"tongquan", quanLy ? "Dashboard" : "Trang chủ", quanLy ? "Bảng điều khiển quản lý" : "Quầy lễ tân"},
        {"phong", "Phòng", "Quản lý phòng"},
        {"datphong", "Đặt phòng", "Quản lý đặt phòng"},
        {"checkin", "Check-in / Check-out", "Check-in / Check-out"},
        {"khachhang", "Khách hàng", "Quản lý khách hàng"},
        {"dichvu", "Dịch vụ", "Quản lý dịch vụ"},
        {"hoadon", "Hoá đơn", "Hoá đơn và thanh toán"},
        {"nhanvien", "Nhân viên", "Quản lý nhân viên"}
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
        .search-input {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16; min-width: 260px;
        }
        .form-grid input {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
        }
        .btn-outline {
            padding: 8px 14px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 13px; background: #faf7f2;
        }
        .btn-outline:hover { background: #efe8de; }
        .btn-edit-sm {
            padding: 5px 10px; border: 1px solid #b8926a; border-radius: 5px;
            background: #faf7f2; color: #6e5034; cursor: pointer; font-size: 13px; margin-right: 4px;
        }
        .btn-danger-sm {
            padding: 5px 10px; border: 1px solid #d98282; border-radius: 5px;
            background: #fdf2f2; color: #b91c1c; cursor: pointer; font-size: 13px;
        }
        .form-card { border: 1px solid #b8926a; background: #fdfbf8; }
        .form-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
            gap: 14px; margin: 14px 0;
        }
        .form-field { display: flex; flex-direction: column; gap: 6px; font-size: 13px; font-weight: 600; color: #4a3525; }
        .badge-tk-co {
            display: inline-block; padding: 3px 10px; border-radius: 12px;
            font-size: 12px; font-weight: 600; background: #dcfce7; color: #166534;
        }
        .badge-tk-khong {
            display: inline-block; padding: 3px 10px; border-radius: 12px;
            font-size: 12px; font-weight: 600; background: #efe8de; color: #6e5034;
        }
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
            if ("phong".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly/phong" : "/letan/phong");
            if ("datphong".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly" : "/letan") + "/datphong";
            if ("khachhang".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly" : "/letan") + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly/dichvu" : "/letan/dichvu");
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

            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>

            <!-- KHUNG FORM THÊM / SỬA KHÁCH HÀNG NGAY TRÊN 1 TRANG -->
            <div id="khungFormKhachHang" class="panel form-card" style="display: none;">
                <h3 id="tieuDeFormKH">Thêm khách hàng mới</h3>
                <form action="${base}" method="post">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">
                    <input type="hidden" name="id" id="formKhachId" value="">

                    <div class="form-grid">
                        <div class="form-field">
                            <label>Họ tên *</label>
                            <input type="text" name="hoTen" id="formHoTen" placeholder="Nhập họ tên khách..." required>
                        </div>
                        <div class="form-field">
                            <label>Số điện thoại *</label>
                            <input type="text" name="sdt" id="formSdt" placeholder="VD: 0912345678" required>
                        </div>
                        <div class="form-field">
                            <label>CCCD</label>
                            <input type="text" name="cccd" id="formCccd" placeholder="Số căn cước công dân...">
                        </div>
                        <div class="form-field">
                            <label>Email</label>
                            <input type="text" name="email" id="formEmail" placeholder="example@gmail.com">
                        </div>
                        <div class="form-field">
                            <label>Địa chỉ</label>
                            <input type="text" name="diaChi" id="formDiaChi" placeholder="Tỉnh / Thành phố...">
                        </div>
                    </div>

                    <div style="display: flex; gap: 10px; margin-top: 8px;">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Lưu khách hàng</button>
                        <button type="button" class="btn-outline" style="cursor: pointer;" onclick="dongFormKH()">Hủy</button>
                    </div>
                </form>
            </div>

            <!-- DANH SÁCH KHÁCH HÀNG -->
            <div class="panel">
                <div class="toolbar" style="flex-wrap: wrap; gap: 12px;">
                    <input type="text" id="oTimKhach" class="search-input"
                           placeholder="Tìm tên, số điện thoại, CCCD..." onkeyup="locKhachHang()">
                    <div>
                        <button type="button" class="btn-sm" style="cursor: pointer;" onclick="moFormThemKH()">+ Thêm khách hàng</button>
                    </div>
                </div>

                <table id="bangKhachHang">
                    <tr>
                        <th>ID</th>
                        <th>Họ tên</th>
                        <th>CCCD</th>
                        <th>SĐT</th>
                        <th>Email</th>
                        <th>Địa chỉ</th>
                        <th>Tài khoản</th>
                        <th style="width: 140px;">Thao tác</th>
                    </tr>
                    <c:choose>
                        <c:when test="${empty dsKhach}">
                            <tr><td colspan="8" class="empty">Chưa có dữ liệu khách hàng</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="k" items="${dsKhach}">
                                <tr class="dong-khach">
                                    <td><strong>#${k.id}</strong></td>
                                    <td><strong><c:out value="${k.hoTen}"/></strong></td>
                                    <td><c:out value="${k.cccd}"/></td>
                                    <td><c:out value="${k.sdt}"/></td>
                                    <td><c:out value="${k.email}"/></td>
                                    <td><c:out value="${k.diaChi}"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${empty k.taiKhoanId}">
                                                <span class="badge-tk-khong">Không</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge-tk-co">Có</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <button type="button" class="btn-edit-sm"
                                                data-id="${k.id}"
                                                data-hoten="<c:out value='${k.hoTen}'/>"
                                                data-sdt="<c:out value='${k.sdt}'/>"
                                                data-cccd="<c:out value='${k.cccd}'/>"
                                                data-email="<c:out value='${k.email}'/>"
                                                data-diachi="<c:out value='${k.diaChi}'/>"
                                                onclick="moFormSuaKH(this)">
                                            Sửa
                                        </button>
                                        <c:if test="${sessionScope.user.vaiTro == 'QUAN_LY'}">
                                            <form action="${base}" method="post" style="display:inline"
                                                  onsubmit="return confirm('Xóa khách hàng này?')">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="xoa">
                                                <input type="hidden" name="id" value="${k.id}">
                                                <button type="submit" class="btn-danger-sm">Xóa</button>
                                            </form>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </table>
            </div>

        </div>
    </div>

</div>

<script>
    function moFormThemKH() {
        document.getElementById('tieuDeFormKH').innerText = 'Thêm khách hàng mới';
        document.getElementById('formKhachId').value = '';
        document.getElementById('formHoTen').value = '';
        document.getElementById('formSdt').value = '';
        document.getElementById('formCccd').value = '';
        document.getElementById('formEmail').value = '';
        document.getElementById('formDiaChi').value = '';

        var khung = document.getElementById('khungFormKhachHang');
        khung.style.display = 'block';
        khung.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        document.getElementById('formHoTen').focus();
    }

    function moFormSuaKH(btn) {
        document.getElementById('tieuDeFormKH').innerText = 'Sửa thông tin khách hàng #' + btn.dataset.id;
        document.getElementById('formKhachId').value = btn.dataset.id;
        document.getElementById('formHoTen').value = btn.dataset.hoten || '';
        document.getElementById('formSdt').value = btn.dataset.sdt || '';
        document.getElementById('formCccd').value = btn.dataset.cccd || '';
        document.getElementById('formEmail').value = btn.dataset.email || '';
        document.getElementById('formDiaChi').value = btn.dataset.diachi || '';

        var khung = document.getElementById('khungFormKhachHang');
        khung.style.display = 'block';
        khung.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        document.getElementById('formHoTen').focus();
    }

    function dongFormKH() {
        document.getElementById('khungFormKhachHang').style.display = 'none';
    }

    function locKhachHang() {
        var tuKhoa = document.getElementById('oTimKhach').value.toLowerCase();
        var cacDong = document.querySelectorAll('#bangKhachHang .dong-khach');
        for (var i = 0; i < cacDong.length; i++) {
            var noiDung = cacDong[i].innerText.toLowerCase();
            cacDong[i].style.display = noiDung.indexOf(tuKhoa) > -1 ? '' : 'none';
        }
    }
</script>
</body>
</html>