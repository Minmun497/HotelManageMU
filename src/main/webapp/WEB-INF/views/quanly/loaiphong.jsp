<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";
    String baseUrl = prefix + "/loaiphong";
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "Q";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý loại phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
        /* Thống kê nhanh */
        .kpi-strip {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 14px;
            margin-bottom: 20px;
        }
        .kpi-card {
            background: #FFFFFF;
            border: 1px solid var(--border-hairline);
            border-top: 3px solid var(--sand-400);
            border-radius: 14px;
            padding: 15px 18px;
            box-shadow: var(--shadow-sm);
            display: flex;
            flex-direction: column;
            gap: 4px;
        }
        .kpi-card.is-dem { border-top-color: #2563EB; }
        .kpi-card.is-gio { border-top-color: #D97706; }
        .kpi-label {
            font-size: 11.5px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-muted);
        }
        .kpi-num {
            font-family: var(--font-2);
            font-size: 25px;
            font-weight: 800;
            color: var(--espresso-900);
            line-height: 1.15;
            font-variant-numeric: tabular-nums;
        }

        /* Thanh công cụ */
        .toolbar-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            align-items: center;
            justify-content: space-between;
            padding-bottom: 16px;
            margin-bottom: 16px;
            border-bottom: 1px solid var(--border-hairline);
        }
        .btn-group {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
        }

        .btn-primary-ynwa {
            height: 40px;
            padding: 0 20px;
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
            gap: 6px;
            white-space: nowrap;
            cursor: pointer;
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.22);
            transition: var(--transition);
        }
        .btn-primary-ynwa:hover {
            background: var(--espresso-800);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 6px 16px rgba(26, 19, 14, 0.22);
        }
        .btn-outline-ynwa {
            height: 36px;
            padding: 0 14px;
            border-radius: 9px;
            border: 1.5px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-outline-ynwa:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
            transform: none;
            box-shadow: none;
        }
        .btn-outline-sm {
            height: 32px;
            padding: 0 12px;
            font-size: 12.5px;
            border-radius: 8px;
        }
        .btn-danger-ynwa {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            border: 1.5px solid #F2B8B5;
            background: #FFF6F6;
            color: #B42318;
            font-family: var(--font-1);
            font-size: 12.5px;
            font-weight: 600;
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: var(--transition);
        }
        .btn-danger-ynwa:hover {
            background: #FEE4E2;
            border-color: #E28681;
            color: #912018;
            transform: none;
            box-shadow: none;
        }

        /* Card thêm nhanh */
        .inline-card {
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            border-left: 4px solid var(--sand-500);
            border-radius: 12px;
            padding: 18px 20px;
            margin-bottom: 18px;
        }
        .inline-card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            padding-bottom: 12px;
            margin-bottom: 14px;
            border-bottom: 1px dashed var(--sand-200);
        }
        .inline-card-header h4 {
            margin: 0;
            font-family: var(--font-2);
            font-size: 15px;
            font-weight: 700;
            color: var(--espresso-900);
        }
        .inline-form-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 14px 16px;
        }
        .span-2 {
            grid-column: span 2;
        }
        .field-box {
            display: flex;
            flex-direction: column;
            gap: 6px;
            min-width: 0;
        }
        .field-box label {
            font-size: 12.5px;
            font-weight: 600;
            color: var(--espresso-800);
        }
        .field-box input,
        .field-box select {
            width: 100%;
            height: 40px;
            padding: 0 12px;
            border: 1.5px solid var(--sand-200);
            border-radius: 9px;
            background: #FFFFFF;
            color: var(--espresso-900);
            font-family: var(--font-1);
            font-size: 13.5px;
            outline: none;
            box-sizing: border-box;
            transition: var(--transition);
        }
        .field-box input:focus,
        .field-box select:focus {
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }
        .inline-foot {
            display: flex;
            justify-content: flex-end;
            gap: 8px;
            margin-top: 16px;
            padding-top: 14px;
            border-top: 1px solid var(--sand-200);
        }

        /* Bảng */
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
            color: var(--espresso-900);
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
        .order-id {
            font-family: var(--font-2);
            font-weight: 800;
            color: var(--espresso-900);
        }
        .cap-pill {
            display: inline-flex;
            padding: 3px 10px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            color: var(--espresso-800);
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }
        .status-pill {
            display: inline-flex;
            align-items: center;
            padding: 4px 11px;
            border-radius: 999px;
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }
        .st-dem { background: var(--info-bg, #EAF2FF); color: var(--info-text, #1E40AF); }
        .st-gio { background: #FEF3C7; color: #92400E; }
        .st-khac { background: var(--muted-bg, #EFECE8); color: var(--muted-text, #5F544A); }

        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
        }
        .alert-error {
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #A61B1B);
            border: 1px solid #F5B5B5;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 18px;
            font-size: 13.5px;
            font-weight: 500;
        }

        @media (max-width: 900px) {
            .inline-form-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
            .span-2 {
                grid-column: span 2;
            }
        }
        @media (max-width: 600px) {
            .inline-form-grid {
                grid-template-columns: 1fr;
            }
            .span-2 {
                grid-column: span 1;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Quản lý loại phòng</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; Quản lý</span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-error"><c:out value="${loi}"/></div>
            </c:if>

            <c:if test="${not empty dsLoaiPhong}">
                <c:set var="cntQuaDem" value="0" />
                <c:set var="cntTheoGio" value="0" />
                <c:forEach var="item" items="${dsLoaiPhong}">
                    <c:if test="${item.hinhThuc == 'QUA_DEM'}"><c:set var="cntQuaDem" value="${cntQuaDem + 1}" /></c:if>
                    <c:if test="${item.hinhThuc == 'THEO_GIO'}"><c:set var="cntTheoGio" value="${cntTheoGio + 1}" /></c:if>
                </c:forEach>
                <div class="kpi-strip">
                    <div class="kpi-card">
                        <span class="kpi-label">Tổng loại phòng</span>
                        <span class="kpi-num">${dsLoaiPhong.size()}</span>
                    </div>
                    <div class="kpi-card is-dem">
                        <span class="kpi-label">Thuê qua đêm</span>
                        <span class="kpi-num">${cntQuaDem}</span>
                    </div>
                    <div class="kpi-card is-gio">
                        <span class="kpi-label">Thuê theo giờ</span>
                        <span class="kpi-num">${cntTheoGio}</span>
                    </div>
                </div>
            </c:if>

            <div class="panel">
                <div class="toolbar-bar">
                    <div class="btn-group">
                        <a href="<%= prefix %>/phong" class="btn-outline-ynwa">&laquo; Về quản lý phòng</a>
                    </div>
                    <div class="btn-group">
                        <button type="button" class="btn-primary-ynwa" onclick="toggleThemLoai()">+ Thêm loại phòng</button>
                    </div>
                </div>

                <div id="boxThemLoai" class="inline-card" style="display: none;">
                    <div class="inline-card-header">
                        <h4>Thêm loại phòng mới</h4>
                        <button type="button" class="btn-outline-ynwa btn-outline-sm" onclick="toggleThemLoai()">Đóng</button>
                    </div>
                    <form method="post" action="<%= baseUrl %>">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="luu">

                        <div class="inline-form-grid">
                            <div class="field-box">
                                <label for="tenLoaiNew">Tên loại phòng *</label>
                                <input type="text" id="tenLoaiNew" name="tenLoai" placeholder="VD: Phòng VIP..." required>
                            </div>

                            <div class="field-box">
                                <label for="hinhThucNew">Hình thức thuê *</label>
                                <select id="hinhThucNew" name="hinhThuc" required>
                                    <option value="QUA_DEM">Qua đêm</option>
                                    <option value="THEO_GIO">Theo giờ</option>
                                </select>
                            </div>

                            <div class="field-box">
                                <label for="donGiaNew">Đơn giá (VNĐ) *</label>
                                <input type="number" id="donGiaNew" name="donGia" min="0" step="1000" placeholder="VD: 500000" required>
                            </div>

                            <div class="field-box">
                                <label for="sucChuaNew">Sức chứa (người) *</label>
                                <input type="number" id="sucChuaNew" name="sucChua" min="1" value="2" required>
                            </div>

                            <div class="field-box span-2">
                                <label for="moTaNew">Mô tả</label>
                                <input type="text" id="moTaNew" name="moTa" placeholder="VD: 1 giường đôi, ban công...">
                            </div>
                        </div>

                        <div class="inline-foot">
                            <button type="button" class="btn-outline-ynwa" onclick="toggleThemLoai()">Hủy</button>
                            <button type="submit" class="btn-primary-ynwa">Lưu loại phòng</button>
                        </div>
                    </form>
                </div>

                <div class="table-wrap">
                    <table class="ynwa-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Tên loại</th>
                                <th>Hình thức</th>
                                <th class="num-col">Đơn giá</th>
                                <th>Sức chứa</th>
                                <th>Mô tả</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsLoaiPhong}">
                                    <tr>
                                        <td colspan="7" class="empty" style="text-align: center; padding: 36px; color: var(--text-muted);">
                                            Chưa có loại phòng nào
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="lp" items="${dsLoaiPhong}">
                                        <tr>
                                            <td><span class="order-id">#${lp.id}</span></td>
                                            <td><strong><c:out value="${lp.tenLoai}"/></strong></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${lp.hinhThuc == 'QUA_DEM'}">
                                                        <span class="status-pill st-dem">Qua đêm</span>
                                                    </c:when>
                                                    <c:when test="${lp.hinhThuc == 'THEO_GIO'}">
                                                        <span class="status-pill st-gio">Theo giờ</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="status-pill st-khac"><c:out value="${lp.hinhThuc}"/></span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="num-col"><strong><fmt:formatNumber value="${lp.donGia}" pattern="#,##0"/> đ</strong></td>
                                            <td><span class="cap-pill">${lp.sucChua} người</span></td>
                                            <td style="color: var(--text-muted);"><c:out value="${not empty lp.moTa ? lp.moTa : '-'}"/></td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <a href="<%= baseUrl %>?action=sua&id=${lp.id}" class="btn-outline-ynwa btn-outline-sm">Sửa</a>
                                                    <form method="post" action="<%= baseUrl %>" style="display:inline;"
<<<<<<< HEAD
                                                          data-ten="<c:out value='${lp.tenLoai}'/>"
                                                          onsubmit="return confirm('Xóa loại phòng ' + this.getAttribute('data-ten') + '?');">
=======
                                                          data-ten-loai="<c:out value='${lp.tenLoai}'/>"
                                                          onsubmit="return confirm('Xóa loại phòng ' + this.dataset.tenLoai + '?');">
>>>>>>> 0bfe86c63a9ee8daa498aad8210bfbe18a9bf257
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="xoa">
                                                        <input type="hidden" name="id" value="${lp.id}">
                                                        <button type="submit" class="btn-danger-ynwa">Xóa</button>
                                                    </form>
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
    function toggleThemLoai() {
        var box = document.getElementById("boxThemLoai");
        if (box) {
            var mo = (box.style.display === "none");
            box.style.display = mo ? "block" : "none";
            if (mo) {
                var input = box.querySelector("input[name='tenLoai']");
                if (input) input.focus();
            }
        }
    }
</script>
</body>
</html>
