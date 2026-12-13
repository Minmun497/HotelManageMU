<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
    String home = prefix + "/home";
    String baseUrl = prefix + "/phong";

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
        <title>Quản lý phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
        <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
        <style>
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
            .filter-group input,
            .filter-group select {
                padding: 8px 12px;
                border: 1px solid #d8cfc4;
                border-radius: 6px;
                background: #fff;
                color: #2c1e16;
                font-size: 13px;
            }
            .filter-group input { min-width: 210px; }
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
            .inline-card {
                background: #faf7f2;
                border: 1px solid #d5bfa6;
                border-radius: 8px;
                padding: 14px 16px;
                margin-bottom: 16px;
            }
            .inline-card-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 12px;
            }
            .inline-card-header h4 {
                margin: 0;
                font-size: 14px;
                color: #4a3525;
            }
            .inline-form-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
                gap: 12px;
                align-items: end;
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
                padding: 8px 10px;
                border: 1px solid #d8cfc4;
                border-radius: 6px;
                background: #fff;
                color: #2c1e16;
                font-size: 13px;
            }
            .badge {
                display: inline-block;
                padding: 4px 10px;
                border-radius: 999px;
                font-size: 12px;
                font-weight: 600;
            }
            .badge-trong { background: #dcfce7; color: #166534; }
            .badge-dango { background: #dbeafe; color: #1e40af; }
            .badge-dondep { background: #fef3c7; color: #92400e; }
            .badge-baotri { background: #fee2e2; color: #991b1b; }
            .status-form {
                display: inline-flex;
                gap: 6px;
                align-items: center;
            }
            .status-form select {
                padding: 5px 8px;
                border: 1px solid #d8cfc4;
                border-radius: 6px;
                font-size: 12px;
                background: #fff;
                color: #2c1e16;
            }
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
            .pagination a,
            .pagination span {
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
            .muted-note {
                font-size: 12px;
                color: #7c6f64;
                font-style: italic;
            }
            .num-col { text-align: right; font-variant-numeric: tabular-nums; }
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
                    <a href="<%= linkMenu %>" class="<%= "phong".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
                <% } %>
            </aside>

            <div class="main">
                <div class="topbar">
                    <h2>Quản lý phòng</h2>
                    <div class="user">
                        <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                        <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
                    </div>
                </div>

                <div class="content">
                    <div class="panel">

                        <c:if test="${not empty loi}">
                            <div class="alert-error"><c:out value="${loi}"/></div>
                        </c:if>

                        <div class="filter-bar">
                            <form method="get" action="<%= baseUrl %>" class="filter-group">
                                <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>" placeholder="Tìm số phòng...">

                                <select name="loaiPhongId">
                                    <option value="0">-- Tất cả loại phòng --</option>
                                    <c:forEach var="lp" items="${dsLoaiPhong}">
                                        <option value="${lp.id}" ${lp.id == loaiPhongId ? 'selected' : ''}>
                                            <c:out value="${lp.tenLoai}"/>
                                        </option>
                                    </c:forEach>
                                </select>

                                <select name="trangThai">
                                    <option value="">-- Tất cả trạng thái --</option>
                                    <option value="TRONG" ${trangThai == 'TRONG' ? 'selected' : ''}>Trống</option>
                                    <option value="DANG_O" ${trangThai == 'DANG_O' ? 'selected' : ''}>Đang ở</option>
                                    <option value="DANG_DON_DEP" ${trangThai == 'DANG_DON_DEP' ? 'selected' : ''}>Đang dọn dẹp</option>
                                    <option value="BAO_TRI" ${trangThai == 'BAO_TRI' ? 'selected' : ''}>Bảo trì</option>
                                </select>

                                <button type="submit" class="btn-outline">Lọc</button>
                                <a href="<%= baseUrl %>" class="btn-outline">Xóa lọc</a>
                            </form>

                            <div class="filter-group">
                                <% if (quanLy) { %>
                                    <a href="<%= ctx %>/quanly/loaiphong" class="btn-outline">Loại phòng</a>
                                    <button type="button" class="btn-primary" onclick="toggleThemPhong()">+ Thêm phòng</button>
                                <% } else { %>
                                    <button type="button" class="btn-primary" onclick="toggleDoiTrangThai()">Đổi trạng thái phòng</button>
                                <% } %>
                            </div>
                        </div>

                        <% if (quanLy) { %>
                        <div id="boxThemPhong" class="inline-card" style="display: none;">
                            <div class="inline-card-header">
                                <h4>Thêm phòng mới</h4>
                                <button type="button" class="btn-outline" style="padding: 3px 9px;" onclick="toggleThemPhong()">Đóng</button>
                            </div>
                            <form method="post" action="<%= ctx %>/quanly/phong" class="inline-form-grid">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="luu">

                                <div class="field-box">
                                    <label>Số phòng *</label>
                                    <input type="text" name="soPhong" placeholder="VD: 302, H03..." required>
                                </div>

                                <div class="field-box">
                                    <label>Tầng</label>
                                    <input type="number" name="tang" min="0" placeholder="VD: 3">
                                </div>

                                <div class="field-box">
                                    <label>Loại phòng *</label>
                                    <select name="loaiPhongId" required>
                                        <option value="">-- Chọn loại phòng --</option>
                                        <c:forEach var="lp" items="${dsLoaiPhong}">
                                            <option value="${lp.id}">
                                                <c:out value="${lp.tenLoai}"/> (<fmt:formatNumber value="${lp.donGia}" pattern="#,##0"/> đ)
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div style="display: flex; gap: 8px;">
                                    <button type="submit" class="btn-primary" style="height: 35px;">Lưu phòng</button>
                                    <button type="button" class="btn-outline" style="height: 35px;" onclick="toggleThemPhong()">Hủy</button>
                                </div>
                            </form>
                        </div>
                        <% } else { %>
                        <div id="boxDoiTrangThai" class="inline-card" style="display: none;">
                            <form method="post" action="<%= baseUrl %>" class="filter-group">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="doiTrangThai">
                                <strong>Đổi trạng thái phòng:</strong>
                                <select name="id" required>
                                    <option value="">-- Chọn phòng --</option>
                                    <c:forEach var="p" items="${dsPhong}">
                                        <c:if test="${p.trangThai != 'DANG_O'}">
                                            <option value="${p.id}">
                                                Phòng ${p.soPhong} (${p.trangThai == 'TRONG' ? 'Trống' : (p.trangThai == 'DANG_DON_DEP' ? 'Đang dọn dẹp' : 'Bảo trì')})
                                            </option>
                                        </c:if>
                                    </c:forEach>
                                </select>
                                <select name="trangThai" required>
                                    <option value="TRONG">Trống</option>
                                    <option value="BAO_TRI">Bảo trì</option>
                                </select>
                                <button type="submit" class="btn-primary">Cập nhật</button>
                                <button type="button" class="btn-outline" onclick="toggleDoiTrangThai()">Đóng</button>
                            </form>
                        </div>
                        <% } %>

                        <p style="font-size: 13px; margin-bottom: 10px;">Tìm thấy <strong>${tongSo}</strong> phòng</p>

                        <table>
                            <thead>
                                <tr>
                                    <th>Số phòng</th>
                                    <th>Tầng</th>
                                    <th>Loại phòng</th>
                                    <th class="num-col">Đơn giá</th>
                                    <th>Trạng thái</th>
                                    <th>Đổi trạng thái</th>
                                    <% if (quanLy) { %>
                                        <th>Thao tác</th>
                                    <% } %>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty dsPhong}">
                                        <tr>
                                            <td colspan="<%= quanLy ? 7 : 6 %>" class="empty">Không tìm thấy phòng phù hợp</td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="p" items="${dsPhong}">
                                            <tr>
                                                <td><strong><c:out value="${p.soPhong}"/></strong></td>
                                                <td>${p.tang != null ? p.tang : '-'}</td>
                                                <td><c:out value="${p.tenLoai}"/></td>
                                                <td class="num-col"><fmt:formatNumber value="${p.donGia}" pattern="#,##0"/> đ</td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${p.trangThai == 'TRONG'}">
                                                            <span class="badge badge-trong">Trống</span>
                                                        </c:when>
                                                        <c:when test="${p.trangThai == 'DANG_O'}">
                                                            <span class="badge badge-dango">Đang ở</span>
                                                        </c:when>
                                                        <c:when test="${p.trangThai == 'DANG_DON_DEP'}">
                                                            <span class="badge badge-dondep">Đang dọn dẹp</span>
                                                        </c:when>
                                                        <c:when test="${p.trangThai == 'BAO_TRI'}">
                                                            <span class="badge badge-baotri">Bảo trì</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span><c:out value="${p.trangThai}"/></span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${p.trangThai == 'DANG_O'}">
                                                            <span class="muted-note">Đổi qua Check-out</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <form method="post" action="<%= baseUrl %>" class="status-form">
                                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                                <input type="hidden" name="action" value="doiTrangThai">
                                                                <input type="hidden" name="id" value="${p.id}">
                                                                <select name="trangThai">
                                                                    <c:if test="${p.trangThai == 'DANG_DON_DEP' || p.trangThai == 'BAO_TRI'}">
                                                                        <option value="TRONG">Trống</option>
                                                                    </c:if>
                                                                    <c:if test="${p.trangThai == 'TRONG' || p.trangThai == 'DANG_DON_DEP'}">
                                                                        <option value="BAO_TRI">Bảo trì</option>
                                                                    </c:if>
                                                                </select>
                                                                <button type="submit" class="btn-outline">Lưu</button>
                                                            </form>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <% if (quanLy) { %>
                                                    <td style="white-space: nowrap;">
                                                        <a href="<%= ctx %>/quanly/phong?action=sua&id=${p.id}" class="btn-outline">Sửa</a>
                                                        <form method="post" action="<%= ctx %>/quanly/phong" style="display:inline;"
                                                              onsubmit="return confirm('Xóa phòng ${p.soPhong}?');">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="xoa">
                                                            <input type="hidden" name="id" value="${p.id}">
                                                            <button type="submit" class="btn-danger">Xóa</button>
                                                        </form>
                                                    </td>
                                                <% } %>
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
                                        <c:param name="loaiPhongId" value="${loaiPhongId}"/>
                                        <c:param name="trangThai" value="${trangThai}"/>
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
            function toggleThemPhong() {
                var box = document.getElementById("boxThemPhong");
                if (box) {
                    var mo = (box.style.display === "none");
                    box.style.display = mo ? "block" : "none";
                    if (mo) {
                        var input = box.querySelector("input[name='soPhong']");
                        if (input) input.focus();
                    }
                }
            }
            function toggleDoiTrangThai() {
                var box = document.getElementById("boxDoiTrangThai");
                if (box) {
                    box.style.display = (box.style.display === "none") ? "block" : "none";
                }
            }
        </script>
    </body>
</html>j7nu