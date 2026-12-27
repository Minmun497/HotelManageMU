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
    String vaiTroLabel = quanLy ? "Quản lý" : (currentUser != null && "LE_TAN".equals(currentUser.getVaiTro()) ? "Lễ tân" : (currentUser != null && "KHACH_HANG".equals(currentUser.getVaiTro()) ? "Khách hàng" : "Không xác định"));
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : (quanLy ? "Q" : "L");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Gọi dịch vụ - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
        /* Thanh chọn phòng */
        .toolbar-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            align-items: center;
            justify-content: space-between;
        }
        .select-room-form {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .select-room-form label {
            font-size: 13.5px;
            font-weight: 600;
            color: var(--espresso-800);
            white-space: nowrap;
        }
        .select-room-form select {
            min-width: 240px;
            height: 40px;
            padding: 0 12px;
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
        .select-room-form select:focus {
            background: #FFFFFF;
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }
        .btn-group {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            align-items: center;
        }

        /* Header card */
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
        .room-badge {
            display: inline-flex;
            align-items: center;
            padding: 4px 10px;
            border-radius: 8px;
            background: var(--espresso-800);
            color: #FFFFFF;
            font-family: var(--font-2);
            font-size: 12.5px;
            font-weight: 800;
            white-space: nowrap;
        }
        .guest-chip {
            display: inline-flex;
            align-items: center;
            padding: 4px 11px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            color: var(--espresso-800);
            font-size: 12.5px;
            font-weight: 600;
        }
        .sum-chip {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 5px 12px;
            border-radius: 999px;
            background: var(--sand-100);
            color: var(--espresso-900);
            font-size: 12.5px;
            font-weight: 700;
            font-variant-numeric: tabular-nums;
        }

        /* Card thêm dịch vụ */
        .form-card {
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            border-left: 4px solid var(--sand-500);
        }
        .form-card .panel-head-row {
            border-bottom: 1px dashed var(--sand-200);
        }
        .form-grid {
            display: grid;
            grid-template-columns: 1.4fr 0.6fr 1.2fr;
            gap: 16px 18px;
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
        .form-field input:focus,
        .form-field select:focus {
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }
        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            margin-top: 18px;
            padding-top: 14px;
            border-top: 1px solid var(--sand-200);
        }

        /* Nút */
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
        .ynwa-table tbody tr:hover { background: #FCFAF7; }
        .num-col {
            text-align: right !important;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
        }
        .qty-pill {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            min-width: 28px;
            padding: 3px 10px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            color: var(--espresso-800);
            font-size: 12.5px;
            font-weight: 700;
            font-variant-numeric: tabular-nums;
        }
        .total-row td {
            background: var(--sand-50) !important;
            border-top: 2px solid var(--sand-200);
            border-bottom: none;
            font-size: 14.5px;
            font-weight: 800;
            color: var(--espresso-900);
            padding: 15px 14px;
        }
        .empty-state {
            text-align: center;
            padding: 34px 16px;
            color: var(--text-muted);
            font-size: 13.5px;
            background: #FCFAF7;
            border: 1px dashed var(--sand-200);
            border-radius: 12px;
        }

        /* Thông báo */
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
        .alert-ok {
            background: #F0FDF4;
            color: #166534;
            border: 1px solid #BBF7D0;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 18px;
            font-size: 13.5px;
            font-weight: 600;
        }

        @media (max-width: 900px) {
            .form-grid {
                grid-template-columns: 1fr 1fr;
            }
            .form-field.span-full {
                grid-column: 1 / -1;
            }
        }
        @media (max-width: 620px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            .select-room-form select {
                min-width: 0;
                width: 100%;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Gọi dịch vụ cho phòng đang ở</h2>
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
            <c:if test="${param.ok == '1'}">
                <div class="alert-ok">Đã cập nhật dịch vụ thành công!</div>
            </c:if>

            <!-- CHỌN PHÒNG ĐANG LƯU TRÚ -->
            <div class="panel">
                <div class="toolbar-bar">
                    <form action="${base}" method="get" class="select-room-form">
                        <c:if test="${not empty dichVuChon}">
                            <input type="hidden" name="dichVuId" value="${dichVuChon}">
                        </c:if>
                        <label for="datPhongId">Phòng đang có khách:</label>
                        <select id="datPhongId" name="datPhongId" onchange="if (this.value) this.form.submit();">
                            <option value="">-- Chọn phòng --</option>
                            <c:forEach var="b" items="${dsDangO}">
                                <option value="${b.id}" ${booking.id == b.id ? 'selected' : ''}>
                                    Phòng ${b.soPhong} - <c:out value="${b.tenKhach}"/>
                                </option>
                            </c:forEach>
                        </select>
                        <button type="submit" class="btn-primary-ynwa">Chọn</button>
                    </form>

                    <div class="btn-group">
                        <a href="<%= prefix %>/checkin" class="btn-outline-ynwa">&laquo; Về Check-in / Check-out</a>
                        <a href="<%= prefix %>/datphong" class="btn-outline-ynwa">&laquo; Về đặt phòng</a>
                    </div>
                </div>
            </div>

            <c:if test="${booking != null}">
                <!-- FORM THÊM DỊCH VỤ CHO PHÒNG -->
                <div class="panel form-card">
                    <div class="panel-head-row">
                        <div class="head-title-wrap">
                            <div class="head-icon">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M17 8h1a4 4 0 1 1 0 8h-1"/>
                                    <path d="M3 8h14v9a4 4 0 0 1-4 4H7a4 4 0 0 1-4-4Z"/>
                                    <line x1="6" y1="2" x2="6" y2="4"/>
                                    <line x1="10" y1="2" x2="10" y2="4"/>
                                    <line x1="14" y1="2" x2="14" y2="4"/>
                                </svg>
                            </div>
                            <h3>Thêm dịch vụ</h3>
                            <span class="room-badge">Phòng ${booking.soPhong}</span>
                            <span class="guest-chip"><c:out value="${booking.tenKhach}"/></span>
                        </div>
                    </div>

                    <form action="${base}" method="post">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="them">
                        <input type="hidden" name="datPhongId" value="${booking.id}">

                        <div class="form-grid">
                            <div class="form-field">
                                <label for="dichVuId">Dịch vụ *</label>
                                <select id="dichVuId" name="dichVuId">
                                    <option value="0">-- Chọn dịch vụ --</option>
                                    <c:forEach var="v" items="${dsDichVu}">
                                        <option value="${v.id}" ${dichVuChon == v.id ? 'selected' : ''}>
                                            <c:out value="${v.tenDichVu}"/> (<fmt:formatNumber value="${v.donGia}" pattern="#,##0"/> đ)
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>

                            <div class="form-field">
                                <label for="soLuong">Số lượng *</label>
                                <input type="number" id="soLuong" name="soLuong" min="1" max="100" value="<c:out value='${empty soLuongNhap ? 1 : soLuongNhap}'/>" required>
                            </div>

                            <div class="form-field span-full">
                                <label for="ghiChu">Ghi chú</label>
                                <input type="text" id="ghiChu" name="ghiChu" maxlength="255" placeholder="VD: Giao lên phòng lúc 7h..." value="<c:out value='${ghiChuNhap}'/>">
                            </div>
                        </div>

                        <div class="form-actions">
                            <button type="submit" class="btn-primary-ynwa">+ Thêm dịch vụ</button>
                        </div>
                    </form>
                </div>

                <!-- DANH SÁCH DỊCH VỤ ĐÃ GỌI -->
                <div class="panel">
                    <div class="panel-head-row">
                        <div class="head-title-wrap">
                            <div class="head-icon">
                                <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <line x1="8" y1="6" x2="21" y2="6"/>
                                    <line x1="8" y1="12" x2="21" y2="12"/>
                                    <line x1="8" y1="18" x2="21" y2="18"/>
                                    <line x1="3" y1="6" x2="3.01" y2="6"/>
                                    <line x1="3" y1="12" x2="3.01" y2="12"/>
                                    <line x1="3" y1="18" x2="3.01" y2="18"/>
                                </svg>
                            </div>
                            <h3>Dịch vụ đã gọi</h3>
                        </div>
                        <c:if test="${not empty dsSuDung}">
                            <span class="sum-chip">${dsSuDung.size()} lượt &bull; <fmt:formatNumber value="${tongDichVu}" pattern="#,##0"/> đ</span>
                        </c:if>
                    </div>

                    <c:choose>
                        <c:when test="${empty dsSuDung}">
                            <div class="empty-state">Chưa gọi dịch vụ nào cho phòng này.</div>
                        </c:when>
                        <c:otherwise>
                            <div class="table-wrap">
                                <table class="ynwa-table">
                                    <thead>
                                        <tr>
                                            <th>Dịch vụ</th>
                                            <th class="num-col">Số lượng</th>
                                            <th class="num-col">Đơn giá</th>
                                            <th class="num-col">Thành tiền</th>
                                            <th>Ngày</th>
                                            <th>Ghi chú</th>
                                            <th style="text-align: right; width: 96px;">Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="u" items="${dsSuDung}">
                                            <tr>
                                                <td><strong><c:out value="${u.tenDichVu}"/></strong></td>
                                                <td class="num-col"><span class="qty-pill">${u.soLuong}</span></td>
                                                <td class="num-col"><fmt:formatNumber value="${u.donGia}" pattern="#,##0"/> đ</td>
                                                <td class="num-col"><strong><fmt:formatNumber value="${u.thanhTien}" pattern="#,##0"/> đ</strong></td>
                                                <td style="color: var(--text-muted); white-space: nowrap;">${u.ngaySuDung}</td>
                                                <td style="color: var(--text-muted);"><c:out value="${not empty u.ghiChu ? u.ghiChu : '-'}"/></td>
                                                <td style="text-align: right; white-space: nowrap;">
                                                    <form action="${base}" method="post" style="display:inline;"
                                                          onsubmit="return confirm('Xóa dòng dịch vụ này?')">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="xoa">
                                                        <input type="hidden" name="datPhongId" value="${booking.id}">
                                                        <input type="hidden" name="id" value="${u.id}">
                                                        <button type="submit" class="btn-danger-ynwa">Xóa</button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        <tr class="total-row">
                                            <td colspan="3">Tổng dịch vụ</td>
                                            <td class="num-col"><fmt:formatNumber value="${tongDichVu}" pattern="#,##0"/> đ</td>
                                            <td colspan="3"></td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </c:if>

        </div>
    </div>

</div>
</body>
</html>
