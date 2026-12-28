<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    boolean quanLy = currentUser != null && "QUAN_LY".equals(currentUser.getVaiTro());
    String ctx = request.getContextPath();
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String vaiTroLabel = quanLy ? "Quản lý" : (currentUser != null && "LE_TAN".equals(currentUser.getVaiTro()) ? "Lễ tân" : "Người dùng");
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : (quanLy ? "Q" : "L");

    String flashOk = (String) session.getAttribute("flashOk");
    String flashLoi = (String) session.getAttribute("flashLoi");
    session.removeAttribute("flashOk");
    session.removeAttribute("flashLoi");
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Kiểm kê thiết bị &amp; Đền bù - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
        .panel-head-row {
            display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between;
            gap: 12px; border-bottom: 1px solid var(--border-hairline);
            padding-bottom: 14px; margin-bottom: 16px;
        }
        .head-title-wrap { display: flex; align-items: center; gap: 10px; flex-wrap: wrap; }
        .head-icon {
            width: 34px; height: 34px; border-radius: 9px; background: var(--sand-100);
            color: var(--espresso-800); display: flex; align-items: center; justify-content: center; flex-shrink: 0;
        }
        .panel-head-row h3 { margin: 0; font-family: var(--font-2); font-size: 16.5px; font-weight: 700; color: var(--espresso-900); }
        .sub-meta { font-size: 12.5px; color: var(--text-muted); margin-top: 2px; }
        .count-chip {
            display: inline-flex; padding: 3px 10px; border-radius: 999px;
            background: var(--sand-50); border: 1px solid var(--sand-200);
            color: var(--espresso-800); font-size: 12px; font-weight: 700; white-space: nowrap;
        }
        .hero-bar {
            display: flex; flex-wrap: wrap; gap: 14px; align-items: center; justify-content: space-between;
            padding-bottom: 14px; margin-bottom: 14px; border-bottom: 1px solid var(--border-hairline);
        }
        .hero-meta-grid { display: flex; flex-wrap: wrap; gap: 10px 22px; font-size: 13.5px; color: var(--espresso-900); }
        .hero-meta-grid span strong { color: var(--text-muted); font-weight: 600; margin-right: 4px; }
        .btn-group { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }

        .btn-primary-ynwa {
            height: 38px; padding: 0 18px; border-radius: 10px; border: none;
            background: linear-gradient(135deg, var(--sand-500, #B68D65) 0%, var(--sand-600, #8F6844) 100%);
            color: #FFFFFF; font-family: var(--font-1); font-size: 13px; font-weight: 700;
            text-decoration: none; display: inline-flex; align-items: center; justify-content: center;
            white-space: nowrap; cursor: pointer; box-shadow: 0 4px 12px rgba(142, 101, 64, 0.22);
        }
        .btn-primary-ynwa:hover { background: var(--espresso-800); color: #FFFFFF; }
        .btn-outline-ynwa {
            height: 36px; padding: 0 14px; border-radius: 9px; border: 1.5px solid var(--sand-200);
            background: #FFFFFF; color: var(--espresso-800); font-family: var(--font-1);
            font-size: 13px; font-weight: 600; text-decoration: none; display: inline-flex;
            align-items: center; justify-content: center; white-space: nowrap; cursor: pointer;
        }
        .btn-outline-ynwa:hover { background: var(--sand-100); border-color: var(--sand-400); color: var(--espresso-900); }
        .btn-row-sm { height: 32px; padding: 0 11px; border-radius: 8px; font-size: 12.5px; }
        .btn-warn-ynwa {
            height: 32px; padding: 0 11px; border-radius: 8px; border: 1.5px solid #F6D198;
            background: #FFF9EE; color: #9A4E04; font-family: var(--font-1); font-size: 12.5px;
            font-weight: 700; cursor: pointer; white-space: nowrap;
        }
        .btn-warn-ynwa:hover { background: #FEF3C7; border-color: #E0A850; }
        .btn-danger-ynwa {
            height: 32px; padding: 0 11px; border-radius: 8px; border: 1.5px solid #F2B8B5;
            background: #FFF6F6; color: #B42318; font-family: var(--font-1); font-size: 12.5px;
            font-weight: 600; cursor: pointer; white-space: nowrap;
        }
        .btn-danger-ynwa:hover { background: #FEE4E2; }

        .ynwa-alert {
            display: flex; align-items: center; gap: 12px; padding: 12px 16px; margin-bottom: 16px;
            border-radius: 12px; font-size: 13.5px; line-height: 1.45;
        }
        .alert-ok { background: #F2FBF5; color: #166534; border: 1px solid #BCE5CA; border-left: 4px solid #16A34A; }
        .alert-err { background: #FFF6F5; color: #912018; border: 1px solid #F3C4BF; border-left: 4px solid #D92D20; }
        .alert-info { background: #EFF6FF; color: #1E40AF; border: 1px solid #BFDBFE; border-left: 4px solid #2563EB; }
        .alert-warn { background: #FEF9E7; color: #92400E; border: 1px solid #F6DFA0; border-left: 4px solid #D97706; }

        .table-wrap { overflow-x: auto; }
        .ynwa-table { width: 100%; border-collapse: collapse; }
        .ynwa-table th {
            background: var(--sand-50); color: var(--text-muted); font-size: 11.5px; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.05em; padding: 12px 14px; text-align: left;
            border-bottom: 1px solid var(--border-hairline); white-space: nowrap;
        }
        .ynwa-table td {
            padding: 13px 14px; font-size: 13.5px; color: var(--espresso-900);
            border-bottom: 1px solid var(--border-hairline); vertical-align: middle;
        }
        .ynwa-table tbody tr:last-child td { border-bottom: none; }
        .ynwa-table tbody tr:hover { background: #FCFAF7; }
        .num-col { text-align: right !important; font-variant-numeric: tabular-nums; white-space: nowrap; }
        .room-badge {
            display: inline-flex; padding: 4px 10px; border-radius: 8px;
            background: var(--sand-100); color: var(--espresso-900);
            font-family: var(--font-2); font-size: 13px; font-weight: 800;
        }
        .status-pill {
            display: inline-flex; padding: 3px 10px; border-radius: 999px; font-size: 12px; font-weight: 700; white-space: nowrap;
        }
        .st-ok { background: #DCFCE7; color: #166534; }
        .st-warn { background: #FEF3C7; color: #92400E; }
        .st-bad { background: #FEE2E2; color: #B91C1C; }

        .inline-ctrl {
            height: 34px; padding: 0 10px; border: 1.5px solid var(--sand-200); border-radius: 8px;
            background: #FCFAF7; color: var(--espresso-900); font-family: var(--font-1); font-size: 13px;
        }
        .inline-ctrl:focus { outline: none; background: #FFFFFF; border-color: var(--sand-500); }
        .row-actions { display: inline-flex; align-items: center; gap: 6px; justify-content: flex-end; }
        .summary-footer {
            display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between;
            gap: 12px; margin-top: 16px; padding-top: 14px; border-top: 1.5px dashed var(--sand-200);
        }
        .total-denbu { font-family: var(--font-2); font-size: 18px; font-weight: 800; color: #B42318; font-variant-numeric: tabular-nums; }

        /* Modal đền bù */
        .ynwa-modal-backdrop {
            position: fixed; inset: 0; z-index: 1200; display: flex; align-items: center; justify-content: center;
            padding: 16px; background: rgba(24, 18, 13, 0.56); opacity: 0; pointer-events: none; transition: opacity 0.2s ease;
        }
        .ynwa-modal-backdrop.is-open { opacity: 1; pointer-events: auto; }
        .ynwa-modal {
            width: 100%; max-width: 490px; background: #FFFFFF; border: 1px solid var(--sand-200);
            border-radius: 16px; overflow: hidden; box-shadow: 0 22px 48px rgba(18, 12, 8, 0.28);
        }
        .ynwa-modal__head {
            display: flex; align-items: center; justify-content: space-between;
            padding: 18px 22px 12px; border-bottom: 1px solid var(--border-hairline);
        }
        .ynwa-modal__head h4 { margin: 0; font-family: var(--font-2); font-size: 16.5px; color: var(--espresso-900); }
        .ynwa-modal__close { border: none; background: transparent; font-size: 22px; color: var(--text-muted); cursor: pointer; }
        .ynwa-modal__body { padding: 16px 22px; display: flex; flex-direction: column; gap: 12px; }
        .ynwa-field { display: flex; flex-direction: column; gap: 5px; }
        .ynwa-field label { font-size: 12.5px; font-weight: 700; color: var(--espresso-800); }
        .ynwa-field input, .ynwa-field select, .ynwa-field textarea {
            padding: 9px 12px; border: 1.5px solid var(--sand-200); border-radius: 9px;
            font-family: var(--font-1); font-size: 13.5px; background: #FCFAF7; color: var(--espresso-900);
        }
        .ynwa-field input:focus, .ynwa-field select:focus, .ynwa-field textarea:focus {
            outline: none; background: #FFFFFF; border-color: var(--sand-500);
        }
        .field-row-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
        .modal-target-box {
            padding: 10px 12px; border-radius: 10px; background: var(--sand-50);
            border: 1px solid var(--sand-200); font-size: 13px; color: var(--espresso-900);
        }
        .chk-sync { display: flex; align-items: flex-start; gap: 8px; font-size: 12.5px; color: var(--text-muted); cursor: pointer; }
        .chk-sync input { margin-top: 2px; accent-color: #8F6844; }
        .ynwa-modal__foot {
            display: flex; justify-content: flex-end; gap: 8px; padding: 14px 22px;
            background: #FCFAF7; border-top: 1px solid var(--border-hairline);
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Kiểm kê thiết bị &amp; Đền bù</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <%= vaiTroLabel %></span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <% if (flashLoi != null && !flashLoi.isBlank()) { %>
                <div class="ynwa-alert alert-err" role="alert"><strong>Lỗi:</strong> <c:out value="<%= flashLoi %>"/></div>
            <% } %>
            <% if (flashOk != null && !flashOk.isBlank()) { %>
                <div class="ynwa-alert alert-ok" role="status"><c:out value="<%= flashOk %>"/></div>
            <% } %>
            <c:if test="${not empty loi}">
                <div class="ynwa-alert alert-err" role="alert"><strong>Không thể thực hiện:</strong> <c:out value="${loi}"/></div>
            </c:if>

            <c:choose>
                <%-- CHẾ ĐỘ 1: CHƯA CHỌN ĐƠN (mở từ sidebar /kiemke) --%>
                <c:when test="${empty booking}">
                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <div class="head-icon">
                                    <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="8" y="2" width="8" height="4" rx="1"/><path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/><path d="m9 14 2 2 4-4"/></svg>
                                </div>
                                <div>
                                    <h3>Chọn đơn đặt phòng cần kiểm kê thiết bị</h3>
                                    <div class="sub-meta">Gồm các đơn đang lưu trú và các đơn đã check-out gần đây.</div>
                                </div>
                            </div>
                            <div class="btn-group">
                                <a href="${checkinUrl}" class="btn-outline-ynwa">&larr; Check-in / Check-out</a>
                                <a href="${hoadonUrl}" class="btn-outline-ynwa">Danh sách hoá đơn</a>
                            </div>
                        </div>

                        <div class="table-wrap">
                            <table class="ynwa-table">
                                <thead>
                                    <tr>
                                        <th>Mã ĐP</th>
                                        <th>Khách hàng</th>
                                        <th>Phòng</th>
                                        <th>Thời gian ở</th>
                                        <th>Trạng thái đơn</th>
                                        <th class="num-col">Biên bản đền bù</th>
                                        <th style="text-align:right;">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty dsChoKiemKe}">
                                            <tr>
                                                <td colspan="7" style="text-align:center; padding:32px; color:var(--text-muted);">
                                                    Chưa có đơn nào đang lưu trú hoặc đã trả phòng.
                                                </td>
                                            </tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="d" items="${dsChoKiemKe}">
                                                <tr>
                                                    <td><strong>#${d.id}</strong></td>
                                                    <td>
                                                        <strong><c:out value="${d.hoTen}"/></strong>
                                                        <c:if test="${not empty d.sdt}">
                                                            <div class="sub-meta"><c:out value="${d.sdt}"/></div>
                                                        </c:if>
                                                    </td>
                                                    <td><span class="room-badge"><c:out value="${d.soPhong}"/></span></td>
                                                    <td style="white-space:nowrap;">${d.ngayDenHienThi} &rarr; ${d.ngayDiHienThi}</td>
                                                    <td>
                                                        <c:choose>
                                                            <c:when test="${d.trangThai == 'DA_NHAN_PHONG'}">
                                                                <span class="status-pill st-ok">Đang lưu trú</span>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span class="status-pill st-warn">Đã trả phòng</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td class="num-col">
                                                        <c:choose>
                                                            <c:when test="${d.soSuCo > 0}">
                                                                <strong style="color:#B42318;"><fmt:formatNumber value="${d.tongDenBu}" pattern="#,##0"/> đ</strong>
                                                                <div class="sub-meta">${d.soSuCo} mục</div>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <span style="color:var(--text-muted);">0 đ</span>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </td>
                                                    <td style="text-align:right;">
                                                        <a href="${base}?datPhongId=${d.id}" class="btn-primary-ynwa btn-row-sm">Kiểm kê</a>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </c:when>

                <%-- CHẾ ĐỘ 2: KIỂM KÊ CHI TIẾT 1 ĐƠN --%>
                <c:otherwise>
                    <c:if test="${fromCheckout}">
                        <div class="ynwa-alert alert-info" role="status">
                            <div>
                                <strong>Bước kiểm tra sau Check-out:</strong> Vui lòng rà soát thiết bị phòng
                                <strong><c:out value="${booking.soPhong}"/></strong>. Nếu có hư hỏng/mất mát, bấm <strong>Lập đền bù</strong> để tự động cộng vào hoá đơn rồi chuyển sang thanh toán.
                            </div>
                        </div>
                    </c:if>
                    <c:if test="${daThanhToan}">
                        <div class="ynwa-alert alert-warn" role="status">
                            <div>
                                <strong>Hoá đơn #${hoaDon.id} đã thanh toán:</strong> Bạn vẫn có thể cập nhật tình trạng kỹ thuật của thiết bị phòng, nhưng không thể thêm hoặc xóa khoản đền bù.
                            </div>
                        </div>
                    </c:if>

                    <div class="panel">
                        <div class="hero-bar">
                            <div>
                                <h3 style="margin:0; font-family:var(--font-2); font-size:18px; color:var(--espresso-900);">
                                    Kiểm kê đơn #${booking.id} &mdash; Phòng <span class="room-badge"><c:out value="${booking.soPhong}"/></span>
                                </h3>
                                <div class="sub-meta">Hoá đơn sẽ tự động cộng tổng tiền đền bù ở bảng biên bản bên dưới.</div>
                            </div>
                            <div class="btn-group">
                                <a href="${base}" class="btn-outline-ynwa">Danh sách kiểm kê</a>
                                <a href="${checkinUrl}" class="btn-outline-ynwa">&larr; Check-in / Out</a>
                                <c:if test="${daTraPhong}">
                                    <a href="${hoadonUrl}" class="btn-primary-ynwa">Sang hoá đơn &amp; Thanh toán &rarr;</a>
                                </c:if>
                            </div>
                        </div>
                        <div class="hero-meta-grid">
                            <span><strong>Khách hàng:</strong> <c:out value="${booking.tenKhach}"/></span>
                            <span><strong>Thời gian:</strong> ${ngayDenHienThi} &rarr; ${ngayDiHienThi}</span>
                            <span>
                                <strong>Trạng thái đơn:</strong>
                                <c:choose>
                                    <c:when test="${daTraPhong}"><span class="status-pill st-warn">Đã trả phòng</span></c:when>
                                    <c:otherwise><span class="status-pill st-ok">Đang lưu trú</span></c:otherwise>
                                </c:choose>
                            </span>
                            <span><strong>Tổng đền bù hiện tại:</strong> <strong style="color:#B42318;"><fmt:formatNumber value="${tongDenBu}" pattern="#,##0"/> đ</strong></span>
                        </div>
                    </div>

                    <!-- BẢNG 1: THIẾT BỊ TRONG PHÒNG -->
                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <h3>1. Thiết bị trong phòng <c:out value="${booking.soPhong}"/></h3>
                                <span class="count-chip">${dsThietBiPhong.size()} thiết bị</span>
                            </div>
                        </div>

                        <div class="table-wrap">
                            <table class="ynwa-table">
                                <thead>
                                    <tr>
                                        <th>Thiết bị</th>
                                        <th>Loại</th>
                                        <th class="num-col">SL</th>
                                        <th class="num-col">Giá đền bù</th>
                                        <th>Tình trạng &amp; Ghi chú phòng</th>
                                        <th style="text-align:right;">Thao tác</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty dsThietBiPhong}">
                                            <tr>
                                                <td colspan="6" style="text-align:center; padding:28px; color:var(--text-muted);">
                                                    Phòng này chưa được gán thiết bị nào.
                                                </td>
                                            </tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="tb" items="${dsThietBiPhong}">
                                                <c:set var="ttHienTai" value="${loiId == tb.id ? tinhTrangNhap : tb.tinhTrang}"/>
                                                <c:set var="gcHienTai" value="${loiId == tb.id ? ghiChuNhap : tb.ghiChu}"/>
                                                <tr>
                                                    <td><strong><c:out value="${tb.tenThietBi}"/></strong></td>
                                                    <td style="color:var(--text-muted);"><c:out value="${empty tb.loai ? '-' : tb.loai}"/></td>
                                                    <td class="num-col">${tb.soLuong}</td>
                                                    <td class="num-col" style="font-weight:700; color:var(--espresso-800);">
                                                        <fmt:formatNumber value="${tb.giaDenBu}" pattern="#,##0"/> đ
                                                    </td>
                                                    <td>
                                                        <form action="${base}" method="post" style="display:flex; flex-wrap:wrap; gap:6px; align-items:center;">
                                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                            <input type="hidden" name="action" value="capnhat">
                                                            <input type="hidden" name="datPhongId" value="${booking.id}">
                                                            <input type="hidden" name="fromCheckout" value="${fromCheckout ? '1' : '0'}">
                                                            <input type="hidden" name="id" value="${tb.id}">
                                                            <select name="tinhTrang" class="inline-ctrl">
                                                                <option value="TOT" ${ttHienTai == 'TOT' ? 'selected' : ''}>Tốt</option>
                                                                <option value="HONG" ${ttHienTai == 'HONG' ? 'selected' : ''}>Hỏng</option>
                                                                <option value="DANG_SUA" ${ttHienTai == 'DANG_SUA' ? 'selected' : ''}>Đang sửa</option>
                                                            </select>
                                                            <input type="text" name="ghiChu" class="inline-ctrl" style="min-width:190px; flex:1;"
                                                                   maxlength="255" placeholder="Ghi chú kiểm tra..." value="<c:out value='${gcHienTai}'/>">
                                                            <button type="submit" class="btn-outline-ynwa btn-row-sm">Lưu</button>
                                                        </form>
                                                    </td>
                                                    <td style="text-align:right; white-space:nowrap;">
                                                        <c:if test="${not daThanhToan}">
                                                            <button type="button" class="btn-warn-ynwa btn-denbu-trigger"
                                                                    data-id="${tb.id}"
                                                                    data-ten="<c:out value='${tb.tenThietBi}'/>"
                                                                    data-max-sl="${tb.soLuong}"
                                                                    data-gia="${tb.giaDenBu}"
                                                                    onclick="moModalDenBu(this)">Lập đền bù</button>
                                                        </c:if>
                                                    </td>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <!-- BẢNG 2: BIÊN BẢN ĐỀN BÙ -->
                    <div class="panel">
                        <div class="panel-head-row">
                            <div class="head-title-wrap">
                                <h3>2. Biên bản đền bù / hư hỏng của đơn #${booking.id}</h3>
                                <span class="count-chip">${dsDenBu.size()} khoản</span>
                            </div>
                        </div>

                        <div class="table-wrap">
                            <table class="ynwa-table">
                                <thead>
                                    <tr>
                                        <th>#</th>
                                        <th>Thiết bị</th>
                                        <th class="num-col">SL</th>
                                        <th class="num-col">Đơn giá</th>
                                        <th class="num-col">Thành tiền</th>
                                        <c:if test="${not daThanhToan}">
                                            <th style="text-align:right;">Xoá</th>
                                        </c:if>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:choose>
                                        <c:when test="${empty dsDenBu}">
                                            <tr>
                                                <td colspan="${daThanhToan ? 5 : 6}" style="text-align:center; padding:26px; color:var(--text-muted);">
                                                    Chưa có khoản đền bù nào cho đơn đặt phòng này.
                                                </td>
                                            </tr>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="db" items="${dsDenBu}">
                                                <tr>
                                                    <td>#${db.id}</td>
                                                    <td><strong><c:out value="${db.tenThietBi}"/></strong></td>
                                                    <td class="num-col">${db.soLuong}</td>
                                                    <td class="num-col"><fmt:formatNumber value="${db.donGia}" pattern="#,##0"/> đ</td>
                                                    <td class="num-col"><strong style="color:#B42318;"><fmt:formatNumber value="${db.thanhTien}" pattern="#,##0"/> đ</strong></td>
                                                    <c:if test="${not daThanhToan}">
                                                        <td style="text-align:right;">
                                                            <form action="${base}" method="post" style="display:inline;"
                                                                  onsubmit="return confirm('Xóa khoản đền bù #${db.id}?');">
                                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                                <input type="hidden" name="action" value="xoaDenBu">
                                                                <input type="hidden" name="datPhongId" value="${booking.id}">
                                                                <input type="hidden" name="fromCheckout" value="${fromCheckout ? '1' : '0'}">
                                                                <input type="hidden" name="denBuId" value="${db.id}">
                                                                <button type="submit" class="btn-danger-ynwa">Xoá</button>
                                                            </form>
                                                        </td>
                                                    </c:if>
                                                </tr>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </tbody>
                            </table>
                        </div>

                        <div class="summary-footer">
                            <div>
                                <span style="color:var(--text-muted); font-size:13px;">Tổng tiền đền bù cộng vào hoá đơn:</span>
                                <span class="total-denbu" style="margin-left:8px;"><fmt:formatNumber value="${tongDenBu}" pattern="#,##0"/> đ</span>
                            </div>
                            <c:if test="${daTraPhong}">
                                <a href="${hoadonUrl}" class="btn-primary-ynwa">Hoàn tất kiểm kê &amp; sang hoá đơn #${booking.id} &rarr;</a>
                            </c:if>
                        </div>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- MODAL LẬP BIÊN BẢN ĐỀN BÙ -->
<c:if test="${not empty booking and not daThanhToan}">
    <div id="modalDenBu" class="ynwa-modal-backdrop" role="dialog" aria-modal="true" aria-hidden="true"
         data-reopen-id="${moModalDenBu ? loiDenBuId : ''}"
         data-init-sl="<c:out value='${soLuongDenBuNhap}'/>"
         data-init-dg="<c:out value='${donGiaDenBuNhap}'/>"
         data-init-tt="<c:out value='${tinhTrangDenBuNhap}'/>"
         data-init-gc="<c:out value='${ghiChuDenBuNhap}'/>">
        <div class="ynwa-modal">
            <div class="ynwa-modal__head">
                <h4>Lập biên bản đền bù thiết bị</h4>
                <button type="button" class="ynwa-modal__close" onclick="dongModalDenBu()">&times;</button>
            </div>
            <form action="${base}" method="post">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <input type="hidden" name="action" value="themDenBu">
                <input type="hidden" name="datPhongId" value="${booking.id}">
                <input type="hidden" name="fromCheckout" value="${fromCheckout ? '1' : '0'}">
                <input type="hidden" name="id" id="dbPhongThietBiId" value="">

                <div class="ynwa-modal__body">
                    <div class="modal-target-box">
                        Phòng <strong><c:out value="${booking.soPhong}"/></strong> &mdash;
                        <strong id="dbTenThietBi">-</strong>
                        <span id="dbSoLuongMax" style="color:var(--text-muted); font-size:12px;"></span>
                    </div>

                    <div class="field-row-2">
                        <div class="ynwa-field">
                            <label for="dbTinhTrang">Loại sự cố</label>
                            <select name="tinhTrangDenBu" id="dbTinhTrang" required>
                                <option value="HONG">Hư hỏng</option>
                                <option value="MAT">Làm mất</option>
                                <option value="DANG_SUA">Cần sửa chữa</option>
                            </select>
                        </div>
                        <div class="ynwa-field">
                            <label for="dbSoLuong">Số lượng đền bù</label>
                            <input type="number" name="soLuongDenBu" id="dbSoLuong" min="1" value="1" required>
                        </div>
                    </div>

                    <div class="ynwa-field">
                        <label for="dbDonGia">Đơn giá đền bù (VNĐ / 1 cái)</label>
                        <input type="text" name="donGiaDenBu" id="dbDonGia" inputmode="numeric" placeholder="Ví dụ: 500000" required>
                        <div id="dbGiaThamChieu" style="font-size:12px; color:var(--text-muted); margin-top:2px;"></div>
                        <div id="dbTamTinh" style="font-size:12.5px; font-weight:700; color:#B42318;"></div>
                    </div>

                    <div class="ynwa-field">
                        <label for="dbGhiChu">Ghi chú hiện trạng (tối đa 255 ký tự)</label>
                        <textarea name="ghiChuDenBu" id="dbGhiChu" rows="2" maxlength="255" placeholder="Mô tả mức độ hư hỏng hoặc nguyên nhân..."></textarea>
                    </div>

                    <label class="chk-sync" for="dbCapNhatTt">
                        <input type="checkbox" id="dbCapNhatTt" name="capNhatTinhTrang" value="1" checked>
                        <span>Đồng thời cập nhật <strong>Loại sự cố</strong> và <strong>Ghi chú</strong> vào tình trạng thiết bị phòng (<strong>Hư hỏng / Làm mất</strong> &rarr; Hỏng, <strong>Cần sửa chữa</strong> &rarr; Đang sửa).</span>
                    </label>
                </div>

                <div class="ynwa-modal__foot">
                    <button type="button" class="btn-outline-ynwa" onclick="dongModalDenBu()">Hủy</button>
                    <button type="submit" class="btn-primary-ynwa">Lưu khoản đền bù</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function dinhDangVnd(n) {
            return Number(n || 0).toLocaleString('vi-VN') + ' đ';
        }

        function capNhatTamTinhDenBu() {
            var sl = parseInt(document.getElementById('dbSoLuong').value || '0', 10);
            var dgRaw = (document.getElementById('dbDonGia').value || '').replace(/[.,\s]/g, '');
            var dg = /^\d+$/.test(dgRaw) ? parseInt(dgRaw, 10) : 0;
            var tamTinhEl = document.getElementById('dbTamTinh');
            tamTinhEl.textContent = (sl > 0 && dg > 0)
                ? ('Thành tiền dự kiến: ' + dinhDangVnd(sl * dg))
                : '';
        }

        function moModalDenBu(btn, initVals) {
            var modal = document.getElementById('modalDenBu');
            var maxSl = parseInt(btn.dataset.maxSl || '1', 10);
            var refGia = parseInt(btn.dataset.gia || '0', 10);
            document.getElementById('dbPhongThietBiId').value = btn.dataset.id || '';
            document.getElementById('dbTenThietBi').textContent = btn.dataset.ten || '-';
            document.getElementById('dbSoLuongMax').textContent = '(tối đa trong phòng: ' + maxSl + ')';

            var refEl = document.getElementById('dbGiaThamChieu');
            refEl.textContent = refGia > 0
                ? ('Giá tham chiếu từ danh mục: ' + dinhDangVnd(refGia) + ' (có thể sửa; biên bản chốt theo giá tại thời điểm lập).')
                : 'Thiết bị chưa có giá tham chiếu trong danh mục, vui lòng nhập đơn giá.';

            var slEl = document.getElementById('dbSoLuong');
            var dgEl = document.getElementById('dbDonGia');
            var ttEl = document.getElementById('dbTinhTrang');
            var gcEl = document.getElementById('dbGhiChu');
            slEl.max = maxSl;

            if (initVals) {
                slEl.value = initVals.sl || '1';
                dgEl.value = (initVals.dg !== undefined && initVals.dg !== '')
                    ? initVals.dg
                    : (refGia > 0 ? String(refGia) : '');
                ttEl.value = initVals.tt || 'HONG';
                gcEl.value = initVals.gc || '';
            } else {
                slEl.value = '1';
                dgEl.value = refGia > 0 ? String(refGia) : '';
                ttEl.value = 'HONG';
                gcEl.value = '';
            }

            capNhatTamTinhDenBu();
            modal.classList.add('is-open');
            modal.setAttribute('aria-hidden', 'false');
            if (dgEl.value) {
                gcEl.focus();
            } else {
                dgEl.focus();
            }
        }

        function dongModalDenBu() {
            var modal = document.getElementById('modalDenBu');
            if (!modal) return;
            modal.classList.remove('is-open');
            modal.setAttribute('aria-hidden', 'true');
        }

        (function () {
            var modal = document.getElementById('modalDenBu');
            if (!modal) return;
            document.getElementById('dbSoLuong').addEventListener('input', capNhatTamTinhDenBu);
            document.getElementById('dbDonGia').addEventListener('input', capNhatTamTinhDenBu);
            modal.addEventListener('click', function (e) {
                if (e.target === modal) dongModalDenBu();
            });
            document.addEventListener('keydown', function (e) {
                if (e.key === 'Escape' && modal.classList.contains('is-open')) dongModalDenBu();
            });
            var reopenId = modal.dataset.reopenId || '';
            if (reopenId) {
                var btn = document.querySelector('.btn-denbu-trigger[data-id="' + reopenId + '"]');
                if (btn) {
                    moModalDenBu(btn, {
                        sl: modal.dataset.initSl,
                        dg: modal.dataset.initDg,
                        tt: modal.dataset.initTt,
                        gc: modal.dataset.initGc
                    });
                }
            }
        })();
    </script>
</c:if>
</body>
</html>
