<%@page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.hotelmumanage.model.User"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null)
            ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Danh mục thiết bị - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=4">
    <style>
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
        button.btn-danger-ynwa:hover {
            background: #FEE4E2;
            border-color: #E28681;
            color: #912018;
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

        /* Filter bar */
        .filter-panel {
            padding: 16px 22px;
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
            flex: 1 1 260px;
            max-width: 380px;
        }
        .search-wrap svg {
            position: absolute;
            left: 12px;
            color: var(--text-muted, #76695E);
            pointer-events: none;
        }
        .filter-group input[type="text"] {
            width: 100%;
            height: 38px;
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
            min-width: 190px;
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

        /* Header panel */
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
        .id-code {
            display: inline-flex;
            align-items: center;
            padding: 3px 9px;
            border-radius: 7px;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 12.5px;
            font-weight: 700;
            color: var(--espresso-800, #2E2219);
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .equip-name {
            font-weight: 600;
            color: var(--espresso-900, #1F1712);
        }
        .badge-loai {
            display: inline-flex;
            align-items: center;
            padding: 4px 11px;
            border-radius: 999px;
            background: var(--sand-100, #F4EDE4);
            color: var(--espresso-800, #2E2219);
            border: 1px solid var(--sand-200, #EADBCB);
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }
        .num-col,
        .panel th.num-col {
            text-align: right;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .price-val {
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .desc-cell {
            color: var(--text-muted, #76695E);
            font-size: 13px;
            max-width: 340px;
        }
        .panel th.actions-col {
            text-align: right;
        }
        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
            flex-wrap: nowrap;
        }
        .hint-note {
            margin-top: 14px;
            padding: 10px 14px;
            border-radius: 10px;
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            color: var(--text-muted, #76695E);
            font-size: 12.5px;
        }

        @media (max-width: 720px) {
            .search-wrap,
            .filter-group select {
                max-width: none;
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
            <h2>Danh mục thiết bị</h2>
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
                        <div class="pretitle">Cơ sở vật chất &amp; tài sản</div>
                        <h3>Danh mục thiết bị &amp; giá đền bù</h3>
                    </div>
                    <div class="dash-hero-actions">
                        <a href="<%= ctx %>/quanly/phong" class="btn-outline-ynwa">Quản lý phòng</a>
                        <a href="<%= ctx %>/quanly/sodophong" class="btn-outline-ynwa">Sơ đồ phòng</a>
                        <a href="<%= ctx %>/quanly/thietbi?action=them" class="btn-primary-ynwa">+ Thêm thiết bị</a>
                    </div>
                </div>
            </div>

            <div class="panel filter-panel">
                <div class="filter-group">
                    <div class="search-wrap">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
                        <input type="text" id="searchInput" placeholder="Tìm tên thiết bị, loại, mô tả..." oninput="locThietBi()">
                    </div>
                    <select id="loaiFilter" onchange="locThietBi()">
                        <option value="">-- Tất cả loại thiết bị --</option>
                    </select>
                    <button type="button" class="btn-outline-ynwa" onclick="xoaLoc()">Xóa lọc</button>
                </div>
            </div>

            <c:set var="tongTb" value="0"/>
            <c:forEach var="t" items="${dsThietBi}">
                <c:set var="tongTb" value="${tongTb + 1}"/>
            </c:forEach>

            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <span class="head-icon" aria-hidden="true">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"/><polyline points="3.27 6.96 12 12.01 20.73 6.96"/><line x1="12" y1="22.08" x2="12" y2="12"/></svg>
                        </span>
                        <h3>Danh sách thiết bị</h3>
                    </div>
                    <span class="count-chip" id="tbCountChip">${tongTb} thiết bị</span>
                </div>

                <div class="table-responsive">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Tên thiết bị</th>
                                <th>Loại</th>
                                <th class="num-col">Giá đền bù</th>
                                <th>Mô tả</th>
                                <th class="actions-col">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody id="tbBody">
                            <c:choose>
                                <c:when test="${empty dsThietBi}">
                                    <tr>
                                        <td colspan="6" class="empty">Chưa có thiết bị nào trong danh mục</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="t" items="${dsThietBi}">
                                        <tr class="tb-row" data-loai="<c:out value='${t.loai}'/>">
                                            <td><span class="id-code">#${t.id}</span></td>
                                            <td class="equip-name"><c:out value="${t.tenThietBi}"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${not empty t.loai}">
                                                        <span class="badge-loai"><c:out value="${t.loai}"/></span>
                                                    </c:when>
                                                    <c:otherwise>-</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="num-col price-val">
                                                <fmt:formatNumber value="${t.donGia}" pattern="#,##0"/> đ
                                            </td>
                                            <td class="desc-cell">
                                                <c:choose>
                                                    <c:when test="${not empty t.moTa}"><c:out value="${t.moTa}"/></c:when>
                                                    <c:otherwise>-</c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <a href="<%= ctx %>/quanly/thietbi?action=sua&id=${t.id}" class="btn-outline-ynwa btn-row">Sửa</a>
                                                    <form action="<%= ctx %>/quanly/thietbi" method="post" style="display:inline;"
                                                          data-ten="<c:out value='${t.tenThietBi}'/>"
                                                          onsubmit="return confirm('Xóa thiết bị ' + this.dataset.ten + '?');">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="xoa">
                                                        <input type="hidden" name="id" value="${t.id}">
                                                        <button type="submit" class="btn-danger-ynwa btn-row">Xóa</button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    <tr id="emptyFilterRow" style="display: none;">
                                        <td colspan="6" class="empty">Không tìm thấy thiết bị phù hợp</td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>

                <div class="hint-note">
                    Giá đền bù ở đây là giá tham chiếu khi ghi nhận hỏng hóc. Khi sửa giá mới, các biên bản đền bù và hóa đơn cũ vẫn giữ nguyên giá đã chốt tại thời điểm xảy ra sự cố.
                </div>
            </div>
        </div>
    </div>

</div>

<script>
    (function () {
        var rows = document.querySelectorAll('#tbBody tr.tb-row');
        var loaiSelect = document.getElementById('loaiFilter');
        if (!loaiSelect || rows.length === 0) return;

        var loaiSet = {};
        rows.forEach(function (r) {
            var v = (r.getAttribute('data-loai') || '').trim();
            if (v) loaiSet[v] = true;
        });

        Object.keys(loaiSet).sort(function (a, b) {
            return a.localeCompare(b, 'vi');
        }).forEach(function (loai) {
            var opt = document.createElement('option');
            opt.value = loai;
            opt.textContent = loai;
            loaiSelect.appendChild(opt);
        });
    })();

    function locThietBi() {
        var q = (document.getElementById('searchInput').value || '').toLowerCase().trim();
        var loai = (document.getElementById('loaiFilter').value || '').trim();
        var rows = document.querySelectorAll('#tbBody tr.tb-row');
        var hien = 0;

        rows.forEach(function (r) {
            var text = (r.textContent || '').toLowerCase();
            var rLoai = (r.getAttribute('data-loai') || '').trim();
            var khopQ = !q || text.indexOf(q) !== -1;
            var khopLoai = !loai || rLoai === loai;
            var show = khopQ && khopLoai;
            r.style.display = show ? '' : 'none';
            if (show) hien++;
        });

        var emptyRow = document.getElementById('emptyFilterRow');
        if (emptyRow) emptyRow.style.display = (rows.length > 0 && hien === 0) ? '' : 'none';

        var chip = document.getElementById('tbCountChip');
        if (chip) {
            chip.textContent = (q || loai)
                ? (hien + ' / ' + rows.length + ' thiết bị')
                : (rows.length + ' thiết bị');
        }
    }

    function xoaLoc() {
        document.getElementById('searchInput').value = '';
        document.getElementById('loaiFilter').value = '';
        locThietBi();
    }
</script>
</body>
</html>
