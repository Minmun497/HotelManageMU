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
    <title>Gọi dịch vụ - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .inline-group { display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
        .inline-group select, .form-grid input, .form-grid select {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
        }
        .btn-outline {
            padding: 7px 14px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 13px; background: #faf7f2;
            display: inline-block;
        }
        .btn-outline:hover { background: #efe8de; }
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
        .alert-loi { color: #b91c1c; background: #fdf2f2; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #f5c2c2; }
        .alert-ok { color: #166534; background: #f0fdf4; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #bbf7d0; }
        .total-row td { background: #faf7f2; font-size: 15px; color: #2c1e16; border-top: 2px solid #d8cfc4; }
    </style>
</head>
<body>
<div class="app">

    <aside class="sidebar">
        <div class="brand">
            <h1>YOU'LL NEVER WALK ALONE </h1>
            <span>HOTEL</span>
        </div>
        <c:set var="navCtx" value="${pageContext.request.contextPath}"/>
        <c:set var="navRole" value="${sessionScope.user != null ? sessionScope.user.vaiTro : ''}"/>
        <c:choose>
            <c:when test="${navRole == 'QUAN_LY'}">
                <a href="${navCtx}/quanly/home?trang=tongquan">Dashboard</a>
                <a href="${navCtx}/quanly/phong">Phòng</a>
                <a href="${navCtx}/quanly/datphong">Đặt phòng</a>
                <a href="${navCtx}/quanly/home?trang=checkin">Check-in / Check-out</a>
                <a href="${navCtx}/quanly/khachhang">Khách hàng</a>
                <a href="${navCtx}/quanly/dichvu" class="active">Dịch vụ</a>
                <a href="${navCtx}/quanly/home?trang=hoadon">Hoá đơn</a>
                <a href="${navCtx}/quanly/home?trang=nhanvien">Nhân viên</a>
            </c:when>
            <c:when test="${navRole == 'LE_TAN'}">
                <a href="${navCtx}/letan/home?trang=tongquan">Trang chủ</a>
                <a href="${navCtx}/letan/phong">Phòng</a>
                <a href="${navCtx}/letan/datphong">Đặt phòng</a>
                <a href="${navCtx}/letan/home?trang=checkin">Check-in / Check-out</a>
                <a href="${navCtx}/letan/khachhang">Khách hàng</a>
                <a href="${navCtx}/letan/dichvu" class="active">Dịch vụ</a>
                <a href="${navCtx}/letan/home?trang=hoadon">Hoá đơn</a>
            </c:when>
            <c:when test="${navRole == 'KHACH_HANG'}">
                <a href="${navCtx}/khach/home">Trang chủ</a>
                <a href="${navCtx}/khach/phongtrong">Tìm phòng trống</a>
                <a href="${navCtx}/khach/datphong">Đặt phòng của tôi</a>
                <a href="${navCtx}/khach/hoso">Hồ sơ</a>
                <a href="${navCtx}/logout">Đăng xuất</a>
            </c:when>
            <c:otherwise>
                <a href="${navCtx}/logout">Đăng xuất</a>
            </c:otherwise>
        </c:choose>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Gọi dịch vụ cho phòng đang ở</h2>
            <div class="user">
                <span><c:out value="${sessionScope.user.tenDangNhap}"/> (<c:choose><c:when test="${navRole == 'QUAN_LY'}">Quản lý</c:when><c:when test="${navRole == 'LE_TAN'}">Lễ tân</c:when><c:when test="${navRole == 'KHACH_HANG'}">Khách hàng</c:when><c:otherwise>Không xác định</c:otherwise></c:choose>)</span>
                <a href="${navCtx}/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>
            <c:if test="${param.ok == '1'}">
                <div class="alert-ok">Đã cập nhật dịch vụ thành công!</div>
            </c:if>

            <!-- CHỌN PHÒNG ĐANG LƯU TRÚ -->
            <div class="panel">
                <div class="toolbar" style="flex-wrap: wrap; gap: 12px;">
                    <form action="${base}" method="get" class="inline-group">
                        <label style="font-size: 14px; font-weight: 600; color: #4a3525;">Phòng đang có khách:</label>
                        <select name="datPhongId">
                            <option value="">-- Chọn phòng --</option>
                            <c:forEach var="b" items="${dsDangO}">
                                <option value="${b.id}" ${booking.id == b.id ? 'selected' : ''}>
                                    Phòng ${b.soPhong} - <c:out value="${b.tenKhach}"/>
                                </option>
                            </c:forEach>
                        </select>
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Chọn</button>
                    </form>

                    <a href="<%= ctx + (quanLy ? "/quanly" : "/letan") + "/datphong" %>" class="btn-outline">&laquo; Về danh sách đặt phòng</a>
                </div>
            </div>

            <c:if test="${booking != null}">
                <!-- FORM THÊM DỊCH VỤ CHO PHÒNG -->
                <div class="panel form-card">
                    <h3>Thêm dịch vụ &mdash; Phòng ${booking.soPhong} (<c:out value="${booking.tenKhach}"/>)</h3>
                    <form action="${base}" method="post">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="them">
                        <input type="hidden" name="datPhongId" value="${booking.id}">

                        <div class="form-grid">
                            <div class="form-field">
                                <label>Dịch vụ *</label>
                                <select name="dichVuId">
                                    <option value="0">-- Chọn dịch vụ --</option>
                                    <c:forEach var="v" items="${dsDichVu}">
                                        <option value="${v.id}" ${dichVuChon == v.id ? 'selected' : ''}>
                                            <c:out value="${v.tenDichVu}"/> (${v.donGia})
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="form-field">
                                <label>Số lượng *</label>
                                <input type="text" name="soLuong" value="<c:out value='${empty soLuongNhap ? 1 : soLuongNhap}'/>">
                            </div>

                            <div class="form-field">
                                <label>Ghi chú</label>
                                <input type="text" name="ghiChu" placeholder="VD: Giao lên phòng lúc 7h..." value="<c:out value='${ghiChuNhap}'/>">
                            </div>
                        </div>

                        <div style="margin-top: 8px;">
                            <button type="submit" class="btn-sm" style="cursor: pointer;">+ Thêm dịch vụ</button>
                        </div>
                    </form>
                </div>

                <!-- DANH SÁCH DỊCH VỤ ĐÃ GỌI -->
                <div class="panel">
                    <h3>Dịch vụ đã gọi</h3>
                    <c:choose>
                        <c:when test="${empty dsSuDung}">
                            <p style="color: #7c6a5a; font-size: 14px; margin: 0;">Chưa gọi dịch vụ nào cho phòng này.</p>
                        </c:when>
                        <c:otherwise>
                            <table>
                                <tr>
                                    <th>Dịch vụ</th>
                                    <th>Số lượng</th>
                                    <th>Đơn giá</th>
                                    <th>Thành tiền</th>
                                    <th>Ngày</th>
                                    <th>Ghi chú</th>
                                    <th style="width: 90px;">Thao tác</th>
                                </tr>
                                <c:forEach var="u" items="${dsSuDung}">
                                    <tr>
                                        <td><strong><c:out value="${u.tenDichVu}"/></strong></td>
                                        <td>${u.soLuong}</td>
                                        <td>${u.donGia}</td>
                                        <td>${u.thanhTien}</td>
                                        <td>${u.ngaySuDung}</td>
                                        <td><c:out value="${u.ghiChu}"/></td>
                                        <td>
                                            <form action="${base}" method="post" style="display:inline"
                                                  onsubmit="return confirm('Xóa dòng dịch vụ này?')">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="xoa">
                                                <input type="hidden" name="datPhongId" value="${booking.id}">
                                                <input type="hidden" name="id" value="${u.id}">
                                                <button type="submit" class="btn-danger-sm">Xóa</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <tr class="total-row">
                                    <td colspan="3"><strong>Tổng dịch vụ</strong></td>
                                    <td colspan="4"><strong>${tongDichVu}</strong></td>
                                </tr>
                            </table>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:if>

        </div>
    </div>

</div>
</body>
</html>