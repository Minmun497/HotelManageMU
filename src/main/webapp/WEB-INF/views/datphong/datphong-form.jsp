<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Tạo đặt phòng mới - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
        .panel-head-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            border-bottom: 1px solid var(--border-hairline);
            padding-bottom: 14px;
            margin-bottom: 18px;
        }
        .panel-head-row h3 {
            margin: 0;
            font-family: var(--font-2);
            font-size: 17px;
            font-weight: 700;
            color: var(--espresso-900);
        }
        .head-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(195px, 1fr));
            gap: 12px;
            margin-bottom: 22px;
        }
        .summary-item {
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            border-radius: 12px;
            padding: 13px 16px;
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        .summary-label {
            font-size: 11.5px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-muted);
        }
        .summary-val {
            font-family: var(--font-2);
            font-size: 15.5px;
            font-weight: 800;
            color: var(--espresso-900);
            font-variant-numeric: tabular-nums;
        }
        .summary-sub {
            font-size: 12px;
            color: var(--text-muted);
            font-weight: 500;
        }
        .summary-item.is-total {
            background: linear-gradient(135deg, #2A1E16 0%, #1F1712 100%);
            border-color: var(--espresso-800);
        }
        .summary-item.is-total .summary-label {
            color: var(--sand-400);
        }
        .summary-item.is-total .summary-val {
            color: #FFFFFF;
            font-size: 18px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 18px;
            margin-bottom: 22px;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 7px;
        }
        .form-field label {
            font-size: 13px;
            font-weight: 600;
            color: var(--espresso-800);
        }
        .form-field label a {
            color: var(--sand-600);
            text-decoration: none;
            font-weight: 700;
        }
        .form-field label a:hover {
            text-decoration: underline;
        }
        .form-field input,
        .form-field select {
            width: 100%;
            height: 44px;
            padding: 0 14px;
            border: 1.5px solid var(--sand-200);
            border-radius: 10px;
            font-family: var(--font-1);
            font-size: 14px;
            background: #FCFAF7;
            color: var(--espresso-900);
            outline: none;
            transition: var(--transition);
        }
        .form-field input:focus,
        .form-field select:focus {
            background: #FFFFFF;
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }

        .form-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            padding-top: 16px;
            border-top: 1px solid var(--border-hairline);
        }
        .btn-primary-ynwa {
            height: 42px;
            padding: 0 24px;
            border-radius: 10px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13.5px;
            font-weight: 700;
            text-transform: none;
            letter-spacing: 0.01em;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.24);
            transition: var(--transition);
        }
        .btn-primary-ynwa:hover {
            background: var(--espresso-800);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.24);
        }
        .btn-outline-ynwa {
            height: 36px;
            padding: 0 14px;
            border-radius: 9px;
            border: 1.5px solid var(--sand-200);
            background: var(--sand-50);
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            transition: var(--transition);
        }
        .btn-outline-ynwa:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
        }
        .btn-outline-ynwa.btn-lg {
            height: 42px;
            padding: 0 20px;
            border-radius: 10px;
        }

        .alert-loi {
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #A61B1B);
            border: 1px solid #F5B5B5;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 18px;
            font-size: 13.5px;
            font-weight: 500;
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Xác nhận đặt phòng</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <c:choose><c:when test="${sessionScope.user.vaiTro == 'QUAN_LY'}">Quản lý</c:when><c:when test="${sessionScope.user.vaiTro == 'LE_TAN'}">Lễ tân</c:when><c:when test="${sessionScope.user.vaiTro == 'KHACH_HANG'}">Khách hàng</c:when><c:otherwise>Không xác định</c:otherwise></c:choose></span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>

            <div class="panel">
                <div class="panel-head-row">
                    <h3>Thông tin phòng &amp; khách hàng</h3>
                    <div class="head-actions">
                        <a href="<%= prefix %>/phongtrong?ngayDen=${ngayDen}&ngayDi=${ngayDi}" class="btn-outline-ynwa">&laquo; Chọn phòng khác</a>
                        <a href="${base}" class="btn-outline-ynwa">Danh sách đặt phòng</a>
                    </div>
                </div>

                <div class="summary-grid">
                    <div class="summary-item">
                        <span class="summary-label">Phòng</span>
                        <span class="summary-val">Phòng <c:out value="${phong.soPhong}"/></span>
                        <span class="summary-sub"><c:out value="${phong.tenLoai}"/></span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">Đơn giá</span>
                        <span class="summary-val"><fmt:formatNumber value="${phong.donGia}" pattern="#,##0"/> đ</span>
                        <span class="summary-sub">mỗi đêm</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">Nhận phòng</span>
                        <span class="summary-val"><c:out value="${ngayDen}"/></span>
                        <span class="summary-sub">Từ 14:00</span>
                    </div>
                    <div class="summary-item">
                        <span class="summary-label">Trả phòng</span>
                        <span class="summary-val"><c:out value="${ngayDi}"/></span>
                        <span class="summary-sub">Trước 12:00 &bull; ${soDem} đêm</span>
                    </div>
                    <div class="summary-item is-total">
                        <span class="summary-label">Tạm tính tiền phòng</span>
                        <span class="summary-val"><fmt:formatNumber value="${tamTinh}" pattern="#,##0"/> đ</span>
                        <span class="summary-sub" style="color: rgba(250,246,241,0.7);">${soDem} đêm lưu trú</span>
                    </div>
                </div>

                <form action="${base}" method="post">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="phongId" value="${phong.id}">
                    <input type="hidden" name="ngayDen" value="<c:out value='${ngayDen}'/>">
                    <input type="hidden" name="ngayDi" value="<c:out value='${ngayDi}'/>">

                    <div class="form-grid">
                        <div class="form-field">
                            <label for="khachHangId">Khách hàng * (<a href="<%= prefix %>/khachhang">+ Thêm khách mới</a>)</label>
                            <select id="khachHangId" name="khachHangId" required>
                                <option value="0">-- Chọn khách hàng --</option>
                                <c:forEach var="k" items="${dsKhach}">
                                    <option value="${k.id}" ${khachChon == k.id ? 'selected' : ''}>
                                        <c:out value="${k.hoTen}"/> - <c:out value="${k.sdt}"/>
                                        <c:if test="${not empty k.cccd}"> (CCCD: <c:out value="${k.cccd}"/>)</c:if>
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-field">
                            <label for="tienCoc">Tiền đặt cọc (VNĐ, tối đa <fmt:formatNumber value="${tamTinh}" pattern="#,##0"/> đ)</label>
                            <input type="text" id="tienCoc" name="tienCoc" placeholder="VD: 200000 (để trống nếu không cọc)"
                                   value="<c:out value='${tienCocNhap}'/>">
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn-primary-ynwa">Xác nhận đặt phòng</button>
                        <a href="${base}" class="btn-outline-ynwa btn-lg">Hủy</a>
                    </div>
                </form>
            </div>

        </div>
    </div>

</div>
</body>
</html>
