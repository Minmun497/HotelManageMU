<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String vaiTro = (currentUser != null && currentUser.getVaiTro() != null) ? currentUser.getVaiTro() : "";
    boolean quanLy = "QUAN_LY".equals(vaiTro);
    boolean khachHang = "KHACH_HANG".equals(vaiTro);
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : (khachHang ? "/khach" : "/letan"));
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
    String vaiTroLabel = quanLy ? "Quản lý" : (khachHang ? "Khách hàng" : "Lễ tân");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Tìm phòng trống - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            margin-bottom: 16px;
        }
        .panel-head-row h3 {
            margin: 0;
            font-family: var(--font-2);
            font-size: 17px;
            font-weight: 700;
            color: var(--espresso-900);
        }
        .panel-sub-meta {
            font-size: 13px;
            color: var(--text-muted);
            font-weight: 500;
        }

        .preset-bar {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
            margin-bottom: 16px;
        }
        .preset-label {
            font-size: 12px;
            font-weight: 600;
            color: var(--text-muted);
            margin-right: 4px;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }
        .preset-chip {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 7px 14px;
            border-radius: 999px;
            border: 1.5px solid var(--sand-200);
            background: var(--sand-50);
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            cursor: pointer;
            transition: var(--transition);
        }
        .preset-chip:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
            transform: none;
            box-shadow: none;
        }
        .preset-chip.active {
            background: var(--espresso-800);
            border-color: var(--espresso-800);
            color: #FFFFFF;
        }

        .search-grid {
            display: grid;
            grid-template-columns: minmax(135px, 1fr) minmax(108px, 0.85fr) minmax(135px, 1fr) minmax(108px, 0.85fr) minmax(200px, 1.45fr) auto;
            gap: 14px;
            align-items: end;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            min-width: 0;
        }
        .form-field label {
            font-size: 12.5px;
            font-weight: 600;
            color: var(--espresso-800);
        }
        .form-field input,
        .form-field select {
            width: 100%;
            height: 42px;
            padding: 0 12px;
            border: 1.5px solid var(--sand-200);
            border-radius: 10px;
            font-family: var(--font-1);
            font-size: 13.5px;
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

        .btn-primary-ynwa {
            height: 42px;
            padding: 0 22px;
            border-radius: 10px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13.5px;
            font-weight: 700;
            text-transform: none;
            letter-spacing: 0.01em;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 7px;
            white-space: nowrap;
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
        .btn-primary-sm {
            height: 34px;
            padding: 0 14px;
            font-size: 12.5px;
            border-radius: 8px;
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
            text-transform: none;
            letter-spacing: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-outline-ynwa:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
        }

        .alert-loi {
            display: flex;
            align-items: center;
            gap: 10px;
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #A61B1B);
            border: 1px solid #F5B5B5;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 18px;
            font-size: 13.5px;
            font-weight: 500;
        }

        .table-wrap {
            overflow-x: auto;
        }
        .ynwa-table {
            width: 100%;
            border-collapse: collapse;
        }
        .ynwa-table th {
            background: var(--sand-50);
            color: var(--text-muted);
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            padding: 12px 14px;
            text-align: left;
            border-bottom: 1px solid var(--border-hairline);
            white-space: nowrap;
        }
        .ynwa-table td {
            padding: 14px;
            font-size: 13.5px;
            border-bottom: 1px solid var(--border-hairline);
            vertical-align: middle;
        }
        .ynwa-table tbody tr:last-child td { border-bottom: none; }
        .ynwa-table tbody tr:hover { background: #FCFAF7; }

        .num-col {
            text-align: right !important;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .room-badge {
            display: inline-flex;
            align-items: center;
            padding: 4px 10px;
            border-radius: 8px;
            background: var(--sand-100);
            color: var(--espresso-900);
            font-family: var(--font-2);
            font-weight: 800;
            font-size: 13.5px;
        }
        .floor-tag {
            display: inline-flex;
            padding: 3px 9px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            color: var(--text-muted);
            font-size: 12px;
            font-weight: 600;
        }
        .unit-note {
            display: block;
            font-size: 11.5px;
            color: var(--text-muted);
            margin-top: 2px;
        }
        .count-badge {
            padding: 4px 12px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            color: var(--sand-600);
            font-size: 12.5px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* Sidebar đồng bộ riêng cho tài khoản khách hàng */
        .cust-brand {
            padding: 28px 20px 22px;
            text-align: center;
            border-bottom: 1px solid rgba(201, 165, 142, 0.14);
            margin-bottom: 14px;
        }
        .cust-brand-icon {
            width: 46px;
            height: 46px;
            border-radius: 50%;
            margin: 0 auto 12px;
            border: 1px solid rgba(201, 165, 142, 0.35);
            background: rgba(201, 165, 142, 0.12);
            color: #C9A58E;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .cust-brand h1 {
            font-family: var(--font-2);
            font-size: 12.5px;
            font-weight: 800;
            letter-spacing: 0.1em;
            color: #FAF6F1;
            line-height: 1.4;
            margin: 0 0 4px;
        }
        .cust-brand span {
            font-size: 10px;
            letter-spacing: 0.32em;
            color: #C9A58E;
            text-transform: uppercase;
        }

        @media (max-width: 1120px) {
            .search-grid {
                grid-template-columns: repeat(3, minmax(0, 1fr));
            }
        }
        @media (max-width: 680px) {
            .search-grid {
                grid-template-columns: 1fr;
            }
            .btn-primary-ynwa {
                width: 100%;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <% if (khachHang) { %>
        <aside class="sidebar">
            <div class="cust-brand">
                <div class="cust-brand-icon">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M3 21h18"/>
                        <path d="M5 21V7l7-4 7 4v14"/>
                        <path d="M9 9h1M14 9h1M9 13h1M14 13h1"/>
                        <path d="M10 21v-4h4v4"/>
                    </svg>
                </div>
                <h1>YOU'LL NEVER<br>WALK ALONE</h1>
                <span>HOTEL</span>
            </div>
            <a href="<%= ctx %>/khach/home">Trang chủ</a>
            <a href="<%= ctx %>/khach/phongtrong" class="active">Đặt phòng</a>
            <a href="<%= ctx %>/khach/donkhach">Đơn của tôi</a>
            <a href="<%= ctx %>/khach/hoadon">Hoá đơn</a>
        </aside>
    <% } else { %>
        <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />
    <% } %>

    <div class="main">
        <div class="topbar">
            <h2>Tìm phòng trống</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <%= vaiTroLabel %></span>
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
                    <h3>Chọn thời gian nhận &amp; trả phòng</h3>
                    <% if (!khachHang) { %>
                        <a href="<%= prefix %>/datphong" class="btn-outline-ynwa">&laquo; Về danh sách đặt phòng</a>
                    <% } %>
                </div>

                <div class="preset-bar">
                    <span class="preset-label">Chọn nhanh:</span>
                    <button type="button" class="preset-chip" id="btnTrongNgay" onclick="chonTrongNgay()">Trong ngày</button>
                    <button type="button" class="preset-chip" id="btnQuaDem" onclick="chonQuaDem()">Qua đêm</button>
                </div>

                <form method="get" action="${base}" class="search-grid">
                    <div class="form-field">
                        <label for="ngayDen">Ngày đến *</label>
                        <input type="date" id="ngayDen" name="ngayDen" value="<c:out value='${ngayDen}'/>" required>
                    </div>
                    <div class="form-field">
                        <label for="gioDen">Giờ đến *</label>
                        <input type="time" id="gioDen" name="gioDen" value="<c:out value='${gioDen}'/>" required>
                    </div>
                    <div class="form-field">
                        <label for="ngayDi">Ngày đi *</label>
                        <input type="date" id="ngayDi" name="ngayDi" value="<c:out value='${ngayDi}'/>" required>
                    </div>
                    <div class="form-field">
                        <label for="gioDi">Giờ đi *</label>
                        <input type="time" id="gioDi" name="gioDi" value="<c:out value='${gioDi}'/>" required>
                    </div>
                    <div class="form-field">
                        <label for="loaiPhongId">Loại phòng</label>
                        <select id="loaiPhongId" name="loaiPhongId">
                            <option value="0">-- Tất cả loại phòng --</option>
                            <c:forEach var="lp" items="${dsLoaiPhong}">
                                <option value="${lp.id}" ${lp.id == loaiPhongId ? 'selected' : ''}>
                                    <c:out value="${lp.tenLoai}"/> (<fmt:formatNumber value="${lp.donGia}" pattern="#,##0"/> ${lp.hinhThuc == 'THEO_GIO' ? 'đ/giờ' : 'đ/đêm'})
                                </option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="form-field">
                        <button type="submit" class="btn-primary-ynwa">Tìm phòng trống</button>
                    </div>
                </form>
            </div>

            <c:if test="${dsPhongTrong != null}">
                <div class="panel">
                    <div class="panel-head-row">
                        <div>
                            <h3>Kết quả tìm phòng trống</h3>
                            <div class="panel-sub-meta" style="margin-top: 4px;">
                                Từ <strong><c:out value="${ngayDen}"/> <c:out value="${gioDen}"/></strong>
                                đến <strong><c:out value="${ngayDi}"/> <c:out value="${gioDi}"/></strong>
                                (${trongNgay ? soGio : soDem} ${trongNgay ? 'giờ' : 'đêm'})
                            </div>
                        </div>
                        <span class="count-badge">Tìm thấy ${dsPhongTrong.size()} phòng</span>
                    </div>

                    <div class="table-wrap">
                        <table class="ynwa-table">
                            <thead>
                                <tr>
                                    <th>Số phòng</th>
                                    <th>Tầng</th>
                                    <th>Loại phòng</th>
                                    <th class="num-col">Đơn giá</th>
                                    <th class="num-col">Tạm tính</th>
                                    <th style="text-align: right;">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty dsPhongTrong}">
                                        <tr>
                                            <td colspan="6" class="empty" style="text-align: center; padding: 36px; color: var(--text-muted);">
                                                Không còn phòng trống phù hợp trong khoảng thời gian này.
                                            </td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="p" items="${dsPhongTrong}">
                                            <c:set var="ht" value="${mapHinhThuc[p.tenLoai]}"/>
                                            <c:set var="laTheoGio" value="${ht == 'THEO_GIO'}"/>
                                            <c:set var="soDonVi" value="${laTheoGio ? soGio : soDem}"/>
                                            <tr>
                                                <td><span class="room-badge"><c:out value="${p.soPhong}"/></span></td>
                                                <td><span class="floor-tag">${p.tang != null ? 'Tầng '.concat(p.tang) : '-'}</span></td>
                                                <td><c:out value="${p.tenLoai}"/></td>
                                                <td class="num-col">
                                                    <fmt:formatNumber value="${p.donGia}" pattern="#,##0"/> ${laTheoGio ? 'đ/giờ' : 'đ/đêm'}
                                                </td>
                                                <td class="num-col">
                                                    <strong><fmt:formatNumber value="${p.donGia * soDonVi}" pattern="#,##0"/> đ</strong>
                                                    <span class="unit-note">${soDonVi}${laTheoGio ? 'giờ' : 'đêm'}</span>
                                                </td>
                                                <td style="text-align: right; white-space: nowrap;">
                                                    <a href="${datPhongBase}?phongId=${p.id}&ngayDen=${ngayDen}&gioDen=${gioDen}&ngayDi=${ngayDi}&gioDi=${gioDi}"
                                                       class="btn-primary-ynwa btn-primary-sm">
                                                        Chọn đặt phòng
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </c:if>

        </div>
    </div>

</div>
<script>
    function formatDate(d) {
        var thang = String(d.getMonth() + 1).padStart(2, '0');
        var ngay = String(d.getDate()).padStart(2, '0');
        return d.getFullYear() + '-' + thang + '-' + ngay;
    }
    function danhDauPreset(activeId) {
        var ids = ['btnTrongNgay', 'btnQuaDem'];
        for (var i = 0; i < ids.length; i++) {
            var el = document.getElementById(ids[i]);
            if (el) el.classList.toggle('active', ids[i] === activeId);
        }
    }
    function chonTrongNgay() {
        var ngayDenEl = document.getElementById('ngayDen');
        var homNay = ngayDenEl.value;
        if (!homNay) {
            homNay = formatDate(new Date());
        }
        ngayDenEl.value = homNay;
        document.getElementById('ngayDi').value = homNay;
        danhDauPreset('btnTrongNgay');
    }
    function chonQuaDem() {
        var ngayDenEl = document.getElementById('ngayDen');
        var batDau;
        if (ngayDenEl.value) {
            var parts = ngayDenEl.value.split('-');
            batDau = new Date(Number(parts[0]), Number(parts[1]) - 1, Number(parts[2]));
        } else {
            batDau = new Date();
        }
        var homSau = new Date(batDau);
        homSau.setDate(homSau.getDate() + 1);
        ngayDenEl.value = formatDate(batDau);
        document.getElementById('ngayDi').value = formatDate(homSau);
        danhDauPreset('btnQuaDem');
    }
    (function () {
        var d1 = document.getElementById('ngayDen').value;
        var d2 = document.getElementById('ngayDi').value;
        if (d1 && d2) {
            if (d1 === d2) danhDauPreset('btnTrongNgay');
            else danhDauPreset('btnQuaDem');
        }
    })();
</script>
</body>
</html>
