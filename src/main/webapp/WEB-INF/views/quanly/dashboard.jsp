<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";
    String home = prefix + "/home";

    String[][] menu = {
        {"tongquan", "Dashboard"},
        {"baocao", "Báo cáo"},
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
    <title>Dashboard - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .filter-form {
            display: flex;
            flex-wrap: wrap;
            gap: 14px;
            align-items: flex-end;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            font-size: 13px;
            font-weight: 600;
            color: #4a3525;
        }
        .form-field input[type="date"] {
            padding: 8px 12px;
            border: 1px solid #d8cfc4;
            border-radius: 6px;
            font-size: 14px;
            background: #fff;
            color: #2c1e16;
        }
        .btn-outline {
            padding: 8px 14px;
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
        .num-col { text-align: right; }
        .room-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(140px, 1fr));
            gap: 14px;
        }
        .mini-stat {
            background: #faf7f2;
            border: 1px solid #e5d8c8;
            border-radius: 6px;
            padding: 16px;
        }
        .mini-stat .num {
            font-size: 28px;
            color: #5a3a2a;
        }
        .mini-stat .label {
            font-size: 13px;
            color: #666;
            margin-top: 4px;
        }
        .note-small {
            font-size: 13px;
            color: #777;
            margin-top: 4px;
        }
        .revenue-breakdown {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(170px, 1fr));
            gap: 14px;
            margin-top: 14px;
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
        <% for (String[] m : menu) {
            String linkMenu = home + "?trang=" + m[0];
            if ("tongquan".equals(m[0])) linkMenu = prefix + "/dashboard";
            if ("baocao".equals(m[0])) linkMenu = prefix + "/baocao";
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
            <h2>Dashboard</h2>
            <div class="user">
                <span><c:out value="${sessionScope.user.tenDangNhap}"/> (Quản lý)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">
            <div class="panel">
                <div class="toolbar" style="margin-bottom: 0;">
                    <h3 style="margin-bottom: 0;">Tổng quan ngày <c:out value="${homNay}"/></h3>
                    <a href="<%= prefix %>/baocao" class="btn-outline">Xem báo cáo doanh thu</a>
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
                    <div class="note-small">không trừ tiền cọc</div>
                </div>
            </div>

            <div class="panel">
                <h3>Chi tiết doanh thu hôm nay</h3>
                <div class="note-small">Số hóa đơn đã thanh toán hôm nay (không trừ tiền cọc)</div>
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

            <div class="panel">
                <h3>Phòng ở</h3>
                <div class="room-grid">
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongO.tong}"/></div>
                        <div class="label">Tổng số phòng</div>
                    </div>
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongO.trong}"/></div>
                        <div class="label">Trống</div>
                    </div>
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongO.dangO}"/></div>
                        <div class="label">Đang ở</div>
                    </div>
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongO.dangDonDep}"/></div>
                        <div class="label">Đang dọn dẹp</div>
                    </div>
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongO.baoTri}"/></div>
                        <div class="label">Bảo trì</div>
                    </div>
                </div>
            </div>

            <div class="panel">
                <h3>Phòng họp</h3>
                <div class="room-grid">
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongHop.tong}"/></div>
                        <div class="label">Tổng số phòng</div>
                    </div>
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongHop.trong}"/></div>
                        <div class="label">Trống</div>
                    </div>
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongHop.dangO}"/></div>
                        <div class="label">Đang sử dụng</div>
                    </div>
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongHop.dangDonDep}"/></div>
                        <div class="label">Đang dọn dẹp</div>
                    </div>
                    <div class="mini-stat">
                        <div class="num"><c:out value="${phongHop.baoTri}"/></div>
                        <div class="label">Bảo trì</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>
</body>
</html>
