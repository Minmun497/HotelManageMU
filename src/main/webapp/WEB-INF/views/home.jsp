<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    User u = (User) session.getAttribute("user");
    boolean quanLy = u != null && "QUAN_LY".equals(u.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
    String home = prefix + "/home";

    String trang = request.getParameter("trang");
    if ("phong".equals(trang)) {
        response.sendRedirect(prefix + "/phong");
        return;
    }
    if ("datphong".equals(trang)) {
        response.sendRedirect(prefix + "/datphong");
        return;
    }
    if ("checkin".equals(trang)) {
        response.sendRedirect(prefix + "/checkin");
        return;
    }
    if ("khachhang".equals(trang)) {
        response.sendRedirect(prefix + "/khachhang");
        return;
    }
    if ("dichvu".equals(trang)) {
        response.sendRedirect(prefix + "/dichvu");
        return;
    }
    if ("hoadon".equals(trang)) {
        response.sendRedirect(prefix + "/hoadon");
        return;
    }
    if ("nhanvien".equals(trang) && quanLy) {
        response.sendRedirect(prefix + "/nhanvien");
        return;
    }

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

    String title = quanLy ? "Bảng điều khiển quản lý" : "Quầy lễ tân";
%>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <title><%= title %> - YOU'LL NEVER WALK ALONE HOTEL</title>
        <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
        <style>
            .badge {
                display: inline-block;
                padding: 4px 10px;
                border-radius: 999px;
                font-size: 12px;
                font-weight: 600;
            }
            .badge-cho { background: #fef3c7; color: #92400e; }
            .badge-xacnhan { background: #e0f2fe; color: #075985; }
            .badge-dango { background: #dbeafe; color: #1e40af; }
            .badge-datra { background: #dcfce7; color: #166534; }
            .badge-huy { background: #fee2e2; color: #991b1b; }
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
                    String linkMenu = home;
                    if ("phong".equals(m[0])) linkMenu = prefix + "/phong";
                    if ("datphong".equals(m[0])) linkMenu = prefix + "/datphong";
                    if ("checkin".equals(m[0])) linkMenu = prefix + "/checkin";
                    if ("khachhang".equals(m[0])) linkMenu = prefix + "/khachhang";
                    if ("dichvu".equals(m[0])) linkMenu = prefix + "/dichvu";
                    if ("hoadon".equals(m[0])) linkMenu = prefix + "/hoadon";
                    if ("nhanvien".equals(m[0])) linkMenu = prefix + "/nhanvien";
                %>
                    <a href="<%= linkMenu %>" class="<%= "tongquan".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
                <% } %>
            </aside>

            <div class="main">
                <div class="topbar">
                    <h2><%= title %></h2>
                    <div class="user">
                        <span><%= u != null ? u.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                        <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
                    </div>
                </div>

                <div class="content">

                    <% if (quanLy) { %>
                    <div class="stats">
                        <div class="stat">
                            <div class="num">${phongTrong != null ? phongTrong : 0}</div>
                            <div class="label">Phòng trống</div>
                        </div>
                        <div class="stat">
                            <div class="num">${dangLuuTru != null ? dangLuuTru : 0}</div>
                            <div class="label">Đang lưu trú</div>
                        </div>
                        <div class="stat">
                            <div class="num">${datPhongChoXacNhan != null ? datPhongChoXacNhan : 0}</div>
                            <div class="label">Đặt phòng chờ xác nhận</div>
                        </div>
                        <div class="stat">
                            <div class="num"><fmt:formatNumber value="${doanhThuHomNay != null ? doanhThuHomNay : 0}" pattern="#,##0"/> đ</div>
                            <div class="label">Doanh thu hôm nay</div>
                        </div>
                    </div>
                    <% } else { %>
                    <div class="stats">
                        <div class="stat">
                            <div class="num">${checkInHomNay != null ? checkInHomNay : 0}</div>
                            <div class="label">Khách check-in hôm nay</div>
                        </div>
                        <div class="stat">
                            <div class="num">${checkOutHomNay != null ? checkOutHomNay : 0}</div>
                            <div class="label">Khách check-out hôm nay</div>
                        </div>
                        <div class="stat">
                            <div class="num">${datPhongChoXacNhan != null ? datPhongChoXacNhan : 0}</div>
                            <div class="label">Yêu cầu chờ xác nhận</div>
                        </div>
                    </div>
                    <% } %>

                    <div class="panel">
                        <h3>Thao tác nhanh</h3>
                        <div class="quick">
                            <a href="<%= prefix %>/datphong">Tạo đặt phòng</a>
                            <a href="<%= prefix %>/checkin">Check-in</a>
                            <a href="<%= prefix %>/checkin">Check-out</a>
                            <a href="<%= prefix %>/khachhang">Thêm khách hàng</a>
                            <a href="<%= prefix %>/hoadon">Tạo hoá đơn</a>
                        </div>
                    </div>

                    <div class="panel">
                        <h3>Đặt phòng gần đây</h3>
                        <table>
                            <thead>
                                <tr>
                                    <th>Mã</th>
                                    <th>Khách hàng</th>
                                    <th>Phòng</th>
                                    <th>Ngày đến</th>
                                    <th>Trạng thái</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty dsDatPhongGanDay}">
                                        <tr><td colspan="5" class="empty">Chưa có dữ liệu</td></tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="dp" items="${dsDatPhongGanDay}">
                                            <tr>
                                                <td><strong>#${dp.id}</strong></td>
                                                <td><c:out value="${dp.hoTen}"/></td>
                                                <td>Phòng <c:out value="${dp.soPhong}"/></td>
                                                <td><fmt:formatDate value="${dp.ngayDen}" pattern="dd/MM/yyyy HH:mm"/></td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${dp.trangThai == 'CHO_XAC_NHAN'}">
                                                            <span class="badge badge-cho">Chờ xác nhận</span>
                                                        </c:when>
                                                        <c:when test="${dp.trangThai == 'DA_XAC_NHAN'}">
                                                            <span class="badge badge-xacnhan">Đã xác nhận</span>
                                                        </c:when>
                                                        <c:when test="${dp.trangThai == 'DA_NHAN_PHONG'}">
                                                            <span class="badge badge-dango">Đang lưu trú</span>
                                                        </c:when>
                                                        <c:when test="${dp.trangThai == 'DA_TRA_PHONG'}">
                                                            <span class="badge badge-datra">Đã trả phòng</span>
                                                        </c:when>
                                                        <c:when test="${dp.trangThai == 'HUY'}">
                                                            <span class="badge badge-huy">Đã hủy</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span><c:out value="${dp.trangThai}"/></span>
                                                        </c:otherwise>
                                                    </c:choose>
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