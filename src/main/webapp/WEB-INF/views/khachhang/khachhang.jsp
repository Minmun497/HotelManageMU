<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String relativeBase = (quanLy ? "/quanly" : "/letan") + "/khachhang";
    String baseUrl = ctx + relativeBase;
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String vaiTroLabel = quanLy ? "Quản lý" : (currentUser != null && "LE_TAN".equals(currentUser.getVaiTro()) ? "Lễ tân" : (currentUser != null && "KHACH_HANG".equals(currentUser.getVaiTro()) ? "Khách hàng" : "Không xác định"));
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : (quanLy ? "Q" : "L");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý khách hàng - YOU'LL NEVER WALK ALONE HOTEL</title>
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
        .head-title-wrap {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .head-icon {
            width: 34px;
            height: 34px;
            border-radius: 9px;
            background: var(--sand-100);
            color: var(--espresso-800);
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        .panel-head-row h3 {
            margin: 0;
            font-family: var(--font-2);
            font-size: 16.5px;
            font-weight: 700;
            color: var(--espresso-900);
        }
        .count-chip {
            display: inline-flex;
            padding: 3px 10px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            color: var(--espresso-800);
            font-size: 12px;
            font-weight: 700;
            white-space: nowrap;
        }

        /* Khung thêm mới */
        .form-card {
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            border-left: 4px solid var(--sand-500);
        }
        .form-card .panel-head-row {
            border-bottom: 1px dashed var(--sand-200);
            margin-bottom: 18px;
        }
        .inline-form-grid {
            display: grid;
            grid-template-columns: repeat(3, minmax(0, 1fr));
            gap: 16px 18px;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            min-width: 0;
        }
        .form-field.span-2 {
            grid-column: span 2;
        }
        .form-field label {
            font-size: 12.5px;
            font-weight: 600;
            color: var(--espresso-800);
        }
        .form-field input {
            width: 100%;
            height: 41px;
            padding: 0 13px;
            border: 1.5px solid var(--sand-200);
            border-radius: 10px;
            background: #FFFFFF;
            color: var(--espresso-900);
            font-family: var(--font-1);
            font-size: 13.5px;
            outline: none;
            box-sizing: border-box;
            transition: var(--transition);
        }
        .form-field input:focus {
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }
        .form-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-top: 18px;
            padding-top: 14px;
            border-top: 1px solid var(--sand-200);
        }

        /* Thanh tìm kiếm */
        .toolbar-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
        }
        .search-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
            flex: 1;
            min-width: 240px;
        }
        .search-bar input {
            flex: 1;
            min-width: 220px;
            max-width: 340px;
            height: 38px;
            padding: 0 13px;
            border: 1.5px solid var(--sand-200);
            border-radius: 10px;
            background: #FCFAF7;
            color: var(--espresso-900);
            font-family: var(--font-1);
            font-size: 13.5px;
            outline: none;
            box-sizing: border-box;
            transition: var(--transition);
        }
        .search-bar input:focus {
            background: #FFFFFF;
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }

        /* Nút */
        .btn-primary-ynwa {
            height: 38px;
            padding: 0 18px;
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
        .btn-dark-ynwa {
            height: 38px;
            padding: 0 16px;
            border-radius: 10px;
            border: none;
            background: var(--espresso-800);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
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
        .btn-dark-ynwa:hover {
            background: var(--espresso-900);
            color: #FFFFFF;
            transform: translateY(-1px);
            box-shadow: 0 4px 10px rgba(26, 19, 14, 0.2);
        }
        .btn-outline-ynwa {
            height: 32px;
            padding: 0 12px;
            border-radius: 8px;
            border: 1.5px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 12.5px;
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
        .btn-outline-ynwa.btn-lg {
            height: 38px;
            padding: 0 16px;
            border-radius: 10px;
            font-size: 13px;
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
            white-space: nowrap;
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

        .cus-id {
            font-family: var(--font-2);
            font-weight: 800;
            color: var(--espresso-900);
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
        .st-yes { background: #DCFCE7; color: #166534; }
        .st-no { background: var(--sand-100); color: var(--espresso-800); }
        .row-actions {
            display: inline-flex;
            align-items: center;
            justify-content: flex-end;
            gap: 6px;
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
            border-top: 1px solid var(--border-hairline);
            font-size: 13px;
        }
        .pagination a {
            min-width: 34px;
            height: 34px;
            padding: 0 10px;
            border: 1.5px solid var(--sand-200);
            border-radius: 8px;
            text-decoration: none;
            color: var(--espresso-800);
            background: #FFFFFF;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: var(--transition);
        }
        .pagination a:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
        }
        .pagination .active-page {
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            border-color: transparent;
            box-shadow: 0 3px 8px rgba(142, 101, 64, 0.25);
        }

        /* Thông báo */
        .alert-loi {
            background: var(--err-bg, #FCEAEA);
            color: var(--err-text, #A61B1B);
            border: 1px solid #F5B5B5;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 16px;
            font-size: 13.5px;
            font-weight: 500;
        }

        @media (max-width: 900px) {
            .inline-form-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
            .form-field.span-2 {
                grid-column: 1 / -1;
            }
        }
        @media (max-width: 620px) {
            .inline-form-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Quản lý khách hàng</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <%= vaiTroLabel %></span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <div id="boxThemKhach" class="panel form-card" style="display: ${not empty loiThem ? 'block' : 'none'};">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                                <circle cx="9" cy="7" r="4"/>
                                <line x1="19" y1="8" x2="19" y2="14"/>
                                <line x1="22" y1="11" x2="16" y2="11"/>
                            </svg>
                        </div>
                        <h3>Thêm khách hàng mới</h3>
                    </div>
                </div>

                <c:if test="${not empty loiThem}">
                    <div class="alert-loi"><c:out value="${loiThem}"/></div>
                </c:if>

                <form method="post" action="<%= baseUrl %>">
                    <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                    <input type="hidden" name="action" value="luu">

                    <div class="inline-form-grid">
                        <div class="form-field">
                            <label for="addHoTen">Họ tên *</label>
                            <input type="text" id="addHoTen" name="hoTen" value="<c:out value='${khachNhap.hoTen}'/>" placeholder="Nhập họ tên khách..." required>
                        </div>

                        <div class="form-field">
                            <label for="addSdt">Số điện thoại *</label>
                            <input type="text" id="addSdt" name="sdt" value="<c:out value='${khachNhap.sdt}'/>" inputmode="tel" placeholder="VD: 0912345678" required>
                        </div>

                        <div class="form-field">
                            <label for="addCccd">CCCD</label>
                            <input type="text" id="addCccd" name="cccd" value="<c:out value='${khachNhap.cccd}'/>" inputmode="numeric" placeholder="Số căn cước công dân...">
                        </div>

                        <div class="form-field">
                            <label for="addEmail">Email</label>
                            <input type="email" id="addEmail" name="email" value="<c:out value='${khachNhap.email}'/>" placeholder="example@gmail.com">
                        </div>

                        <div class="form-field span-2">
                            <label for="addDiaChi">Địa chỉ</label>
                            <input type="text" id="addDiaChi" name="diaChi" value="<c:out value='${khachNhap.diaChi}'/>" placeholder="Tỉnh / Thành phố...">
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn-primary-ynwa">Lưu khách hàng</button>
                        <button type="button" class="btn-outline-ynwa btn-lg" onclick="toggleThemKhach()">Hủy</button>
                    </div>
                </form>
            </div>

            <div class="panel">

                <c:if test="${not empty loi}">
                    <div class="alert-loi"><c:out value="${loi}"/></div>
                </c:if>

                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                                <circle cx="9" cy="7" r="4"/>
                                <path d="M22 21v-2a4 4 0 0 0-3-3.87"/>
                                <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                            </svg>
                        </div>
                        <h3>Danh sách khách hàng</h3>
                        <c:choose>
                            <c:when test="${tongTrang > 1}">
                                <span class="count-chip">Trang ${trang}/${tongTrang}</span>
                            </c:when>
                            <c:when test="${not empty dsKhachHang}">
                                <span class="count-chip">${dsKhachHang.size()} khách hàng</span>
                            </c:when>
                        </c:choose>
                    </div>
                    <button type="button" class="btn-primary-ynwa" onclick="toggleThemKhach()">+ Thêm khách hàng</button>
                </div>

                <div class="toolbar-bar">
                    <form method="get" action="<%= baseUrl %>" class="search-bar">
                        <input type="text" name="tuKhoa" value="<c:out value='${tuKhoa}'/>" placeholder="Tìm tên, số điện thoại, CCCD...">
                        <button type="submit" class="btn-dark-ynwa">Tìm</button>
                        <c:if test="${not empty tuKhoa}">
                            <a href="<%= baseUrl %>" class="btn-outline-ynwa btn-lg">Xóa lọc</a>
                        </c:if>
                    </form>
                </div>

                <div class="table-wrap">
                    <table class="ynwa-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Họ tên</th>
                                <th>CCCD</th>
                                <th>SĐT</th>
                                <th>Email</th>
                                <th>Địa chỉ</th>
                                <th>Tài khoản</th>
                                <th style="text-align: right;">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty dsKhachHang}">
                                    <tr>
                                        <td colspan="8" class="empty" style="text-align: center; padding: 34px; color: var(--text-muted);">
                                            Không tìm thấy khách hàng phù hợp
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="kh" items="${dsKhachHang}">
                                        <tr>
                                            <td><span class="cus-id">#${kh.id}</span></td>
                                            <td><strong><c:out value="${kh.hoTen}"/></strong></td>
                                            <td style="color: var(--text-muted); white-space: nowrap;"><c:out value="${not empty kh.cccd ? kh.cccd : '-'}"/></td>
                                            <td style="white-space: nowrap;"><c:out value="${not empty kh.sdt ? kh.sdt : '-'}"/></td>
                                            <td style="color: var(--text-muted);"><c:out value="${not empty kh.email ? kh.email : '-'}"/></td>
                                            <td style="color: var(--text-muted);"><c:out value="${not empty kh.diaChi ? kh.diaChi : '-'}"/></td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${kh.taiKhoanId != null}">
                                                        <span class="status-pill st-yes">Có</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="status-pill st-no">Không</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td style="text-align: right; white-space: nowrap;">
                                                <div class="row-actions">
                                                    <a href="<%= baseUrl %>?action=sua&id=${kh.id}" class="btn-outline-ynwa">Sửa</a>
                                                    <form method="post" action="<%= baseUrl %>" style="display:inline;"
                                                          data-ho-ten="<c:out value='${kh.hoTen}'/>"
                                                          onsubmit="return confirm('Xóa khách hàng ' + this.dataset.hoTen + '?');">
                                                        <input type="hidden" name="csrfToken" value="<c:out value='${sessionScope.csrfToken}'/>">
                                                        <input type="hidden" name="action" value="xoa">
                                                        <input type="hidden" name="id" value="${kh.id}">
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

                <c:if test="${tongTrang > 1}">
                    <div class="pagination">
                        <c:forEach begin="1" end="${tongTrang}" var="i">
                            <c:url var="pageUrl" value="<%= relativeBase %>">
                                <c:param name="tuKhoa" value="${tuKhoa}"/>
                                <c:param name="trang" value="${i}"/>
                            </c:url>
                            <a href="${pageUrl}" class="${i == trang ? 'active-page' : ''}">${i}</a>
                        </c:forEach>
                    </div>
                </c:if>

            </div>
        </div>
    </div>

</div>

<script>
    function toggleThemKhach() {
        var box = document.getElementById("boxThemKhach");
        if (!box) return;
        var mo = (window.getComputedStyle(box).display === "none");
        box.style.display = mo ? "block" : "none";
        if (mo) {
            var input = box.querySelector("input[name='hoTen']");
            if (input) input.focus();
        }
    }
</script>
</body>
</html>
