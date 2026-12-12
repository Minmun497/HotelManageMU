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
    <title>Hóa đơn #${hoaDon.id} - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .btn-outline {
            padding: 7px 14px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 13px; background: #faf7f2;
            display: inline-block;
        }
        .btn-outline:hover { background: #efe8de; }
        .alert-loi { color: #b91c1c; background: #fdf2f2; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #f5c2c2; }
        .alert-ok { color: #166534; background: #f0fdf4; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #bbf7d0; }
        .invoice-header {
            display: flex; justify-content: space-between; align-items: flex-start;
            flex-wrap: wrap; gap: 12px; border-bottom: 1px solid #ebe3d8; padding-bottom: 14px; margin-bottom: 14px;
        }
        .invoice-meta {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 10px 20px; font-size: 14px; color: #3b2a1e;
        }
        .badge-paid {
            display: inline-block; padding: 4px 12px; border-radius: 12px;
            font-size: 12px; font-weight: 600; background: #dcfce7; color: #166534;
        }
        .badge-unpaid {
            display: inline-block; padding: 4px 12px; border-radius: 12px;
            font-size: 12px; font-weight: 600; background: #fef3c7; color: #92400e;
        }
        .section-title { font-size: 16px; color: #2c1e16; margin-bottom: 12px; }
        .summary-wrap {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px; align-items: start;
        }
        .summary-table td:last-child { text-align: right; font-variant-numeric: tabular-nums; }
        .total-row td { background: #faf7f2; font-size: 15px; color: #2c1e16; border-top: 2px solid #d8cfc4; }
        .pay-box {
            background: #fdfbf8; border: 1px solid #e2d8cc; border-radius: 8px;
            padding: 16px; margin-bottom: 14px;
        }
        .pay-box h4 { margin: 0 0 10px 0; font-size: 14px; color: #4a3525; }
        .inline-form { display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
        .inline-form input, .inline-form select {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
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
            if ("phong".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly/phong" : "/letan/phong");
            if ("datphong".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly" : "/letan") + "/datphong";
            if ("khachhang".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly" : "/letan") + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly/dichvu" : "/letan/dichvu");
        %>
            <a href="<%= linkMenu %>" class="<%= "hoadon".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Hoá đơn và thanh toán</h2>
            <div class="user">
                <span><%= currentUser != null ? currentUser.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>
            <c:if test="${param.ok == '1'}">
                <div class="alert-ok">Đã cập nhật hóa đơn thành công!</div>
            </c:if>

            <!-- THÔNG TIN CHUNG HÓA ĐƠN -->
            <div class="panel">
                <div class="invoice-header">
                    <div>
                        <h3 style="margin: 0 0 6px 0; font-size: 19px; color: #2c1e16;">Hóa đơn #${hoaDon.id}</h3>
                        <c:choose>
                            <c:when test="${hoaDon.daThanhToan}">
                                <span class="badge-paid">Đã thanh toán (${hoaDon.phuongThucHienThi})</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge-unpaid">Chưa thanh toán</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <a href="${danhSachUrl}" class="btn-outline">&laquo; Về danh sách đặt phòng</a>
                </div>

                <div class="invoice-meta">
                    <div>Khách hàng: <strong><c:out value="${booking.tenKhach}"/></strong></div>
                    <div>Phòng đặt: <strong><c:out value="${booking.soPhong}"/></strong></div>
                    <div>Thời gian ở: <strong>${booking.ngayDenHienThi}</strong> &rarr; <strong>${booking.ngayDiHienThi}</strong></div>
                    <div>Ngày lập hóa đơn: <strong>${hoaDon.ngayTaoHienThi}</strong></div>
                </div>
            </div>

            <!-- TIỀN PHÒNG -->
            <div class="panel">
                <h3 class="section-title">Tiền phòng</h3>
                <table>
                    <tr>
                        <th>Phòng</th>
                        <th>Từ</th>
                        <th>Đến</th>
                        <th>Số đêm</th>
                        <th>Đơn giá</th>
                        <th>Thành tiền</th>
                    </tr>
                    <c:forEach var="r" items="${doanO}">
                        <tr>
                            <td><strong>${r.soPhong}</strong></td>
                            <td>${r.tuNgayHienThi}</td>
                            <td>${r.denNgayHienThi}</td>
                            <td>${r.soDem}</td>
                            <td>${r.donGia}</td>
                            <td>${r.thanhTien}</td>
                        </tr>
                    </c:forEach>
                    <tr class="total-row">
                        <td colspan="5"><strong>Cộng tiền phòng</strong></td>
                        <td><strong>${tienPhong}</strong></td>
                    </tr>
                </table>
            </div>

            <!-- DỊCH VỤ -->
            <div class="panel">
                <h3 class="section-title">Dịch vụ sử dụng</h3>
                <c:choose>
                    <c:when test="${empty dsDichVu}">
                        <p style="color: #7c6a5a; font-size: 14px; margin: 0;">Không sử dụng dịch vụ.</p>
                    </c:when>
                    <c:otherwise>
                        <table>
                            <tr>
                                <th>Dịch vụ</th>
                                <th>Số lượng</th>
                                <th>Đơn giá</th>
                                <th>Thành tiền</th>
                                <th>Ngày</th>
                            </tr>
                            <c:forEach var="u" items="${dsDichVu}">
                                <tr>
                                    <td><c:out value="${u.tenDichVu}"/></td>
                                    <td>${u.soLuong}</td>
                                    <td>${u.donGia}</td>
                                    <td>${u.thanhTien}</td>
                                    <td>${u.ngaySuDung}</td>
                                </tr>
                            </c:forEach>
                            <tr class="total-row">
                                <td colspan="3"><strong>Cộng dịch vụ</strong></td>
                                <td colspan="2"><strong>${tienDichVu}</strong></td>
                            </tr>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- TỔNG KẾT & THANH TOÁN -->
            <div class="panel">
                <h3 class="section-title">Tổng kết thanh toán</h3>
                <div class="summary-wrap">
                    <table class="summary-table">
                        <tr>
                            <td>Tiền phòng</td>
                            <td>${tienPhong}</td>
                        </tr>
                        <tr>
                            <td>Dịch vụ</td>
                            <td>${tienDichVu}</td>
                        </tr>
                        <tr>
                            <td>Giảm giá</td>
                            <td>- ${hoaDon.giamGia}</td>
                        </tr>
                        <tr>
                            <td>Đã đặt cọc</td>
                            <td>- ${booking.tienCoc}</td>
                        </tr>
                        <tr class="total-row">
                            <td><strong>${conLai >= 0 ? 'Khách cần thanh toán' : 'Hoàn lại cho khách'}</strong></td>
                            <td><strong>${conLai >= 0 ? conLai : -conLai}</strong></td>
                        </tr>
                    </table>

                    <c:if test="${not hoaDon.daThanhToan}">
                        <div>
                            <div class="pay-box">
                                <h4>Cập nhật giảm giá</h4>
                                <form action="${base}" method="post" class="inline-form">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                    <input type="hidden" name="action" value="giamgia">
                                    <input type="hidden" name="datPhongId" value="${booking.id}">
                                    <input type="text" name="giamGia" placeholder="Số tiền giảm..."
                                           value="<c:out value='${empty giamGiaNhap ? hoaDon.giamGia : giamGiaNhap}'/>">
                                    <button type="submit" class="btn-outline" style="cursor: pointer;">Cập nhật</button>
                                </form>
                            </div>

                            <div class="pay-box">
                                <h4>Xác nhận thanh toán</h4>
                                <form action="${base}" method="post" class="inline-form"
                                      onsubmit="return confirm('Xác nhận đã thu tiền?')">
                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                    <input type="hidden" name="action" value="thanhtoan">
                                    <input type="hidden" name="datPhongId" value="${booking.id}">
                                    <select name="phuongThuc">
                                        <option value="">-- Chọn phương thức --</option>
                                        <option value="TIEN_MAT">Tiền mặt</option>
                                        <option value="CHUYEN_KHOAN">Chuyển khoản</option>
                                    </select>
                                    <button type="submit" class="btn-sm" style="cursor: pointer;">Xác nhận đã thanh toán</button>
                                </form>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>

        </div>
    </div>

</div>
</body>
</html>