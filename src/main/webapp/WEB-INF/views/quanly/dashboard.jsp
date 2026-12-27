<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User u = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";
    String tenHienThi = (u != null && u.getTenDangNhap() != null) ? u.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "Q";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Dashboard - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=3">
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Dashboard</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; Quản lý</span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">
            <div class="panel" style="padding: 20px 26px;">
                <div class="toolbar" style="margin-bottom: 0;">
                    <div>
                        <div class="pretitle">Tổng quan vận hành</div>
                        <h3 style="margin-bottom: 0;">Ngày <c:out value="${homNay}"/></h3>
                    </div>
                    <div style="display:flex; gap:10px; flex-wrap:wrap;">
                        <a href="<%= prefix %>/sodophong" class="btn-outline-ynwa">Mở sơ đồ phòng</a>
                        <a href="<%= prefix %>/baocao" class="btn-primary-ynwa">Xem báo cáo</a>
                    </div>
                </div>
            </div>

            <div class="stats">
                <div class="stat">
                    <div class="num"><c:out value="${soCheckIn}"/></div>
                    <div class="label">Check-in hôm nay</div>
                </div>
                <div class="stat">
                    <div class="num"><c:out value="${soCheckOut}"/></div>
                    <div class="label">Check-out hôm nay</div>
                </div>
                <div class="stat">
                    <fmt:formatNumber value="${doanhThuHomNay.doanhThu}" pattern="#,##0" var="dtTongStr"/>
                    <div class="num"><c:out value="${dtTongStr}"/> đ</div>
                    <div class="label">Doanh thu hôm nay</div>
                    <div class="note-small">Không trừ tiền cọc</div>
                </div>
            </div>

            <div class="panel">
                <div class="pretitle">Tài chính trong ngày</div>
                <h3>Chi tiết doanh thu hôm nay</h3>
                <div class="revenue-breakdown">
                    <div class="mini-stat">
                        <div class="num"><c:out value="${doanhThuHomNay.soHoaDon}"/></div>
                        <div class="label">Số hóa đơn</div>
                    </div>
                    <div class="mini-stat">
                        <fmt:formatNumber value="${doanhThuHomNay.tienPhong}" pattern="#,##0" var="dtPhongStr"/>
                        <div class="num"><c:out value="${dtPhongStr}"/> đ</div>
                        <div class="label">Tiền phòng</div>
                    </div>
                    <div class="mini-stat">
                        <fmt:formatNumber value="${doanhThuHomNay.tienDichVu}" pattern="#,##0" var="dtDvStr"/>
                        <div class="num"><c:out value="${dtDvStr}"/> đ</div>
                        <div class="label">Tiền dịch vụ</div>
                    </div>
                    <div class="mini-stat">
                        <fmt:formatNumber value="${doanhThuHomNay.giamGia}" pattern="#,##0" var="dtGiamStr"/>
                        <div class="num"><c:out value="${dtGiamStr}"/> đ</div>
                        <div class="label">Giảm giá</div>
                    </div>
                </div>
            </div>

            <div class="two-col-panels">
                <div class="panel">
                    <h3>Phòng ở</h3>
                    <div class="room-grid">
                        <div class="mini-stat"><div class="num"><c:out value="${phongO.tong}"/></div><div class="label">Tổng số phòng</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${phongO.trong}"/></div><div class="label">Trống</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${phongO.dangO}"/></div><div class="label">Đang ở</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${phongO.dangDonDep}"/></div><div class="label">Đang dọn dẹp</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${phongO.baoTri}"/></div><div class="label">Bảo trì</div></div>
                    </div>
                </div>

                <div class="panel">
                    <h3>Phòng họp</h3>
                    <div class="room-grid">
                        <div class="mini-stat"><div class="num"><c:out value="${phongHop.tong}"/></div><div class="label">Tổng số phòng</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${phongHop.trong}"/></div><div class="label">Trống</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${phongHop.dangO}"/></div><div class="label">Đang sử dụng</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${phongHop.dangDonDep}"/></div><div class="label">Đang dọn dẹp</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${phongHop.baoTri}"/></div><div class="label">Bảo trì</div></div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>
</body>
</html>
