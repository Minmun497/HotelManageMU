<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
    String home = prefix + "/home";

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
    <title><%= quanLy ? "Quản lý dịch vụ" : "Danh mục dịch vụ" %> - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .search-input {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16; min-width: 260px;
        }
        .form-grid input[type="text"], .form-grid select {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
        }
        .btn-outline {
            padding: 8px 14px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 13px; background: #faf7f2;
            display: inline-block;
        }
        .btn-outline:hover { background: #efe8de; }
        .btn-edit-sm {
            padding: 5px 10px; border: 1px solid #b8926a; border-radius: 5px;
            background: #faf7f2; color: #6e5034; cursor: pointer; font-size: 13px; margin-right: 4px;
            text-decoration: none; display: inline-block;
        }
        .btn-edit-sm:hover { background: #efe8de; }
        .btn-danger-sm {
            padding: 5px 10px; border: 1px solid #d98282; border-radius: 5px;
            background: #fdf2f2; color: #b91c1c; cursor: pointer; font-size: 13px;
        }
        .form-card { border: 1px solid #b8926a; background: #fdfbf8; }
        .form-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
            gap: 14px; margin: 14px 0; align-items: end;
        }
        .form-field { display: flex; flex-direction: column; gap: 6px; font-size: 13px; font-weight: 600; color: #4a3525; }
        .checkbox-wrap {
            display: flex; align-items: center; gap: 8px; padding: 9px 0;
            font-size: 14px; font-weight: 600; color: #4a3525; cursor: pointer;
        }
        .checkbox-wrap input { width: 16px; height: 16px; accent-color: #b8926a; cursor: pointer; }
        .badge-ban {
            display: inline-block; padding: 3px 10px; border-radius: 12px;
            font-size: 12px; font-weight: 600; background: #dcfce7; color: #166534;
        }
        .badge-ngung {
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
            if ("phong".equals(m[0])) linkMenu = prefix + "/phong";
            if ("datphong".equals(m[0])) linkMenu = prefix + "/datphong";
            if ("khachhang".equals(m[0])) linkMenu = prefix + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = prefix + "/dichvu";
        %>
            <a href="<%= linkMenu %>" class="<%= "dichvu".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2><%= quanLy ? "Quản lý dịch vụ" : "Danh mục dịch vụ" %></h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>

            <!-- KHUNG FORM THÊM / SỬA DỊCH VỤ NGAY TRÊN 1 TRANG -->
            <div id="khungFormDichVu" class="panel form-card" style="display: none;">
                <h3 id="tieuDeFormDV">Thêm dịch vụ mới</h3>
                <form action="<%= prefix %>/dichvu" method="post">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">
                    <input type="hidden" name="id" id="formDichVuId" value="">

                    <div class="form-grid">
                        <div class="form-field">
                            <label>Tên dịch vụ *</label>
                            <input type="text" name="tenDichVu" id="formTenDichVu" placeholder="VD: Giặt ủi, Massage..." required>
                        </div>

                        <div class="form-field">
                            <label>Loại dịch vụ</label>
                            <select name="loai" id="formLoaiDV">
                                <option value="PHONG">Dịch vụ phòng</option>
                                <option value="SPA">Spa</option>
                                <option value="PHONG_HOP">Phòng họp</option>
                                <option value="DUA_DON">Đưa đón</option>
                            </select>
                        </div>

                        <div class="form-field">
                            <label>Đơn giá (VNĐ) *</label>
                            <input type="text" name="donGia" id="formDonGia" placeholder="VD: 100000" required>
                        </div>

                        <div class="form-field">
                            <label class="checkbox-wrap">
                                <input type="checkbox" name="dangBan" id="formDangBan" checked>
                                <span>Đang bán</span>
                            </label>
                        </div>
                    </div>

                    <div style="display: flex; gap: 10px; margin-top: 8px;">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Lưu dịch vụ</button>
                        <button type="button" class="btn-outline" style="cursor: pointer;" onclick="dongFormDV()">Hủy</button>
                    </div>
                </form>
            </div>

            <!-- DANH MỤC DỊCH VỤ -->
            <div class="panel">
                <div class="toolbar" style="flex-wrap: wrap; gap: 12px;">
                    <input type="text" id="oTimDichVu" class="search-input"
                           placeholder="Tìm tên dịch vụ, loại..." onkeyup="locDichVu()">
                    <div style="display: flex; gap: 8px; align-items: center;">
                        <button type="button" class="btn-sm" style="cursor: pointer;" onclick="moFormThemDV()">+ Thêm dịch vụ</button>
                        <% if (!quanLy) { %>
                            <a href="<%= ctx %>/letan/goidichvu" class="btn-outline">+ Gọi dịch vụ cho phòng</a>
                        <% } %>
                    </div>
                </div>

                <table id="bangDichVu">
                    <tr>
                        <th>ID</th>
                        <th>Tên dịch vụ</th>
                        <th>Loại</th>
                        <th>Đơn giá</th>
                        <th>Trạng thái</th>
                        <th style="width: <%= quanLy ? "140px" : "240px" %>;">Thao tác</th>
                    </tr>
                    <c:choose>
                        <c:when test="${empty dsDichVu}">
                            <tr><td colspan="6" class="empty">Chưa có dữ liệu dịch vụ</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="s" items="${dsDichVu}">
                                <tr class="dong-dichvu">
                                    <td><strong>#${s.id}</strong></td>
                                    <td><strong><c:out value="${s.tenDichVu}"/></strong></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${s.loai == 'PHONG'}">Dịch vụ phòng</c:when>
                                            <c:when test="${s.loai == 'SPA'}">Spa</c:when>
                                            <c:when test="${s.loai == 'PHONG_HOP'}">Phòng họp</c:when>
                                            <c:when test="${s.loai == 'DUA_DON'}">Đưa đón</c:when>
                                            <c:otherwise><c:out value="${s.loai}"/></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${s.donGia}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${s.dangBan}">
                                                <span class="badge-ban">Đang bán</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge-ngung">Ngừng bán</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td style="white-space: nowrap;">
                                        <button type="button" class="btn-edit-sm"
                                                data-id="${s.id}"
                                                data-ten="<c:out value='${s.tenDichVu}'/>"
                                                data-loai="${s.loai}"
                                                data-gia="${s.donGia}"
                                                data-dangban="${s.dangBan}"
                                                onclick="moFormSuaDV(this)">
                                            Sửa
                                        </button>
                                        <form action="<%= prefix %>/dichvu" method="post" style="display:inline"
                                              onsubmit="return confirm('Xóa dịch vụ này?')">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="action" value="xoa">
                                            <input type="hidden" name="id" value="${s.id}">
                                            <button type="submit" class="btn-danger-sm">Xóa</button>
                                        </form>
                                        <% if (!quanLy) { %>
                                            <c:if test="${s.dangBan}">
                                                <a href="<%= ctx %>/letan/goidichvu?dichVuId=${s.id}" class="btn-edit-sm" style="margin-left: 4px;">Gọi cho phòng</a>
                                            </c:if>
                                        <% } %>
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
    function moFormThemDV() {
        document.getElementById('tieuDeFormDV').innerText = 'Thêm dịch vụ mới';
        document.getElementById('formDichVuId').value = '';
        document.getElementById('formTenDichVu').value = '';
        document.getElementById('formLoaiDV').value = 'PHONG';
        document.getElementById('formDonGia').value = '';
        document.getElementById('formDangBan').checked = true;

        var khung = document.getElementById('khungFormDichVu');
        khung.style.display = 'block';
        khung.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        document.getElementById('formTenDichVu').focus();
    }

    function moFormSuaDV(btn) {
        document.getElementById('tieuDeFormDV').innerText = 'Sửa dịch vụ #' + btn.dataset.id;
        document.getElementById('formDichVuId').value = btn.dataset.id;
        document.getElementById('formTenDichVu').value = btn.dataset.ten || '';
        document.getElementById('formLoaiDV').value = btn.dataset.loai || 'PHONG';
        document.getElementById('formDonGia').value = btn.dataset.gia || '';
        document.getElementById('formDangBan').checked = (btn.dataset.dangban === 'true');

        var khung = document.getElementById('khungFormDichVu');
        khung.style.display = 'block';
        khung.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        document.getElementById('formTenDichVu').focus();
    }

    function dongFormDV() {
        document.getElementById('khungFormDichVu').style.display = 'none';
    }

    function locDichVu() {
        var tuKhoa = document.getElementById('oTimDichVu').value.toLowerCase();
        var cacDong = document.querySelectorAll('#bangDichVu .dong-dichvu');
        for (var i = 0; i < cacDong.length; i++) {
            var noiDung = cacDong[i].innerText.toLowerCase();
            cacDong[i].style.display = noiDung.indexOf(tuKhoa) > -1 ? '' : 'none';
        }
    }
</script>
</body>
</html>