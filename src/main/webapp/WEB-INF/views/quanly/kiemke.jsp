<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
    String home = prefix + "/home";
    String baseAttr = (String) request.getAttribute("base");
    String hoaDonBase = (baseAttr != null) ? baseAttr.replace("kiemke", "hoadon") : (prefix + "/hoadon");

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
    <title>Kiểm kê thiết bị khi trả phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .btn-outline {
            padding: 7px 14px;
            border: 1px solid #b8926a;
            border-radius: 6px;
            color: #6e5034;
            text-decoration: none;
            font-size: 13px;
            background: #faf7f2;
            display: inline-block;
        }
        .btn-outline:hover { background: #efe8de; }
        .alert-loi {
            color: #b91c1c;
            background: #fdf2f2;
            padding: 10px 14px;
            border-radius: 6px;
            margin-bottom: 14px;
            border: 1px solid #f5c2c2;
        }
        .inline-form {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
        }
        .inline-form select,
        .inline-form input[type="text"] {
            padding: 7px 10px;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            font-size: 14px;
            background: #fff;
            color: #2c1e16;
        }
        .inline-form input[type="text"] {
            min-width: 240px;
            flex: 1;
        }
        .meta-info {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            font-size: 14px;
            color: #4a3525;
        }
    </style>
</head>
<body>
<div class="app">

    <aside class="sidebar">
        <div class="brand">
            <h1>YOU'LL NEVER WALK ALONE</h1>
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
                <a href="${navCtx}/quanly/dichvu">Dịch vụ</a>
                <a href="${navCtx}/quanly/home?trang=hoadon" class="active">Hoá đơn</a>
                <a href="${navCtx}/quanly/home?trang=nhanvien">Nhân viên</a>
            </c:when>
            <c:when test="${navRole == 'LE_TAN'}">
                <a href="${navCtx}/letan/home?trang=tongquan">Trang chủ</a>
                <a href="${navCtx}/letan/phong">Phòng</a>
                <a href="${navCtx}/letan/datphong">Đặt phòng</a>
                <a href="${navCtx}/letan/home?trang=checkin">Check-in / Check-out</a>
                <a href="${navCtx}/letan/khachhang">Khách hàng</a>
                <a href="${navCtx}/letan/dichvu">Dịch vụ</a>
                <a href="${navCtx}/letan/home?trang=hoadon" class="active">Hoá đơn</a>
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
            <h2>Kiểm kê thiết bị khi trả phòng</h2>
            <div class="user">
                <span><c:out value="${sessionScope.user.tenDangNhap}"/> (<c:choose><c:when test="${navRole == 'QUAN_LY'}">Quản lý</c:when><c:when test="${navRole == 'LE_TAN'}">Lễ tân</c:when><c:when test="${navRole == 'KHACH_HANG'}">Khách hàng</c:when><c:otherwise>Không xác định</c:otherwise></c:choose>)</span>
                <a href="${navCtx}/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">
            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>

            <div class="panel">
                <div class="toolbar">
                    <div class="meta-info">
                        <c:if test="${not empty booking}">
                            <span>Đơn đặt phòng: <strong>#<c:out value="${booking.id}"/></strong></span>
                            <c:if test="${not empty phong}">
                                <span>Phòng: <strong><c:out value="${phong.soPhong}"/></strong></span>
                            </c:if>
                        </c:if>
                    </div>
                    <c:choose>
                        <c:when test="${not empty booking}">
                            <a href="<%= hoaDonBase %>?datPhongId=${booking.id}" class="btn-outline">&laquo; Quay lại hóa đơn</a>
                        </c:when>
                        <c:otherwise>
                            <a href="<%= hoaDonBase %>" class="btn-outline">&laquo; Quay lại hóa đơn</a>
                        </c:otherwise>
                    </c:choose>
                </div>

                <c:if test="${not empty booking}">
                    <table>
                        <tr>
                            <th>Tên thiết bị</th>
                            <th style="width: 100px;">Số lượng</th>
                            <th>Tình trạng / Ghi chú / Lưu</th>
                        </tr>
                        <c:choose>
                            <c:when test="${empty dsThietBiPhong}">
                                <tr>
                                    <td colspan="3" class="empty">Phòng chưa có thiết bị nào.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="dong" items="${dsThietBiPhong}">
                                    <c:set var="tinhTrangHienTai" value="${dong.id == loiId ? tinhTrangNhap : dong.tinhTrang}"/>
                                    <c:set var="ghiChuHienTai" value="${dong.id == loiId ? ghiChuNhap : dong.ghiChu}"/>
                                    <tr>
                                        <td><strong><c:out value="${dong.tenThietBi}"/></strong></td>
                                        <td><c:out value="${dong.soLuong}"/></td>
                                        <td>
                                            <form action="<c:out value='${base}'/>" method="post" class="inline-form">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="datPhongId" value="${booking.id}">
                                                <input type="hidden" name="id" value="${dong.id}">
                                                <input type="hidden" name="action" value="luu">
                                                <select name="tinhTrang">
                                                    <option value="TOT" ${tinhTrangHienTai == 'TOT' ? 'selected' : ''}>Tốt</option>
                                                    <option value="HONG" ${tinhTrangHienTai == 'HONG' ? 'selected' : ''}>Hỏng</option>
                                                    <option value="DANG_SUA" ${tinhTrangHienTai == 'DANG_SUA' ? 'selected' : ''}>Đang sửa</option>
                                                </select>
                                                <input type="text" name="ghiChu" maxlength="255"
                                                       placeholder="Ghi chú tình trạng..."
                                                       value="<c:out value='${ghiChuHienTai}'/>">
                                                <button type="submit" class="btn-sm" style="border:none; cursor:pointer; margin-left:0;">Lưu</button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </table>
                </c:if>
            </div>
        </div>
    </div>

</div>
</body>
</html>
