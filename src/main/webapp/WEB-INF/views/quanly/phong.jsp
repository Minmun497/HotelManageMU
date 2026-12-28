<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String rolePath = quanLy ? "/quanly" : "/letan";
    String prefix = ctx + rolePath;
    String baseUrl = prefix + "/phong";
    String baseRelUrl = rolePath + "/phong";

    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null)
            ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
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
        button.btn-primary-ynwa,
        input[type="submit"].btn-primary-ynwa {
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
        button.btn-primary-ynwa:hover,
        input[type="submit"].btn-primary-ynwa:hover {
            background: var(--espresso-800, #2E2219);
            color: #FFFFFF;
            text-decoration: none;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }

        .btn-dark-ynwa,
        a.btn-dark-ynwa,
        button.btn-dark-ynwa,
        input[type="submit"].btn-dark-ynwa {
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
        button.btn-dark-ynwa:hover,
        input[type="submit"].btn-dark-ynwa:hover {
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

        /* Alert */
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

        /* Form inline (Thêm phòng / Đổi trạng thái) */
        .inline-panel {
            background: linear-gradient(180deg, #FFFDF9 0%, #FAF7F2 100%);
            border: 1.5px solid var(--sand-300, #DCC1AA);
            border-radius: var(--radius-lg, 14px);
            padding: 20px 24px;
            margin-bottom: 20px;
            box-shadow: var(--shadow-sm, 0 2px 10px rgba(22, 16, 12, 0.04));
        }
        .inline-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            padding-bottom: 12px;
            margin-bottom: 16px;
            border-bottom: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
        }
        .inline-card-header h4 {
            margin: 0;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 15.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .inline-form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 14px;
            align-items: end;
        }
        .field-box {
            display: flex;
            flex-direction: column;
            gap: 6px;
            font-size: 12.5px;
            font-weight: 600;
            color: var(--espresso-700, #4A3525);
        }
        .field-box input,
        .field-box select {
            height: 38px;
            padding: 0 12px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            background: #FFFFFF;
            color: var(--text-dark, #1E1712);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .field-box input:focus,
        .field-box select:focus {
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
        }
        .inline-form-actions {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        /* Panel lọc */
        .filter-panel {
            padding: 16px 22px;
        }
        .filter-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            align-items: center;
            justify-content: space-between;
        }
        .filter-group {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .search-wrap {
            position: relative;
            display: flex;
            align-items: center;
        }
        .search-wrap svg {
            position: absolute;
            left: 12px;
            color: var(--text-muted, #76695E);
            pointer-events: none;
        }
        .filter-group input[type="text"] {
            height: 38px;
            min-width: 220px;
            padding: 0 12px 0 36px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 10px;
            background: #FCFAF7;
            color: var(--text-dark, #1E1712);
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 13.5px;
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .filter-group select {
            height: 38px;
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
        .filter-group input[type="text"]:focus,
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
        .head-chips {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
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
        .count-chip--soft {
            background: #FFFFFF;
            color: var(--text-muted, #76695E);
            font-weight: 600;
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
            font-size: 13.5px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            white-space: nowrap;
        }
        .price-val {
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }

        /* Badge trạng thái đồng màu home.jsp */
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
        .badge-trong { background: var(--ok-bg, #E6F6EC); color: var(--ok-text, #166534); }
        .badge-dango { background: var(--info-bg, #E8F1FD); color: var(--info-text, #1D4ED8); }
        .badge-dondep { background: var(--warn-bg, #FEF5DC); color: var(--warn-text, #92400E); }
        .badge-baotri { background: var(--err-bg, #FCEAEA); color: var(--err-text, #B91C1C); }
        .badge-other { background: var(--muted-bg, #EFECE8); color: var(--muted-text, #574F49); }

        .badge-trong::before,
        .badge-dango::before,
        .badge-dondep::before,
        .badge-baotri::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
            display: inline-block;
            flex-shrink: 0;
        }

        /* Form đổi trạng thái trong dòng bảng */
        .status-form {
            display: inline-flex;
            gap: 6px;
            align-items: center;
            flex-wrap: nowrap;
        }
        .status-form select {
            height: 32px;
            padding: 0 10px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 8px;
            font-family: var(--font-1, "Inter", sans-serif);
            font-size: 12.5px;
            background: #FCFAF7;
            color: var(--text-dark, #1E1712);
            outline: none;
            transition: var(--transition, all 0.22s ease);
        }
        .status-form select:focus {
            background: #FFFFFF;
            border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.14);
        }
        .muted-note {
            display: inline-flex;
            align-items: center;
            padding: 4px 10px;
            border-radius: 8px;
            background: var(--muted-bg, #EFECE8);
            color: var(--text-muted, #76695E);
            font-size: 12px;
            font-style: italic;
            white-space: nowrap;
        }

        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
            flex-wrap: nowrap;
        }

        /* Phân trang */
        .pagination {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            align-items: center;
            justify-content: flex-end;
            margin-top: 18px;
            padding-top: 14px;
            border-top: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
            font-size: 13px;
        }
        .pagination a,
        .pagination span {
            min-width: 34px;
            height: 34px;
            padding: 0 10px;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 8px;
            text-decoration: none;
            color: var(--espresso-800, #2E2219);
            background: #FFFFFF;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition, all 0.22s ease);
        }
        .pagination a:hover {
            background: var(--sand-100, #F4EDE4);
            border-color: var(--sand-400, #C9A58E);
            color: var(--espresso-900, #1F1712);
            text-decoration: none;
        }
        .pagination .active-page {
            background: linear-gradient(135deg, var(--sand-500, #B68D65) 0%, var(--sand-600, #8F6844) 100%);
            color: #FFFFFF;
            border-color: transparent;
            box-shadow: 0 3px 8px rgba(142, 101, 64, 0.25);
        }
        .pagination .page-disabled {
            opacity: 0.45;
            pointer-events: none;
        }

        @media (max-width: 720px) {
            .filter-group {
                width: 100%;
            }
            .filter-group .search-wrap,
            .filter-group input[type="text"],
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
            <h2>Quản lý phòng</h2>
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

            <div class="panel dash-hero">
                <div class="toolbar">
                    <div>
                        <div class="pretitle">Cơ sở vật chất &amp; lưu trú</div>
                        <h3>Danh sách &amp; trạng thái phòng</h3>
                    </div>
                    <div class="dash-hero-actions">
                        <a href="<%= prefix %>/sodophong" class="btn-outline-ynwa">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><rect x="3" y="3" width="7" height="7" rx="1"/><rect x="14" y="3" width="7" height="7" rx="1"/><rect x="3" y="14" width="7" height="7" rx="1"/><rect x="14" y="14" width="7" height="7" rx="1"/></svg>
                            Sơ đồ phòng
                        </a>
                        <% if (quanLy) { %>
                            <a href="<%= ctx %>/quanly/loaiphong" class="btn-outline-ynwa">
                                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M20.59 13.41l-7.17 7.17a2 2 0 0 1-2.83 0L2 12V2h10l8.59 8.59a2 2 0 0 1 0 2.82z"/><line x1="7" y1="7" x2="7.01" y2="7"/></svg>
                                Loại phòng
                            </a>
                            <button type="button" class="btn-primary-ynwa" onclick="toggleThemPhong()">+ Thêm phòng</button>
                        <% } else { %>
                            <button type="button" class="btn-primary-ynwa" onclick="toggleDoiTrangThai()">Đổi trạng thái phòng</button>
                        <% } %>
                    </div>
                </div>
            </div>

            <% if (quanLy) { %>
                <div id="boxThemPhong" class="inline-panel" style="display: none;">
                    <div class="inline-card-header">
                        <h4>Thêm phòng mới</h4>
                        <button type="button" class="btn-outline-ynwa btn-row" onclick="toggleThemPhong()">Đóng</button>
                    </div>
                    <form method="post" action="<%= ctx %>/quanly/phong" class="inline-form-grid">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="luu">

                        <div class="field-box">
                            <label for="addSoPhong">Số phòng *</label>
                            <input type="text" id="addSoPhong" name="soPhong" placeholder="VD: 302, H03..." required>
                        </div>

                        <div class="field-box">
                            <label for="addTang">Tầng</label>
                            <input type="number" id="addTang" name="tang" min="0" placeholder="VD: 3">
                        </div>

                        <div class="field-box">
                            <label for="addLoaiPhong">Loại phòng *</label>
                            <select id="addLoaiPhong" name="loaiPhongId" required>
                                <option value="">-- Chọn loại phòng --</option>
                                <c:forEach var="lp" items="${dsLoaiPhong}">
                                    <option value="${lp.id}">
                                        <c:out value="${lp.tenLoai}"/> (<fmt:formatNumber value="${lp.donGia}" pattern="#,##0"/> đ)
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="inline-form-actions">
                            <button type="submit" class="btn-primary-ynwa">Lưu phòng</button>
                            <button type="button" class="btn-outline-ynwa" onclick="toggleThemPhong()">Hủy</button>
                        </div>
                    </form>
                </div>
            <% } else { %>
                <div id="boxDoiTrangThai" class="inline-panel" style="display: none;">
                    <div class="inline-card-header">
                        <h4>Cập nhật trạng thái phòng nhanh</h4>
                        <button type="button" class="btn-outline-ynwa btn-row" onclick="toggleDoiTrangThai()">Đóng</button>
                    </div>
                    <form method="post" action="<%= baseUrl %>" class="inline-form-grid">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="doiTrangThai">

                        <div class="field-box">
                            <label for="quickRoomId">Chọn phòng *</label>
                            <select id="quickRoomId" name="id" required>
                                <option value="">-- Chọn phòng --</option>
                                <c:forEach var="p" items="${dsPhong}">
                                    <c:if test="${p.trangThai != 'DANG_O'}">
                                        <option value="${p.id}">
                                            Phòng <c:out value="${p.soPhong}"/> (${p.trangThai == 'TRONG' ? 'Trống' : (p.trangThai == 'DANG_DON_DEP' ? 'Đang dọn dẹp' : 'Bảo trì')})
                                        </option>
                                    </c:if>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="field-box">
                            <label for="quickRoomStatus">Trạng thái mới *</label>
                            <select id="quickRoomStatus" name="trangThai" required>
                                <option value="TRONG">Trống</option>
                                <option value="BAO_TRI">Bảo trì</option>
                            </select>
                        </div>

                        <div class="inline-form-actions">
                            <button type="submit" class="btn-primary-ynwa">Cập nhật</button>
                            <button type="button" class="btn-outline-ynwa" onclick="toggleDoiTrangThai()">Đóng</button>
                        </div>
                    </form>
                </div>
            <% } %>

            <div class="panel filter-panel">
                <div class="filter-bar">
                    <form method="get" action="<%= baseUrl %>" class="filter-group">
                        <div class="search-wrap">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
                            <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>" placeholder="Tìm số phòng...">
                        </div>

                        <select name="loaiPhongId">
                            <option value="0">-- Tất cả loại phòng --</option>
                            <c:forEach var="lp" items="${dsLoaiPhong}">
                                <option value="${lp.id}" ${lp.id == loaiPhongId ? 'selected' : ''}>
                                    <c:out value="${lp.tenLoai}"/>
                                </option>
                            </c:forEach>
                        </select>

                        <select name="trangThai">
                            <option value="">-- Tất cả trạng thái --</option>
                            <option value="TRONG" ${trangThai == 'TRONG' ? 'selected' : ''}>Trống</option>
                            <option value="DANG_O" ${trangThai == 'DANG_O' ? 'selected' : ''}>Đang ở</option>
                            <option value="DANG_DON_DEP" ${trangThai == 'DANG_DON_DEP' ? 'selected' : ''}>Đang dọn dẹp</option>
                            <option value="BAO_TRI" ${trangThai == 'BAO_TRI' ? 'selected' : ''}>Bảo trì</option>
                        </select>

                        <button type="submit" class="btn-dark-ynwa">Lọc</button>
                        <a href="<%= baseUrl %>" class="btn-outline-ynwa">Xóa lọc</a>
                    </form>
                </div>
            </div>

            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <span class="head-icon" aria-hidden="true">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M2 18v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5"/><path d="M4 11V7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v4"/><path d="M2 16h20"/></svg>
                        </span>
                        <h3>Danh sách phòng</h3>
                    </div>
                    <div class="head-chips">
                        <c:if test="${tongTrang > 1}">
                            <span class="count-chip count-chip--soft">Trang ${trang} / ${tongTrang}</span>
                        </c:if>
                        <span class="count-chip">${tongSo} phòng</span>
                    </div>
                </div>

                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>Số phòng</th>
                                <th>Tầng</th>
                                <th>Loại phòng</th>
                                <th class="num-col">Đơn giá</th>
                                <th>Trạng thái</th>
                                <th>Đổi trạng thái</th>
                                <% if (quanLy) { %>
                                    <th class="actions-col">Thao tác</th>
                                <% } %>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsPhong}">
                                    <tr>
                                        <td colspan="<%= quanLy ? 7 : 6 %>" class="empty">Không tìm thấy phòng phù hợp</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="p" items="${dsPhong}">
                                        <tr>
                                            <td>
                                                <span class="room-code"><c:out value="${p.soPhong}"/></span>
                                            </td>
                                            <td style="white-space: nowrap;">
                                                <c:choose>
                                                    <c:when test="${p.tang != null}">Tầng ${p.tang}</c:when>
                                                    <c:otherwise>-</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td><c:out value="${p.tenLoai}"/></td>
                                            <td class="num-col price-val">
                                                <fmt:formatNumber value="${p.donGia}" pattern="#,##0"/> đ
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${p.trangThai == 'TRONG'}">
                                                        <span class="badge badge-trong">Trống</span>
                                                    </c:when>
                                                    <c:when test="${p.trangThai == 'DANG_O'}">
                                                        <span class="badge badge-dango">Đang ở</span>
                                                    </c:when>
                                                    <c:when test="${p.trangThai == 'DANG_DON_DEP'}">
                                                        <span class="badge badge-dondep">Đang dọn dẹp</span>
                                                    </c:when>
                                                    <c:when test="${p.trangThai == 'BAO_TRI'}">
                                                        <span class="badge badge-baotri">Bảo trì</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge badge-other"><c:out value="${p.trangThai}"/></span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${p.trangThai == 'DANG_O'}">
                                                        <span class="muted-note">Đổi qua Check-out</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <form method="post" action="<%= baseUrl %>" class="status-form">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="doiTrangThai">
                                                            <input type="hidden" name="id" value="${p.id}">
                                                            <select name="trangThai">
                                                                <c:if test="${p.trangThai == 'DANG_DON_DEP' || p.trangThai == 'BAO_TRI'}">
                                                                    <option value="TRONG">Trống</option>
                                                                </c:if>
                                                                <c:if test="${p.trangThai == 'TRONG' || p.trangThai == 'DANG_DON_DEP'}">
                                                                    <option value="BAO_TRI">Bảo trì</option>
                                                                </c:if>
                                                            </select>
                                                            <button type="submit" class="btn-outline-ynwa btn-row">Lưu</button>
                                                        </form>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <% if (quanLy) { %>
                                                <td style="text-align: right; white-space: nowrap;">
                                                    <div class="row-actions">
                                                        <a href="<%= ctx %>/quanly/phong?action=sua&id=${p.id}" class="btn-outline-ynwa btn-row">Sửa</a>
                                                        <form method="post" action="<%= ctx %>/quanly/phong" style="display:inline;"
                                                              data-so-phong="<c:out value='${p.soPhong}'/>"
                                                              onsubmit="return confirm('Xóa phòng ' + this.dataset.soPhong + '?');">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="xoa">
                                                            <input type="hidden" name="id" value="${p.id}">
                                                            <button type="submit" class="btn-danger-ynwa btn-row">Xóa</button>
                                                        </form>
                                                    </div>
                                                </td>
                                            <% } %>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>

                <c:if test="${tongTrang > 1}">
                    <div class="pagination">
                        <c:choose>
                            <c:when test="${trang > 1}">
                                <c:url var="prevUrl" value="<%= baseRelUrl %>">
                                    <c:param name="tuKhoa" value="${tuKhoa}"/>
                                    <c:param name="loaiPhongId" value="${loaiPhongId}"/>
                                    <c:param name="trangThai" value="${trangThai}"/>
                                    <c:param name="trang" value="${trang - 1}"/>
                                </c:url>
                                <a href="${prevUrl}" aria-label="Trang trước">&laquo;</a>
                            </c:when>
                            <c:otherwise>
                                <span class="page-disabled" aria-hidden="true">&laquo;</span>
                            </c:otherwise>
                        </c:choose>

                        <c:forEach begin="1" end="${tongTrang}" var="i">
                            <c:url var="pageUrl" value="<%= baseRelUrl %>">
                                <c:param name="tuKhoa" value="${tuKhoa}"/>
                                <c:param name="loaiPhongId" value="${loaiPhongId}"/>
                                <c:param name="trangThai" value="${trangThai}"/>
                                <c:param name="trang" value="${i}"/>
                            </c:url>
                            <a href="${pageUrl}" class="${i == trang ? 'active-page' : ''}">${i}</a>
                        </c:forEach>

                        <c:choose>
                            <c:when test="${trang < tongTrang}">
                                <c:url var="nextUrl" value="<%= baseRelUrl %>">
                                    <c:param name="tuKhoa" value="${tuKhoa}"/>
                                    <c:param name="loaiPhongId" value="${loaiPhongId}"/>
                                    <c:param name="trangThai" value="${trangThai}"/>
                                    <c:param name="trang" value="${trang + 1}"/>
                                </c:url>
                                <a href="${nextUrl}" aria-label="Trang sau">&raquo;</a>
                            </c:when>
                            <c:otherwise>
                                <span class="page-disabled" aria-hidden="true">&raquo;</span>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </c:if>
            </div>
        </div>
    </div>

</div>

<script>
    function toggleThemPhong() {
        var box = document.getElementById("boxThemPhong");
        if (!box) return;
        var mo = (box.style.display === "none" || !box.style.display);
        box.style.display = mo ? "block" : "none";
        if (mo) {
            box.scrollIntoView({ behavior: "smooth", block: "nearest" });
            var input = box.querySelector("input[name='soPhong']");
            if (input) input.focus();
        }
    }
    function toggleDoiTrangThai() {
        var box = document.getElementById("boxDoiTrangThai");
        if (!box) return;
        var mo = (box.style.display === "none" || !box.style.display);
        box.style.display = mo ? "block" : "none";
        if (mo) {
            box.scrollIntoView({ behavior: "smooth", block: "nearest" });
            var sel = box.querySelector("select[name='id']");
            if (sel) sel.focus();
        }
    }
</script>
</body>
</html>
