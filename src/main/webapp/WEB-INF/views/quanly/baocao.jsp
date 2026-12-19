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
    <title>Báo cáo thống kê - YOU'LL NEVER WALK ALONE HOTEL</title>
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
        .panel th.num-col { text-align: right; }
        .total-row td {
            font-weight: bold;
            background: #faf7f2;
            border-top: 2px solid #d8cfc4;
        }
        .summary-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(170px, 1fr));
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
            margin-bottom: 14px;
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
            <a href="<%= linkMenu %>" class="<%= "baocao".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Báo cáo thống kê</h2>
            <div class="user">
                <span><c:out value="${sessionScope.user.tenDangNhap}"/> (Quản lý)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">
            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>

            <div class="panel">
                <div class="toolbar" style="margin-bottom: 0;">
                    <form action="<%= prefix %>/baocao" method="get" class="filter-form">
                        <div class="form-field">
                            <label for="tuNgay">Từ ngày</label>
                            <input type="date" id="tuNgay" name="tuNgay" value="<c:out value='${tuNgay}'/>">
                        </div>
                        <div class="form-field">
                            <label for="denNgay">Đến ngày</label>
                            <input type="date" id="denNgay" name="denNgay" value="<c:out value='${denNgay}'/>">
                        </div>
                        <button type="submit" class="btn-sm" style="border:none; cursor:pointer; margin-left:0;">Xem báo cáo</button>
                        <a href="<%= prefix %>/baocao" class="btn-outline">Tháng này</a>
                    </form>
                    <a href="<%= prefix %>/dashboard" class="btn-outline">Dashboard</a>
                </div>
            </div>

            <c:if test="${coKetQua and empty loi}">
                <div class="panel">
                    <h3>Doanh thu theo ngày</h3>
                    <div class="note-small">Doanh thu = tiền phòng + tiền dịch vụ - giảm giá (không trừ tiền cọc).</div>
                    <table>
                        <thead>
                            <tr>
                                <th>Ngày</th>
                                <th class="num-col">Số hóa đơn</th>
                                <th class="num-col">Tiền phòng</th>
                                <th class="num-col">Tiền dịch vụ</th>
                                <th class="num-col">Giảm giá</th>
                                <th class="num-col">Doanh thu</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty doanhThuNgay}">
                                    <tr>
                                        <td colspan="6" class="empty">Không có hóa đơn đã thanh toán trong khoảng này</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="dong" items="${doanhThuNgay}">
                                        <tr>
                                            <td><c:out value="${dong.nhan}"/></td>
                                            <td class="num-col"><c:out value="${dong.soHoaDon}"/></td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${dong.tienPhong}" pattern="#,##0" var="tpStr"/>
                                                <c:out value="${tpStr}"/> đ
                                            </td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${dong.tienDichVu}" pattern="#,##0" var="tdvStr"/>
                                                <c:out value="${tdvStr}"/> đ
                                            </td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${dong.giamGia}" pattern="#,##0" var="ggStr"/>
                                                <c:out value="${ggStr}"/> đ
                                            </td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${dong.doanhThu}" pattern="#,##0" var="dtStr"/>
                                                <c:out value="${dtStr}"/> đ
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <tr class="total-row">
                                        <td>Tổng</td>
                                        <td class="num-col"><c:out value="${tongDoanhThu.soHoaDon}"/></td>
                                        <td class="num-col">
                                            <fmt:formatNumber value="${tongDoanhThu.tienPhong}" pattern="#,##0" var="tongTpStr"/>
                                            <c:out value="${tongTpStr}"/> đ
                                        </td>
                                        <td class="num-col">
                                            <fmt:formatNumber value="${tongDoanhThu.tienDichVu}" pattern="#,##0" var="tongTdvStr"/>
                                            <c:out value="${tongTdvStr}"/> đ
                                        </td>
                                        <td class="num-col">
                                            <fmt:formatNumber value="${tongDoanhThu.giamGia}" pattern="#,##0" var="tongGgStr"/>
                                            <c:out value="${tongGgStr}"/> đ
                                        </td>
                                        <td class="num-col">
                                            <fmt:formatNumber value="${tongDoanhThu.doanhThu}" pattern="#,##0" var="tongDtStr"/>
                                            <c:out value="${tongDtStr}"/> đ
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>

                <div class="panel">
                    <h3>Doanh thu theo tháng</h3>
                    <table>
                        <thead>
                            <tr>
                                <th>Tháng</th>
                                <th class="num-col">Số hóa đơn</th>
                                <th class="num-col">Tiền phòng</th>
                                <th class="num-col">Tiền dịch vụ</th>
                                <th class="num-col">Giảm giá</th>
                                <th class="num-col">Doanh thu</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty doanhThuThang}">
                                    <tr>
                                        <td colspan="6" class="empty">Không có hóa đơn đã thanh toán trong khoảng này</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="dong" items="${doanhThuThang}">
                                        <tr>
                                            <td><c:out value="${dong.nhan}"/></td>
                                            <td class="num-col"><c:out value="${dong.soHoaDon}"/></td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${dong.tienPhong}" pattern="#,##0" var="tpStr"/>
                                                <c:out value="${tpStr}"/> đ
                                            </td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${dong.tienDichVu}" pattern="#,##0" var="tdvStr"/>
                                                <c:out value="${tdvStr}"/> đ
                                            </td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${dong.giamGia}" pattern="#,##0" var="ggStr"/>
                                                <c:out value="${ggStr}"/> đ
                                            </td>
                                            <td class="num-col">
                                                <fmt:formatNumber value="${dong.doanhThu}" pattern="#,##0" var="dtStr"/>
                                                <c:out value="${dtStr}"/> đ
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <tr class="total-row">
                                        <td>Tổng</td>
                                        <td class="num-col"><c:out value="${tongDoanhThu.soHoaDon}"/></td>
                                        <td class="num-col">
                                            <fmt:formatNumber value="${tongDoanhThu.tienPhong}" pattern="#,##0" var="tongTpStr"/>
                                            <c:out value="${tongTpStr}"/> đ
                                        </td>
                                        <td class="num-col">
                                            <fmt:formatNumber value="${tongDoanhThu.tienDichVu}" pattern="#,##0" var="tongTdvStr"/>
                                            <c:out value="${tongTdvStr}"/> đ
                                        </td>
                                        <td class="num-col">
                                            <fmt:formatNumber value="${tongDoanhThu.giamGia}" pattern="#,##0" var="tongGgStr"/>
                                            <c:out value="${tongGgStr}"/> đ
                                        </td>
                                        <td class="num-col">
                                            <fmt:formatNumber value="${tongDoanhThu.doanhThu}" pattern="#,##0" var="tongDtStr"/>
                                            <c:out value="${tongDtStr}"/> đ
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>

                <div class="panel">
                    <h3>Lượng khách</h3>
                    <div class="summary-grid">
                        <div class="mini-stat">
                            <div class="num"><c:out value="${khach.soDon}"/></div>
                            <div class="label">Số đơn đã nhận phòng</div>
                        </div>
                        <div class="mini-stat">
                            <div class="num"><c:out value="${khach.soKhach}"/></div>
                            <div class="label">Số khách khác nhau</div>
                        </div>
                    </div>
                </div>

                <div class="panel">
                    <h3>Hiệu suất phòng</h3>
                    <div class="note-small">Công thức: số đêm có khách / (số phòng qua đêm x số ngày)</div>
                    <div class="summary-grid">
                        <div class="mini-stat">
                            <fmt:formatNumber value="${hieuSuat.tyLe}" pattern="0.0" var="tyLeStr"/>
                            <div class="num"><c:out value="${tyLeStr}"/>%</div>
                            <div class="label">Tỷ lệ lấp đầy</div>
                        </div>
                        <div class="mini-stat">
                            <div class="num"><c:out value="${hieuSuat.soDemCoKhach}"/></div>
                            <div class="label">Số đêm có khách</div>
                        </div>
                        <div class="mini-stat">
                            <div class="num"><c:out value="${hieuSuat.soPhong}"/></div>
                            <div class="label">Số phòng qua đêm</div>
                        </div>
                        <div class="mini-stat">
                            <div class="num"><c:out value="${hieuSuat.soNgay}"/></div>
                            <div class="label">Số ngày</div>
                        </div>
                        <div class="mini-stat">
                            <div class="num"><c:out value="${hieuSuat.tongDemCoThe}"/></div>
                            <div class="label">Tổng đêm có thể bán</div>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
    </div>

</div>
</body>
</html>
