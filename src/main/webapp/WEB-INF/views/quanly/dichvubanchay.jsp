<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";
    String home = prefix + "/home";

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
    <title>Dịch vụ bán chạy - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            if ("phong".equals(m[0])) linkMenu = prefix + "/phong";
            if ("datphong".equals(m[0])) linkMenu = prefix + "/datphong";
            if ("khachhang".equals(m[0])) linkMenu = prefix + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = prefix + "/dichvu";
        %>
            <a href="<%= linkMenu %>" class="<%= "dichvu".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Dịch vụ bán chạy</h2>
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
                <div class="toolbar">
                    <form action="<%= prefix %>/dichvubanchay" method="get" class="filter-form">
                        <div class="form-field">
                            <label for="tuNgay">Từ ngày</label>
                            <input type="date" id="tuNgay" name="tuNgay" value="<c:out value='${tuNgay}'/>">
                        </div>
                        <div class="form-field">
                            <label for="denNgay">Đến ngày</label>
                            <input type="date" id="denNgay" name="denNgay" value="<c:out value='${denNgay}'/>">
                        </div>
                        <button type="submit" class="btn-sm" style="border:none; cursor:pointer; margin-left:0;">Xem thống kê</button>
                        <a href="<%= prefix %>/dichvubanchay" class="btn-outline">30 ngày gần nhất</a>
                    </form>
                    <a href="<%= prefix %>/dichvu" class="btn-outline">Quản lý dịch vụ</a>
                </div>

                <table>
                    <tr>
                        <th style="width: 80px;">Hạng</th>
                        <th>Tên dịch vụ</th>
                        <th class="num-col" style="width: 140px;">Số lượng</th>
                        <th class="num-col" style="width: 200px;">Doanh thu dịch vụ</th>
                    </tr>
                    <c:choose>
                        <c:when test="${empty dsBanChay}">
                            <tr>
                                <td colspan="4" class="empty">Chưa có dữ liệu trong khoảng này</td>
                            </tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="dong" items="${dsBanChay}" varStatus="stt">
                                <tr>
                                    <td><strong><c:out value="${stt.count}"/></strong></td>
                                    <td><c:out value="${dong[0]}"/></td>
                                    <td class="num-col"><c:out value="${dong[1]}"/></td>
                                    <td class="num-col">
                                        <fmt:formatNumber value="${dong[2]}" pattern="#,##0" var="doanhThuStr"/>
                                        <c:out value="${doanhThuStr}"/> đ
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </table>
            </div>
        </div>
    </div>

</div>
</body>
</html>
