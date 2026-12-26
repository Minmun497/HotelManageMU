<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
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
        <title>Quản lý loại phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
        <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
        <style>
            .toolbar-bar {
                display: flex;
                flex-wrap: wrap;
                gap: 10px;
                align-items: center;
                justify-content: space-between;
                margin-bottom: 16px;
            }
            .btn-group {
                display: flex;
                flex-wrap: wrap;
                gap: 8px;
                align-items: center;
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
                grid-template-columns: repeat(auto-fit, minmax(170px, 1fr));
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
            .badge-dem { background: #dbeafe; color: #1e40af; }
            .badge-gio { background: #fef3c7; color: #92400e; }
            .alert-error {
                background: #fdf2f2;
                color: #991b1b;
                padding: 10px 14px;
                border-radius: 6px;
                margin-bottom: 14px;
                border: 1px solid #f5c2c2;
                font-size: 13px;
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
                    <h2>Quản lý loại phòng</h2>
                    <div class="user">
                        <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (Quản lý)</span>
                        <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
                    </div>
                </div>

                <div class="content">
                    <div class="panel">

                        <c:if test="${not empty loi}">
                            <div class="alert-error"><c:out value="${loi}"/></div>
                        </c:if>

                        <div class="toolbar-bar">
                            <div class="btn-group">
                                <a href="<%= prefix %>/phong" class="btn-outline">&laquo; Về quản lý phòng</a>
                            </div>
                            <div class="btn-group">
                                <button type="button" class="btn-primary" onclick="toggleThemLoai()">+ Thêm loại phòng</button>
                            </div>
                        </div>

                        <div id="boxThemLoai" class="inline-card" style="display: none;">
                            <div class="inline-card-header">
                                <h4>Thêm loại phòng mới</h4>
                                <button type="button" class="btn-outline" style="padding: 3px 9px;" onclick="toggleThemLoai()">Đóng</button>
                            </div>
                            <form method="post" action="<%= baseUrl %>" class="inline-form-grid">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="action" value="luu">

                                <div class="field-box">
                                    <label>Tên loại phòng *</label>
                                    <input type="text" name="tenLoai" placeholder="VD: Phòng VIP..." required>
                                </div>

                                <div class="field-box">
                                    <label>Hình thức thuê *</label>
                                    <select name="hinhThuc" required>
                                        <option value="QUA_DEM">Qua đêm</option>
                                        <option value="THEO_GIO">Theo giờ</option>
                                    </select>
                                </div>

                                <div class="field-box">
                                    <label>Đơn giá (VNĐ) *</label>
                                    <input type="number" name="donGia" min="0" step="1000" placeholder="VD: 500000" required>
                                </div>

                                <div class="field-box">
                                    <label>Sức chứa (người) *</label>
                                    <input type="number" name="sucChua" min="1" value="2" required>
                                </div>

                                <div class="field-box">
                                    <label>Mô tả</label>
                                    <input type="text" name="moTa" placeholder="VD: 1 giường đôi, ban công...">
                                </div>

                                <div style="display: flex; gap: 8px;">
                                    <button type="submit" class="btn-primary" style="height: 35px;">Lưu loại phòng</button>
                                    <button type="button" class="btn-outline" style="height: 35px;" onclick="toggleThemLoai()">Hủy</button>
                                </div>
                            </form>
                        </div>

                        <table>
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Tên loại</th>
                                    <th>Hình thức</th>
                                    <th class="num-col">Đơn giá</th>
                                    <th>Sức chứa</th>
                                    <th>Mô tả</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty dsLoaiPhong}">
                                        <tr>
                                            <td colspan="7" class="empty">Chưa có loại phòng nào</td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="lp" items="${dsLoaiPhong}">
                                            <tr>
                                                <td><strong>#${lp.id}</strong></td>
                                                <td><strong><c:out value="${lp.tenLoai}"/></strong></td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${lp.hinhThuc == 'QUA_DEM'}">
                                                            <span class="badge badge-dem">Qua đêm</span>
                                                        </c:when>
                                                        <c:when test="${lp.hinhThuc == 'THEO_GIO'}">
                                                            <span class="badge badge-gio">Theo giờ</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span><c:out value="${lp.hinhThuc}"/></span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="num-col"><fmt:formatNumber value="${lp.donGia}" pattern="#,##0"/> đ</td>
                                                <td>${lp.sucChua} người</td>
                                                <td><c:out value="${not empty lp.moTa ? lp.moTa : '-'}"/></td>
                                                <td style="white-space: nowrap;">
                                                    <a href="<%= baseUrl %>?action=sua&id=${lp.id}" class="btn-outline">Sửa</a>
                                                    <form method="post" action="<%= baseUrl %>" style="display:inline;"
                                                          data-ten-loai="<c:out value='${lp.tenLoai}'/>"
                                                          onsubmit="return confirm('Xóa loại phòng ' + this.dataset.tenLoai + '?');">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="xoa">
                                                        <input type="hidden" name="id" value="${lp.id}">
                                                        <button type="submit" class="btn-danger">Xóa</button>
                                                    </form>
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
            function toggleThemLoai() {
                var box = document.getElementById("boxThemLoai");
                if (box) {
                    var mo = (box.style.display === "none");
                    box.style.display = mo ? "block" : "none";
                    if (mo) {
                        var input = box.querySelector("input[name='tenLoai']");
                        if (input) input.focus();
                    }
                }
            }
        </script>
    </body>
</html>