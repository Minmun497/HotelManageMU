<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    User u = (User) session.getAttribute("user");
    boolean quanLy = u != null && "QUAN_LY".equals(u.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");

    String trang = request.getParameter("trang");
    if ("hoadon".equals(trang)) { response.sendRedirect(prefix + "/hoadon"); return; }
    if ("checkin".equals(trang)) { response.sendRedirect(prefix + "/checkin"); return; }
    if ("sodophong".equals(trang)) { response.sendRedirect(prefix + "/sodophong"); return; }
    if ("phong".equals(trang)) { response.sendRedirect(prefix + "/phong"); return; }
    if ("datphong".equals(trang)) { response.sendRedirect(prefix + "/datphong"); return; }
    if ("khachhang".equals(trang)) { response.sendRedirect(prefix + "/khachhang"); return; }
    if ("dichvu".equals(trang)) { response.sendRedirect(prefix + "/dichvu"); return; }
    if ("baocao".equals(trang) && quanLy) { response.sendRedirect(prefix + "/baocao"); return; }
    if ("nhanvien".equals(trang) && quanLy) { response.sendRedirect(prefix + "/nhanvien"); return; }

    String title = quanLy ? "Bảng điều khiển quản lý" : "Quầy lễ tân";
    String tenHienThi = (u != null && u.getTenDangNhap() != null) ? u.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><%= title %> - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2><%= title %></h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><%= tenHienThi %> &bull; <%= quanLy ? "Quản lý" : "Lễ tân" %></span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loiDashboard}">
                <div class="alert-box alert-box--error"><c:out value="${loiDashboard}"/></div>
            </c:if>

            <div class="panel" style="padding: 20px 28px;">
                <div class="toolbar" style="margin-bottom: 0;">
                    <div>
                        <div class="pretitle">Tổng quan vận hành</div>
                        <h3 style="margin-bottom: 0;">Ngày <c:out value="${homNay}"/></h3>
                    </div>
                    <div style="display:flex; gap:10px; flex-wrap:wrap;">
                        <a href="<%= prefix %>/sodophong" class="btn-outline">Mở sơ đồ phòng</a>
                        <% if (quanLy) { %>
                            <a href="<%= prefix %>/baocao" class="btn">Xem báo cáo</a>
                        <% } %>
                    </div>
                </div>
            </div>

            <% if (quanLy) { %>
                <div class="stats">
                    <div class="stat">
                        <div class="num"><c:out value="${phongTrong}"/></div>
                        <div class="label">Phòng trống</div>
                        <div class="note-small"><c:out value="${dangDonDep}"/> dọn dẹp &middot; <c:out value="${baoTri}"/> bảo trì</div>
                    </div>
                    <div class="stat">
                        <div class="num"><c:out value="${dangLuuTru}"/></div>
                        <div class="label">Đang lưu trú / đang dùng</div>
                        <div class="note-small"><c:out value="${soCheckIn}"/> check-in &middot; <c:out value="${soCheckOut}"/> check-out hôm nay</div>
                    </div>
                    <div class="stat">
                        <div class="num"><c:out value="${datPhongChoXacNhan}"/></div>
                        <div class="label">Đặt phòng chờ xác nhận</div>
                        <div class="note-small"><c:out value="${giaHanChoXacNhan}"/> yêu cầu gia hạn chờ duyệt</div>
                    </div>
                    <div class="stat">
                        <fmt:formatNumber value="${doanhThuHomNay}" pattern="#,##0" var="dtHomNayStr"/>
                        <div class="num"><c:out value="${dtHomNayStr}"/> đ</div>
                        <div class="label">Doanh thu hôm nay</div>
                        <div class="note-small">Không trừ tiền cọc</div>
                    </div>
                </div>

                <div class="panel">
                    <div class="pretitle">Tài chính trong ngày</div>
                    <h3>Chi tiết doanh thu hôm nay</h3>
                    <div class="revenue-breakdown">
                        <div class="mini-stat">
                            <div class="num"><c:out value="${chiTietDoanhThu.soHoaDon}"/></div>
                            <div class="label">Số hóa đơn đã thanh toán</div>
                        </div>
                        <div class="mini-stat">
                            <fmt:formatNumber value="${chiTietDoanhThu.tienPhong}" pattern="#,##0" var="dtPhongStr"/>
                            <div class="num"><c:out value="${dtPhongStr}"/> đ</div>
                            <div class="label">Tiền phòng</div>
                        </div>
                        <div class="mini-stat">
                            <fmt:formatNumber value="${chiTietDoanhThu.tienDichVu}" pattern="#,##0" var="dtDvStr"/>
                            <div class="num"><c:out value="${dtDvStr}"/> đ</div>
                            <div class="label">Tiền dịch vụ</div>
                        </div>
                        <div class="mini-stat">
                            <fmt:formatNumber value="${chiTietDoanhThu.giamGia}" pattern="#,##0" var="dtGiamStr"/>
                            <div class="num"><c:out value="${dtGiamStr}"/> đ</div>
                            <div class="label">Giảm giá</div>
                        </div>
                    </div>
                </div>

                <div class="two-col-panels">
                    <div class="panel">
                        <h3>Phòng ở (qua đêm)</h3>
                        <div class="room-grid">
                            <div class="mini-stat"><div class="num"><c:out value="${phongO.tong}"/></div><div class="label">Tổng số</div></div>
                            <div class="mini-stat"><div class="num"><c:out value="${phongO.trong}"/></div><div class="label">Trống</div></div>
                            <div class="mini-stat"><div class="num"><c:out value="${phongO.dangO}"/></div><div class="label">Đang ở</div></div>
                            <div class="mini-stat"><div class="num"><c:out value="${phongO.dangDonDep}"/></div><div class="label">Đang dọn dẹp</div></div>
                            <div class="mini-stat"><div class="num"><c:out value="${phongO.baoTri}"/></div><div class="label">Bảo trì</div></div>
                        </div>
                    </div>
                    <div class="panel">
                        <h3>Phòng họp (theo giờ)</h3>
                        <div class="room-grid">
                            <div class="mini-stat"><div class="num"><c:out value="${phongHop.tong}"/></div><div class="label">Tổng số</div></div>
                            <div class="mini-stat"><div class="num"><c:out value="${phongHop.trong}"/></div><div class="label">Trống</div></div>
                            <div class="mini-stat"><div class="num"><c:out value="${phongHop.dangO}"/></div><div class="label">Đang sử dụng</div></div>
                            <div class="mini-stat"><div class="num"><c:out value="${phongHop.dangDonDep}"/></div><div class="label">Đang dọn dẹp</div></div>
                            <div class="mini-stat"><div class="num"><c:out value="${phongHop.baoTri}"/></div><div class="label">Bảo trì</div></div>
                        </div>
                    </div>
                </div>
            <% } else { %>
                <div class="stats">
                    <div class="stat">
                        <div class="num"><c:out value="${checkInHomNay}"/></div>
                        <div class="label">Khách check-in hôm nay</div>
                    </div>
                    <div class="stat">
                        <div class="num"><c:out value="${checkOutHomNay}"/></div>
                        <div class="label">Khách check-out hôm nay</div>
                    </div>
                    <div class="stat">
                        <div class="num"><c:out value="${datPhongChoXacNhan}"/></div>
                        <div class="label">Đặt phòng chờ xác nhận</div>
                    </div>
                    <div class="stat">
                        <div class="num"><c:out value="${giaHanChoXacNhan}"/></div>
                        <div class="label">Gia hạn chờ xác nhận</div>
                    </div>
                </div>
                <div class="panel">
                    <h3>Tình trạng phòng hiện tại</h3>
                    <div class="room-grid">
                        <div class="mini-stat"><div class="num"><c:out value="${phongTrong}"/></div><div class="label">Phòng trống</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${dangLuuTru}"/></div><div class="label">Đang ở / đang dùng</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${dangDonDep}"/></div><div class="label">Đang dọn dẹp</div></div>
                        <div class="mini-stat"><div class="num"><c:out value="${baoTri}"/></div><div class="label">Bảo trì</div></div>
                    </div>
                </div>
            <% } %>

            <div class="panel">
                <h3>Thao tác nhanh</h3>
                <div class="quick">
                    <a href="<%= prefix %>/sodophong">Sơ đồ phòng</a>
                    <a href="<%= prefix %>/datphong">Tạo đặt phòng</a>
                    <a href="<%= prefix %>/checkin">Check-in / Check-out</a>
                    <a href="<%= prefix %>/khachhang">Thêm khách hàng</a>
                    <a href="<%= prefix %>/hoadon">Tạo hoá đơn</a>
                    <% if (quanLy) { %>
                        <a href="<%= prefix %>/baocao">Báo cáo doanh thu</a>
                    <% } %>
                </div>
            </div>

            <div class="panel">
                <div class="toolbar" style="margin-bottom: 14px;">
                    <div>
                        <div class="pretitle">Hoạt động mới nhất</div>
                        <h3 style="margin-bottom: 0;">Đặt phòng gần đây</h3>
                    </div>
                    <a href="<%= prefix %>/datphong" class="btn-outline">Xem tất cả &raquo;</a>
                </div>
                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>Mã</th>
                                <th>Khách hàng</th>
                                <th>Phòng</th>
                                <th>Ngày đến</th>
                                <th>Ngày đi</th>
                                <th>Nguồn</th>
                                <th>Trạng thái</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsDatPhongGanDay}">
                                    <tr><td colspan="7" class="empty">Chưa có dữ liệu đặt phòng</td></tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="dp" items="${dsDatPhongGanDay}">
                                        <tr>
                                            <td><strong>#${dp.id}</strong></td>
                                            <td>
                                                <strong><c:out value="${dp.hoTen}"/></strong>
                                                <c:if test="${not empty dp.sdt}">
                                                    <span class="sub-meta"><c:out value="${dp.sdt}"/></span>
                                                </c:if>
                                            </td>
                                            <td>
                                                <strong><c:out value="${dp.soPhong}"/></strong>
                                                <span class="sub-meta"><c:out value="${dp.tenLoai}"/></span>
                                            </td>
                                            <td>
                                                <c:if test="${dp.ngayDen != null}">
                                                    <fmt:formatDate value="${dp.ngayDen}" pattern="dd/MM/yyyy HH:mm"/>
                                                </c:if>
                                            </td>
                                            <td>
                                                <c:if test="${dp.ngayDi != null}">
                                                    <fmt:formatDate value="${dp.ngayDi}" pattern="dd/MM/yyyy HH:mm"/>
                                                </c:if>
                                            </td>
                                            <td>
                                                <span class="badge b-src">
                                                    <c:choose>
                                                        <c:when test="${dp.nguon == 'ONLINE'}">Online</c:when>
                                                        <c:when test="${dp.nguon == 'TRUC_TIEP'}">Trực tiếp</c:when>
                                                        <c:otherwise><c:out value="${dp.nguon}"/></c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${dp.trangThai == 'CHO_XAC_NHAN'}"><span class="badge b-wait">Chờ xác nhận</span></c:when>
                                                    <c:when test="${dp.trangThai == 'DA_XAC_NHAN'}"><span class="badge b-ok">Đã xác nhận</span></c:when>
                                                    <c:when test="${dp.trangThai == 'DA_NHAN_PHONG'}"><span class="badge b-in">Đang lưu trú</span></c:when>
                                                    <c:when test="${dp.trangThai == 'DA_TRA_PHONG'}"><span class="badge b-out">Đã trả phòng</span></c:when>
                                                    <c:when test="${dp.trangThai == 'DA_HUY'}"><span class="badge b-cancel">Đã hủy</span></c:when>
                                                    <c:otherwise><span class="badge b-out"><c:out value="${dp.trangThai}"/></span></c:otherwise>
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

</div>
</body>
</html>
