<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User u = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String tenHienThi = (u != null && u.getTenDangNhap() != null) ? u.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý đặt phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=4">
    <style>
        /* Nút & header đồng bộ trực tiếp (không phụ thuộc cache style.css) */
        .topbar a.btn,
        .topbar a.btn:link,
        .topbar a.btn:visited {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 36px;
            padding: 0 16px;
            margin-left: 0;
            border-radius: 9px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: #FFFFFF;
            color: var(--espresso-800, #2E2219);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13px;
            font-weight: 600;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            text-decoration: none;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: none;
            transition: var(--transition, all 0.22s ease);
        }
        .topbar a.btn:hover {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            text-decoration: none;
        }

        .btn-primary-ynwa,
        a.btn-primary-ynwa,
        a.btn-primary-ynwa:link,
        a.btn-primary-ynwa:visited,
        button.btn-primary-ynwa {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 7px;
            height: 38px;
            padding: 0 18px;
            margin-left: 0;
            border-radius: 10px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500, #B68D65) 0%, var(--sand-600, #8F6844) 100%);
            color: #FFFFFF;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            font-weight: 700;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0.01em;
            text-decoration: none;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.22);
            transition: var(--transition, all 0.22s ease);
        }
        .btn-primary-ynwa:hover,
        a.btn-primary-ynwa:hover,
        button.btn-primary-ynwa:hover {
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }

        .btn-dark-ynwa,
        a.btn-dark-ynwa,
        button.btn-dark-ynwa {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 38px;
            padding: 0 16px;
            margin-left: 0;
            border-radius: 10px;
            border: none;
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13px;
            font-weight: 600;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            text-decoration: none;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: none;
            transition: var(--transition, all 0.22s ease);
        }
        .btn-dark-ynwa:hover,
        a.btn-dark-ynwa:hover,
        button.btn-dark-ynwa:hover {
            background: var(--espresso-950, #16100C);
            color: #FFFFFF;
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(22, 16, 12, 0.2);
        }

        .btn-outline-ynwa,
        a.btn-outline-ynwa,
        a.btn-outline-ynwa:link,
        a.btn-outline-ynwa:visited,
        button.btn-outline-ynwa {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 38px;
            padding: 0 15px;
            margin-left: 0;
            border-radius: 10px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            background: #FFFFFF;
            color: var(--espresso-800, #2E2219);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13px;
            font-weight: 600;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            text-decoration: none;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: none;
            transition: var(--transition, all 0.22s ease);
        }
        .btn-outline-ynwa:hover,
        a.btn-outline-ynwa:hover,
        button.btn-outline-ynwa:hover {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            text-decoration: none;
        }

        .btn-danger-ynwa,
        a.btn-danger-ynwa,
        button.btn-danger-ynwa {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            height: 38px;
            padding: 0 15px;
            margin-left: 0;
            border-radius: 10px;
            border: 1.5px solid #F2B8B5;
            background: #FFF6F6;
            color: #B42318;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13px;
            font-weight: 600;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            text-decoration: none;
            cursor: pointer;
            white-space: nowrap;
            box-shadow: none;
            transition: var(--transition, all 0.22s ease);
        }
        .btn-danger-ynwa:hover,
        a.btn-danger-ynwa:hover,
        button.btn-danger-ynwa:hover {
            background: #FEE4E2;
            border-color: #E28681;
            color: #912018;
            text-decoration: none;
        }

        .btn-row,
        a.btn-row,
        a.btn-row:link,
        a.btn-row:visited,
        button.btn-row {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            font-size: 12.5px;
        }

        /* Alerts */
        .alert-box--error {
            padding: 12px 16px;
            margin-bottom: 18px;
            border-radius: 12px;
            font-size: 13.5px;
            font-weight: 500;
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #B91C1C);
            border: 1px solid var(--err-border, #F5B5B5);
        }
        .alert-box--ok {
            padding: 12px 16px;
            margin-bottom: 18px;
            border-radius: 12px;
            font-size: 13.5px;
            font-weight: 600;
            background: var(--ok-bg, #E6F6EC);
            color: var(--ok-text, #166534);
            border: 1px solid #B6E7C8;
        }

        /* Hero */
        .dash-hero {
            padding: 20px 26px;
            background: linear-gradient(125deg, #FFFFFF 0%, #FBF8F3 100%);
            border-left: 4px solid var(--sand-500, #B68D65);
        }
        .dash-hero .toolbar {
            margin-bottom: 0;
        }
        .dash-hero h3 {
            font-size: 20px;
            margin: 2px 0 0;
        }
        .dash-hero-actions {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        /* Inline panel: Đề xuất chuyển phòng & Gia hạn */
        .inline-panel {
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF7F2 100%);
            border: 1.5px solid var(--sand-300, #DCC1AA);
            border-left: 4px solid var(--sand-500, #B68D65);
            border-radius: var(--radius-lg, 14px);
            padding: 18px 22px;
            margin-bottom: 20px;
            box-shadow: var(--shadow-sm, 0 2px 10px rgba(22, 16, 12, 0.04));
        }
        .inline-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            padding-bottom: 12px;
            margin-bottom: 14px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
        }
        .inline-card-header h4 {
            margin: 0;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 15.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .extend-desc {
            font-size: 13.5px;
            color: var(--text-body, #3A3028);
            margin: 0 0 14px;
            line-height: 1.5;
        }
        .form-inline {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .form-inline label {
            font-size: 13px;
            font-weight: 600;
            color: var(--espresso-700, #4A3525);
        }
        .form-inline input[type="date"] {
            height: 38px;
            padding: 0 12px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            background: #FFFFFF;
            color: var(--text-dark, #1E1712);
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .form-inline input[type="date"]:focus {
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
        }

        /* Panel lọc */
        .filter-panel {
            padding: 16px 22px;
        }
        .filter-group {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .filter-group label {
            font-size: 13px;
            font-weight: 600;
            color: var(--espresso-700, #4A3525);
        }
        .filter-group select {
            height: 38px;
            min-width: 200px;
            padding: 0 12px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            background: #FCFAF7;
            color: var(--text-dark, #1E1712);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .filter-group select:focus {
            background: #FFFFFF;
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
        }

        /* Header panel danh sách */
        .panel-head-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
            padding-bottom: 14px;
            margin-bottom: 14px;
        }
        .head-title-wrap {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .head-icon {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            background: var(--sand-100, #F4EDE4);
            color: var(--espresso-800, #2E2219);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .panel .panel-head-row h3 {
            margin: 0;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 16.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .count-chip {
            display: inline-flex;
            align-items: center;
            padding: 4px 12px;
            border-radius: 999px;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            color: var(--espresso-800, #2E2219);
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* Bảng dữ liệu */
        .table-responsive {
            overflow-x: auto;
            -webkit-overflow-scrolling: touch;
        }
        .num-col,
        .panel th.num-col {
            text-align: right;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .panel th.actions-col {
            text-align: right;
        }
        .room-code {
            display: inline-flex;
            align-items: center;
            padding: 4px 10px;
            border-radius: 8px;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 13px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            white-space: nowrap;
        }
        .price-val {
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .date-cell {
            white-space: nowrap;
            color: var(--text-body, #3A3028);
            font-variant-numeric: tabular-nums;
        }

        /* Badge trạng thái đồng màu home.jsp & phong.jsp */
        .status-stack {
            display: inline-flex;
            flex-direction: column;
            align-items: flex-start;
            gap: 4px;
        }
        .badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 11px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }
        .badge-wait { background: var(--warn-bg, #FEF5DC); color: var(--warn-text, #92400E); }
        .badge-ok { background: var(--ok-bg, #E6F6EC); color: var(--ok-text, #166534); }
        .badge-in { background: var(--info-bg, #E8F1FD); color: var(--info-text, #1D4ED8); }
        .badge-out { background: var(--muted-bg, #EFECE8); color: var(--muted-text, #574F49); }
        .badge-cancel { background: var(--err-bg, #FCEAEA); color: var(--err-text, #B91C1C); }
        .badge-other { background: var(--sand-100, #F4EDE4); color: var(--espresso-800, #2E2219); }

        .badge-wait::before,
        .badge-ok::before,
        .badge-in::before,
        .badge-out::before,
        .badge-cancel::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
            display: inline-block;
            flex-shrink: 0;
        }

        .badge-noshow {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 2px 8px;
            border-radius: 999px;
            font-size: 11px;
            font-weight: 600;
            background: #FFF1F0;
            color: #B42318;
            border: 1px solid #F5C2C2;
            white-space: nowrap;
        }

        .badge-src {
            display: inline-flex;
            align-items: center;
            padding: 3px 10px;
            border-radius: 8px;
            font-size: 11.5px;
            font-weight: 600;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            color: var(--espresso-700, #4A3525);
            white-space: nowrap;
        }

        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
            flex-wrap: nowrap;
        }

        @media (max-width: 720px) {
            .filter-group {
                width: 100%;
            }
            .filter-group select {
                width: 100%;
                min-width: 0;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Quản lý đặt phòng</h2>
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
                <div class="alert-box--error"><c:out value="${loi}"/></div>
            </c:if>
            <c:if test="${param.dat == 'ok'}">
                <div class="alert-box--ok">Tạo đặt phòng thành công!</div>
            </c:if>

            <div class="panel dash-hero">
                <div class="toolbar">
                    <div>
                        <div class="pretitle">Vận hành lễ tân &amp; lưu trú</div>
                        <h3>Danh sách &amp; xử lý đặt phòng</h3>
                    </div>
                    <div class="dash-hero-actions">
                        <a href="${base.replace('/datphong', '/phonghop')}" class="btn-outline-ynwa">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                            + Đặt phòng họp
                        </a>
                        <a href="${timPhongUrl}" class="btn-primary-ynwa">+ Đặt phòng mới</a>
                    </div>
                </div>
            </div>

            <!-- ĐỀ XUẤT CHUYỂN PHÒNG KHI GIA HẠN BỊ TRÙNG LỊCH -->
            <c:if test="${phongDeXuat != null}">
                <div class="inline-panel">
                    <div class="inline-card-header">
                        <h4>Đề xuất chuyển phòng tương đương để gia hạn đơn #${datPhongIdGiaHan}</h4>
                    </div>
                    <p class="extend-desc">
                        Chuyển sang <strong>Phòng <c:out value="${phongDeXuat.soPhong}"/></strong>
                        (<c:out value="${phongDeXuat.tenLoai}"/>) đến ngày <strong><c:out value="${ngayDiMoiGiaHan}"/></strong>:
                    </p>
                    <form action="${base}" method="post" class="form-inline">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="giahanchuyen">
                        <input type="hidden" name="id" value="${datPhongIdGiaHan}">
                        <input type="hidden" name="phongMoiId" value="${phongDeXuat.id}">
                        <input type="hidden" name="ngayDiMoi" value="${ngayDiMoiGiaHan}">
                        <button type="submit" class="btn-primary-ynwa">Xác nhận chuyển phòng &amp; gia hạn</button>
                        <a href="${base}" class="btn-outline-ynwa">Bỏ qua</a>
                    </form>
                </div>
            </c:if>

            <!-- KHUNG FORM GIA HẠN NGÀY TRẢ PHÒNG -->
            <div id="boxGiaHan" class="inline-panel" style="display: none;">
                <div class="inline-card-header">
                    <h4 id="tieuDeGiaHan">Gia hạn trả phòng</h4>
                    <button type="button" class="btn-outline-ynwa btn-row" onclick="dongGiaHan()">Đóng</button>
                </div>
                <form action="${base}" method="post" class="form-inline">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="giahan">
                    <input type="hidden" name="id" id="giaHanId" value="">
                    <label for="ngayDiMoiInput">Ngày trả phòng mới:</label>
                    <input type="date" id="ngayDiMoiInput" name="ngayDiMoi" required>
                    <button type="submit" class="btn-primary-ynwa">Lưu gia hạn</button>
                    <button type="button" class="btn-outline-ynwa" onclick="dongGiaHan()">Hủy</button>
                </form>
            </div>

            <!-- BỘ LỌC TRẠNG THÁI -->
            <div class="panel filter-panel">
                <form action="${base}" method="get" class="filter-group">
                    <label for="filterTrangThai">Trạng thái:</label>
                    <select id="filterTrangThai" name="trangThai">
                        <option value="">Tất cả trạng thái</option>
                        <option value="CHO_XAC_NHAN" ${trangThai == 'CHO_XAC_NHAN' ? 'selected' : ''}>Chờ xác nhận</option>
                        <option value="DA_XAC_NHAN" ${trangThai == 'DA_XAC_NHAN' ? 'selected' : ''}>Đã xác nhận</option>
                        <option value="DA_NHAN_PHONG" ${trangThai == 'DA_NHAN_PHONG' ? 'selected' : ''}>Đã nhận phòng</option>
                        <option value="DA_TRA_PHONG" ${trangThai == 'DA_TRA_PHONG' ? 'selected' : ''}>Đã trả phòng</option>
                        <option value="HUY" ${trangThai == 'HUY' ? 'selected' : ''}>Đã hủy</option>
                    </select>
                    <button type="submit" class="btn-dark-ynwa">Lọc</button>
                    <a href="${base}" class="btn-outline-ynwa">Xóa lọc</a>
                </form>
            </div>

            <!-- ĐẾM SỐ ĐƠN HIỆN CÓ -->
            <c:set var="soDon" value="0"/>
            <c:forEach var="tmpCount" items="${dsDatPhong}">
                <c:set var="soDon" value="${soDon + 1}"/>
            </c:forEach>

            <!-- DANH SÁCH ĐẶT PHÒNG -->
            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <span class="head-icon" aria-hidden="true">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                        </span>
                        <h3>Danh sách đặt phòng</h3>
                    </div>
                    <span class="count-chip">${soDon} đơn</span>
                </div>

                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Khách</th>
                                <th>Phòng</th>
                                <th>Nhận phòng</th>
                                <th>Trả phòng</th>
                                <th class="num-col">Tiền cọc</th>
                                <th>Trạng thái</th>
                                <th>Nguồn</th>
                                <th class="actions-col">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsDatPhong}">
                                    <tr>
                                        <td colspan="9" class="empty">Chưa có đặt phòng nào.</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="b" items="${dsDatPhong}">
                                        <tr>
                                            <td><strong>#${b.id}</strong></td>
                                            <td><strong><c:out value="${b.tenKhach}"/></strong></td>
                                            <td><span class="room-code"><c:out value="${b.soPhong}"/></span></td>
                                            <td class="date-cell"><c:out value="${b.ngayDenHienThi}"/></td>
                                            <td class="date-cell"><c:out value="${b.ngayDiHienThi}"/></td>
                                            <td class="num-col price-val">
                                                <fmt:formatNumber value="${b.tienCoc}" pattern="#,##0"/> đ
                                            </td>
                                            <td>
                                                <div class="status-stack">
                                                    <c:choose>
                                                        <c:when test="${b.trangThai == 'CHO_XAC_NHAN'}">
                                                            <span class="badge badge-wait"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:when test="${b.trangThai == 'DA_XAC_NHAN'}">
                                                            <span class="badge badge-ok"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:when test="${b.trangThai == 'DA_NHAN_PHONG'}">
                                                            <span class="badge badge-in"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:when test="${b.trangThai == 'DA_TRA_PHONG'}">
                                                            <span class="badge badge-out"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:when test="${b.trangThai == 'HUY' || b.trangThai == 'DA_HUY'}">
                                                            <span class="badge badge-cancel"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge badge-other"><c:out value="${b.trangThaiHienThi}"/></span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <c:if test="${b.quaNgayDen}">
                                                        <span class="badge-noshow">Quá ngày đến (no-show)</span>
                                                    </c:if>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="badge-src">
                                                    <c:choose>
                                                        <c:when test="${b.nguon == 'ONLINE'}">Online</c:when>
                                                        <c:when test="${b.nguon == 'TRUC_TIEP'}">Trực tiếp</c:when>
                                                        <c:otherwise><c:out value="${b.nguon}"/></c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <c:if test="${b.trangThai == 'CHO_XAC_NHAN'}">
                                                        <form action="${base}" method="post" style="display:inline">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="xacnhan">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="submit" class="btn-primary-ynwa btn-row">Xác nhận</button>
                                                        </form>
                                                        <form action="${base}" method="post" style="display:inline"
                                                              onsubmit="return confirm('Từ chối đặt phòng này?')">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="tuchoi">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="submit" class="btn-danger-ynwa btn-row">Từ chối</button>
                                                        </form>
                                                    </c:if>

                                                    <c:if test="${b.trangThai == 'DA_XAC_NHAN'}">
                                                        <c:if test="${b.denNgayNhan}">
                                                            <form action="${base}" method="post" style="display:inline">
                                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                                <input type="hidden" name="action" value="nhanphong">
                                                                <input type="hidden" name="id" value="${b.id}">
                                                                <button type="submit" class="btn-primary-ynwa btn-row">Nhận phòng</button>
                                                            </form>
                                                        </c:if>
                                                        <c:set var="msgHuy" value="Hủy đặt phòng này?"/>
                                                        <c:if test="${b.tienCoc > 0}">
                                                            <fmt:formatNumber value="${b.tienCoc}" pattern="#,##0" var="tienCocFmt"/>
                                                            <c:set var="msgHuy" value="Hủy đặt phòng này? Đơn có tiền cọc ${tienCocFmt} đ: hoàn lại cho khách."/>
                                                        </c:if>
                                                        <form action="${base}" method="post" style="display:inline"
                                                              data-msg="<c:out value='${msgHuy}'/>"
                                                              onsubmit="return confirm(this.dataset.msg);">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="huy">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="submit" class="btn-danger-ynwa btn-row">Hủy</button>
                                                        </form>
                                                    </c:if>

                                                    <c:if test="${b.trangThai == 'DA_NHAN_PHONG'}">
                                                        <a href="${dichVuUrl}?datPhongId=${b.id}" class="btn-outline-ynwa btn-row">Gọi dịch vụ</a>
                                                        <button type="button" class="btn-outline-ynwa btn-row"
                                                                data-so-phong="<c:out value='${b.soPhong}'/>"
                                                                onclick="moGiaHan(${b.id}, this.dataset.soPhong)">Gia hạn</button>
                                                        <form action="${base}" method="post" style="display:inline"
                                                              onsubmit="return confirm('Trả phòng cho khách này?')">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="traphong">
                                                            <input type="hidden" name="id" value="${b.id}">
                                                            <button type="submit" class="btn-primary-ynwa btn-row">Trả phòng</button>
                                                        </form>
                                                    </c:if>

                                                    <c:if test="${b.trangThai == 'DA_TRA_PHONG'}">
                                                        <a href="${hoaDonUrl}?datPhongId=${b.id}" class="btn-outline-ynwa btn-row">Hóa đơn</a>
                                                    </c:if>
                                                </div>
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

<script>
    function moGiaHan(id, soPhong) {
        var idInput = document.getElementById('giaHanId');
        var title = document.getElementById('tieuDeGiaHan');
        var box = document.getElementById('boxGiaHan');
        if (!box || !idInput || !title) return;
        idInput.value = id;
        title.textContent = 'Gia hạn trả phòng — Đơn #' + id + ' (Phòng ' + soPhong + ')';
        box.style.display = 'block';
        box.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        var dateInput = box.querySelector('input[name="ngayDiMoi"]');
        if (dateInput) dateInput.focus();
    }
    function dongGiaHan() {
        var box = document.getElementById('boxGiaHan');
        if (box) box.style.display = 'none';
    }
</script>
</body>
</html>
