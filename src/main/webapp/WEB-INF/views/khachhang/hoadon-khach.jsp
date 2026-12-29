<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null)
            ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "K";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Hóa đơn của tôi - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=4">
    <style>
        /* Nút & topbar đồng bộ donkhach.jsp (không phụ thuộc cache style.css) */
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
            transform: none;
            box-shadow: none;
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

        /* Hero */
        .dash-hero {
            padding: 20px 26px;
            background: linear-gradient(125deg, #FFFFFF 0%, #FBF8F3 100%);
            border-left: 4px solid var(--sand-500, #B68D65);
        }
        .dash-hero .toolbar {
            margin-bottom: 0;
            gap: 14px;
            flex-wrap: wrap;
        }
        .dash-hero h3 {
            font-size: 20px;
            margin: 2px 0 0;
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .dash-hero-actions {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        /* Tiêu đề thương hiệu chỉ hiện khi in */
        .print-brand-header {
            display: none;
            padding-bottom: 16px;
            margin-bottom: 20px;
            border-bottom: 2px solid #2E2219;
            justify-content: space-between;
            align-items: flex-end;
        }
        .print-brand-title {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 18px;
            font-weight: 800;
            letter-spacing: 0.1em;
            color: #1F1712;
            text-transform: uppercase;
            margin: 0 0 2px;
        }
        .print-brand-sub {
            font-size: 11px;
            color: #76695E;
            letter-spacing: 0.2em;
            text-transform: uppercase;
        }
        .print-invoice-ref {
            text-align: right;
            font-size: 13px;
            color: #2E2219;
        }

        /* Strip thông tin hóa đơn */
        .invoice-meta-grid {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 14px;
            margin-bottom: 20px;
        }
        .meta-card {
            background: #FFFFFF;
            border: 1px solid var(--border-hairline, rgba(31, 23, 18, 0.09));
            border-top: 3px solid var(--sand-400, #C9A58E);
            border-radius: var(--radius-lg, 14px);
            padding: 15px 18px;
            box-shadow: var(--shadow-sm, 0 2px 10px rgba(22, 16, 12, 0.04));
            display: flex;
            flex-direction: column;
            gap: 6px;
            min-width: 0;
        }
        .meta-card.is-status-paid { border-top-color: #16A34A; }
        .meta-card.is-status-unpaid { border-top-color: #D97706; }
        .meta-label {
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: var(--text-muted, #76695E);
        }
        .meta-val {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 15px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            line-height: 1.3;
            font-variant-numeric: tabular-nums;
            word-break: break-word;
        }
        .meta-sub {
            font-size: 12.5px;
            color: var(--text-muted, #76695E);
            line-height: 1.4;
            font-variant-numeric: tabular-nums;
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
        .num-col,
        .panel th.num-col {
            text-align: right;
            font-variant-numeric: tabular-nums;
            white-space: nowrap;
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
        .date-cell {
            white-space: nowrap;
            color: var(--text-body, #3A3028);
            font-variant-numeric: tabular-nums;
        }
        .price-val {
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
            white-space: nowrap;
        }
        .panel table tfoot td {
            background: var(--sand-50, #FAF7F2);
            border-top: 1.5px solid var(--sand-200, #EADBCB);
            border-bottom: none;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            padding: 13px 14px;
        }
        .panel table tfoot tr:hover td {
            background: var(--sand-50, #FAF7F2);
        }

        /* Badge trạng thái */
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
        .badge-wait::before,
        .badge-ok::before {
            content: "";
            width: 6px;
            height: 6px;
            border-radius: 50%;
            background: currentColor;
            display: inline-block;
            flex-shrink: 0;
        }

        /* Empty dịch vụ / lỗi */
        .empty-inline {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 18px;
            border-radius: 12px;
            background: var(--sand-50, #FAF7F2);
            border: 1px dashed var(--sand-200, #EADBCB);
            color: var(--text-muted, #76695E);
            font-size: 13.5px;
        }
        .empty-state {
            text-align: center;
            padding: 48px 24px;
            color: var(--text-muted, #76695E);
        }
        .empty-icon {
            width: 56px;
            height: 56px;
            margin: 0 auto 14px;
            border-radius: 14px;
            background: var(--sand-100, #F4EDE4);
            color: var(--sand-600, #8F6844);
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .empty-state h4 {
            margin: 0 0 6px;
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 16.5px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .empty-state p {
            margin: 0 0 18px;
            font-size: 13.5px;
        }

        /* Khối tổng kết thanh toán */
        .summary-grid {
            display: grid;
            grid-template-columns: minmax(0, 1fr) minmax(300px, 420px);
            gap: 20px;
            align-items: start;
        }
        .summary-note-box {
            background: var(--sand-50, #FAF7F2);
            border: 1px solid var(--sand-200, #EADBCB);
            border-radius: 14px;
            padding: 18px 20px;
            color: var(--text-body, #3A3028);
            font-size: 13.5px;
            line-height: 1.6;
        }
        .summary-note-title {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 13.5px;
            font-weight: 800;
            color: var(--espresso-900, #1F1712);
            margin: 0 0 6px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        .summary-note-box p {
            margin: 0 0 8px;
        }
        .summary-note-box p:last-child {
            margin-bottom: 0;
        }
        .summary-card {
            background: #FFFFFF;
            border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 14px;
            overflow: hidden;
        }
        .summary-rows {
            padding: 16px 20px 10px;
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .summary-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            font-size: 13.5px;
            color: var(--text-body, #3A3028);
            font-variant-numeric: tabular-nums;
        }
        .summary-row strong {
            color: var(--espresso-900, #1F1712);
            font-weight: 700;
            white-space: nowrap;
        }
        .summary-row.is-subtotal {
            padding-top: 10px;
            margin-top: 2px;
            border-top: 1px dashed var(--sand-300, #DCC1AA);
            font-size: 14px;
            font-weight: 700;
            color: var(--espresso-900, #1F1712);
        }
        .summary-row.is-deduct strong {
            color: #B42318;
        }
        .summary-grand {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            padding: 16px 20px;
            margin-top: 6px;
            background: linear-gradient(135deg, var(--espresso-800, #2E2219) 0%, #1F1712 100%);
            color: #FAF6F1;
            font-variant-numeric: tabular-nums;
        }
        .summary-grand.is-refund {
            background: linear-gradient(135deg, #166534 0%, #14532D 100%);
        }
        .summary-grand-label {
            font-size: 13.5px;
            font-weight: 700;
            letter-spacing: 0.01em;
        }
        .summary-grand-amount {
            font-family: var(--font-2, "Manrope", "Inter", sans-serif);
            font-size: 20px;
            font-weight: 800;
            color: #F3DEC5;
            white-space: nowrap;
        }
        .summary-grand.is-refund .summary-grand-amount {
            color: #DCFCE7;
        }

        .bottom-back-row {
            display: flex;
            justify-content: flex-start;
            margin-top: 4px;
        }

        /* Responsive */
        @media (max-width: 1080px) {
            .invoice-meta-grid {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }
        }
        @media (max-width: 820px) {
            .summary-grid {
                grid-template-columns: 1fr;
            }
        }
        @media (max-width: 520px) {
            .invoice-meta-grid {
                grid-template-columns: 1fr;
            }
            .dash-hero {
                padding: 16px 18px;
            }
        }

        /* Tối ưu khi in / lưu PDF */
        @page {
            margin: 14mm;
        }
        @media print {
            body {
                background: #FFFFFF !important;
            }
            .app > .sidebar,
            .app > .main > .topbar,
            .no-print {
                display: none !important;
            }
            .app > .main {
                margin-left: 0 !important;
                min-height: auto !important;
            }
            .content {
                padding: 0 !important;
                max-width: 100% !important;
            }
            .print-brand-header {
                display: flex !important;
            }
            .panel,
            .meta-card,
            .summary-card {
                box-shadow: none !important;
                break-inside: avoid;
            }
            .dash-hero {
                border-left: none !important;
                border: 1px solid #EADBCB !important;
                background: #FFFFFF !important;
            }
            .summary-grand {
                background: #FAF7F2 !important;
                color: #1F1712 !important;
                border-top: 2px solid #2E2219 !important;
            }
            .summary-grand-amount {
                color: #1F1712 !important;
            }
            .badge,
            .room-code {
                border: 1px solid #D5C5B5 !important;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp">
        <jsp:param name="active" value="datphong" />
    </jsp:include>

    <div class="main">
        <div class="topbar">
            <h2>Chi tiết hóa đơn</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; Khách hàng</span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-box--error"><c:out value="${loi}"/></div>
                <div class="panel">
                    <div class="empty-state">
                        <div class="empty-icon" aria-hidden="true">
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                                <polyline points="14 2 14 8 20 8"/>
                                <line x1="9" y1="14" x2="15" y2="14"/>
                            </svg>
                        </div>
                        <h4>Không thể hiển thị hóa đơn</h4>
                        <p><c:out value="${loi}"/></p>
                        <a href="<%= ctx %>/khach/datphong" class="btn-primary-ynwa">&laquo; Về đơn đặt phòng của tôi</a>
                    </div>
                </div>
            </c:if>

            <c:if test="${empty loi}">

                <!-- TIÊU ĐỀ IN HÓA ĐƠN -->
                <div class="print-brand-header">
                    <div>
                        <div class="print-brand-title">YOU'LL NEVER WALK ALONE</div>
                        <div class="print-brand-sub">Hotel &bull; Chi tiết hóa đơn</div>
                    </div>
                    <div class="print-invoice-ref">
                        <div><strong>Hóa đơn #<c:out value="${hoaDon.id}"/></strong> &bull; Mã đơn #<c:out value="${booking.id}"/></div>
                        <div>Ngày lập: <c:out value="${hoaDon.ngayTaoHienThi}"/></div>
                    </div>
                </div>

                <!-- HERO -->
                <div class="panel dash-hero">
                    <div class="toolbar">
                        <div>
                            <div class="pretitle">Hóa đơn &amp; thanh toán</div>
                            <h3>
                                <span>Hóa đơn #<c:out value="${hoaDon.id}"/></span>
                                <c:choose>
                                    <c:when test="${hoaDon.daThanhToan}">
                                        <span class="badge badge-ok">
                                            Đã thanh toán<c:if test="${not empty hoaDon.phuongThucHienThi}"> (<c:out value="${hoaDon.phuongThucHienThi}"/>)</c:if>
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge badge-wait">Chưa thanh toán</span>
                                    </c:otherwise>
                                </c:choose>
                            </h3>
                        </div>
                        <div class="dash-hero-actions no-print">
                            <a href="<%= ctx %>/khach/datphong" class="btn-outline-ynwa">&laquo; Quay lại</a>
                            <button type="button" class="btn-primary-ynwa" onclick="window.print()">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <polyline points="6 9 6 2 18 2 18 9"/>
                                    <path d="M6 18H4a2 2 0 0 1-2-2v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5a2 2 0 0 1-2 2h-2"/>
                                    <rect x="6" y="14" width="12" height="8"/>
                                </svg>
                                <span>In hóa đơn</span>
                            </button>
                        </div>
                    </div>
                </div>

                <!-- THÔNG TIN CHUNG -->
                <div class="invoice-meta-grid">
                    <div class="meta-card">
                        <span class="meta-label">Mã đơn / Hóa đơn</span>
                        <span class="meta-val">#<c:out value="${booking.id}"/> &bull; HĐ #<c:out value="${hoaDon.id}"/></span>
                        <c:if test="${not empty booking.tenKhach}">
                            <span class="meta-sub">Khách: <c:out value="${booking.tenKhach}"/></span>
                        </c:if>
                    </div>

                    <div class="meta-card">
                        <span class="meta-label">Phòng lưu trú</span>
                        <div><span class="room-code">Phòng <c:out value="${booking.soPhong}"/></span></div>
                        <span class="meta-sub">Ngày lập HĐ: <c:out value="${hoaDon.ngayTaoHienThi}"/></span>
                    </div>

                    <div class="meta-card">
                        <span class="meta-label">Thời gian đơn đặt</span>
                        <span class="meta-val" style="font-size: 13.5px;"><c:out value="${booking.ngayDenHienThi}"/></span>
                        <span class="meta-sub">Đến: <c:out value="${booking.ngayDiHienThi}"/></span>
                    </div>

                    <div class="meta-card ${hoaDon.daThanhToan ? 'is-status-paid' : 'is-status-unpaid'}">
                        <span class="meta-label">Trạng thái thanh toán</span>
                        <div>
                            <c:choose>
                                <c:when test="${hoaDon.daThanhToan}">
                                    <span class="badge badge-ok">Đã thanh toán</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-wait">Chưa thanh toán</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <span class="meta-sub">
                            <c:choose>
                                <c:when test="${hoaDon.daThanhToan && not empty hoaDon.phuongThucHienThi}">
                                    Hình thức: <c:out value="${hoaDon.phuongThucHienThi}"/>
                                </c:when>
                                <c:when test="${hoaDon.daThanhToan}">
                                    Đã hoàn tất thanh toán
                                </c:when>
                                <c:otherwise>
                                    Chờ xác nhận tại quầy lễ tân
                                </c:otherwise>
                            </c:choose>
                        </span>
                    </div>
                </div>

                <!-- BẢNG TIỀN PHÒNG -->
                <div class="panel">
                    <div class="panel-head-row">
                        <div class="head-title-wrap">
                            <span class="head-icon" aria-hidden="true">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M2 4v16"/><path d="M2 8h18a2 2 0 0 1 2 2v10"/><path d="M2 17h20"/><path d="M6 8v9"/>
                                </svg>
                            </span>
                            <h3>Tiền phòng</h3>
                        </div>
                        <span class="count-chip"><fmt:formatNumber value="${tienPhong}" pattern="#,##0"/> đ</span>
                    </div>

                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>Phòng</th>
                                    <th>Từ ngày</th>
                                    <th>Đến ngày</th>
                                    <th class="num-col">Số đêm / Block</th>
                                    <th class="num-col">Đơn giá</th>
                                    <th class="num-col">Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="r" items="${doanO}">
                                    <tr>
                                        <td><span class="room-code"><c:out value="${r.soPhong}"/></span></td>
                                        <td class="date-cell"><c:out value="${r.tuNgayHienThi}"/></td>
                                        <td class="date-cell"><c:out value="${r.denNgayHienThi}"/></td>
                                        <td class="num-col">
                                            <c:choose>
                                                <c:when test="${r.theoGio}">${r.soBlock} block (30 phút)</c:when>
                                                <c:otherwise>${r.soDem} đêm</c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="num-col"><fmt:formatNumber value="${r.donGia}" pattern="#,##0"/> đ<c:if test="${r.theoGio}">/giờ</c:if></td>
                                        <td class="num-col price-val"><fmt:formatNumber value="${r.thanhTien}" pattern="#,##0"/> đ</td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty doanO}">
                                    <tr>
                                        <td colspan="6" class="empty">Chưa có chi tiết thời gian lưu trú.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                            <tfoot>
                                <tr>
                                    <td colspan="5">Cộng tiền phòng</td>
                                    <td class="num-col"><fmt:formatNumber value="${tienPhong}" pattern="#,##0"/> đ</td>
                                </tr>
                            </tfoot>
                        </table>
                    </div>
                </div>

                <!-- BẢNG DỊCH VỤ -->
                <div class="panel">
                    <div class="panel-head-row">
                        <div class="head-title-wrap">
                            <span class="head-icon" aria-hidden="true">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M18 8h1a4 4 0 0 1 0 8h-1"/><path d="M2 8h16v9a4 4 0 0 1-4 4H6a4 4 0 0 1-4-4V8z"/>
                                    <line x1="6" y1="1" x2="6" y2="4"/><line x1="10" y1="1" x2="10" y2="4"/><line x1="14" y1="1" x2="14" y2="4"/>
                                </svg>
                            </span>
                            <h3>Dịch vụ đã dùng</h3>
                        </div>
                        <span class="count-chip">
                            <c:choose>
                                <c:when test="${empty dsDichVu}">0 dịch vụ</c:when>
                                <c:otherwise>${dsDichVu.size()} dịch vụ</c:otherwise>
                            </c:choose>
                        </span>
                    </div>

                    <c:if test="${empty dsDichVu}">
                        <div class="empty-inline">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
                            </svg>
                            <span>Không sử dụng dịch vụ phát sinh trong kỳ lưu trú này.</span>
                        </div>
                    </c:if>

                    <c:if test="${not empty dsDichVu}">
                        <div class="table-responsive">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Dịch vụ</th>
                                        <th class="num-col">Số lượng</th>
                                        <th class="num-col">Đơn giá</th>
                                        <th class="num-col">Thành tiền</th>
                                        <th>Ngày sử dụng</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="u" items="${dsDichVu}">
                                        <tr>
                                            <td><strong><c:out value="${u.tenDichVu}"/></strong></td>
                                            <td class="num-col">${u.soLuong}</td>
                                            <td class="num-col"><fmt:formatNumber value="${u.donGia}" pattern="#,##0"/> đ</td>
                                            <td class="num-col price-val"><fmt:formatNumber value="${u.thanhTien}" pattern="#,##0"/> đ</td>
                                            <td class="date-cell"><c:out value="${u.ngaySuDung}"/></td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                                <tfoot>
                                    <tr>
                                        <td colspan="3">Cộng dịch vụ</td>
                                        <td class="num-col"><fmt:formatNumber value="${tienDichVu}" pattern="#,##0"/> đ</td>
                                        <td></td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                    </c:if>
                </div>

                <!-- BẢNG ĐỀN BÙ THIẾT BỊ -->
                <div class="panel">
                    <div class="panel-head-row">
                        <div class="head-title-wrap">
                            <span class="head-icon" aria-hidden="true">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                                    <rect x="8" y="2" width="8" height="4" rx="1" ry="1"/>
                                    <path d="M16 4h2a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V6a2 2 0 0 1 2-2h2"/>
                                    <path d="m9 14 2 2 4-4"/>
                                </svg>
                            </span>
                            <h3>Đền bù thiết bị</h3>
                        </div>
                        <span class="count-chip">
                            <c:choose>
                                <c:when test="${empty dsDenBu}">0 khoản</c:when>
                                <c:otherwise>${dsDenBu.size()} khoản</c:otherwise>
                            </c:choose>
                        </span>
                    </div>

                    <c:if test="${empty dsDenBu}">
                        <div class="empty-inline">
                            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
                            </svg>
                            <span>Không có khoản đền bù thiết bị nào trong kỳ lưu trú này.</span>
                        </div>
                    </c:if>

                    <c:if test="${not empty dsDenBu}">
                        <div class="table-responsive">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Thiết bị</th>
                                        <th class="num-col">Số lượng</th>
                                        <th class="num-col">Đơn giá</th>
                                        <th class="num-col">Thành tiền</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="db" items="${dsDenBu}">
                                        <tr>
                                            <td>
                                                <strong><c:out value="${db.tenThietBi}"/></strong>
                                                <c:if test="${not empty db.soPhong}">
                                                    <span class="room-code" style="margin-left:6px;"><c:out value="${db.soPhong}"/></span>
                                                </c:if>
                                            </td>
                                            <td class="num-col">${db.soLuong}</td>
                                            <td class="num-col"><fmt:formatNumber value="${db.donGia}" pattern="#,##0"/> đ</td>
                                            <td class="num-col price-val"><fmt:formatNumber value="${db.thanhTien}" pattern="#,##0"/> đ</td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                                <tfoot>
                                    <tr>
                                        <td colspan="3">Cộng tiền đền bù</td>
                                        <td class="num-col"><fmt:formatNumber value="${tienDenBu}" pattern="#,##0"/> đ</td>
                                    </tr>
                                </tfoot>
                            </table>
                        </div>
                    </c:if>
                </div>

                <!-- TỔNG KẾT -->
                <div class="panel">
                    <div class="panel-head-row">
                        <div class="head-title-wrap">
                            <span class="head-icon" aria-hidden="true">
                                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/>
                                    <polyline points="14 2 14 8 20 8"/>
                                    <line x1="8" y1="13" x2="16" y2="13"/>
                                    <line x1="8" y1="17" x2="13" y2="17"/>
                                </svg>
                            </span>
                            <h3>Tổng kết thanh toán</h3>
                        </div>
                    </div>

                    <div class="summary-grid">
                        <div class="summary-note-box">
                            <div class="summary-note-title">
                                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                    <circle cx="12" cy="12" r="10"/><path d="M12 16v-4"/><path d="M12 8h.01"/>
                                </svg>
                                <span>Thông tin hóa đơn</span>
                            </div>
                            <c:choose>
                                <c:when test="${hoaDon.daThanhToan}">
                                    <p>Hóa đơn này đã được xác nhận <strong>Đã thanh toán</strong><c:if test="${not empty hoaDon.phuongThucHienThi}"> bằng hình thức <strong><c:out value="${hoaDon.phuongThucHienThi}"/></strong></c:if>.</p>
                                </c:when>
                                <c:otherwise>
                                    <p>Hóa đơn đang ở trạng thái <strong>Chưa thanh toán</strong>. Vui lòng hoàn tất thanh toán tại quầy lễ tân hoặc liên hệ nhân viên hỗ trợ.</p>
                                </c:otherwise>
                            </c:choose>
                            <p style="font-size: 12.5px; color: var(--text-muted, #76695E);">Cảm ơn quý khách đã lưu trú tại <strong>YOU'LL NEVER WALK ALONE HOTEL</strong>.</p>
                        </div>

                        <div class="summary-card">
                            <div class="summary-rows">
                                <div class="summary-row">
                                    <span>Tiền phòng</span>
                                    <strong><fmt:formatNumber value="${tienPhong}" pattern="#,##0"/> đ</strong>
                                </div>
                                <div class="summary-row">
                                    <span>Dịch vụ đã dùng</span>
                                    <strong><fmt:formatNumber value="${tienDichVu}" pattern="#,##0"/> đ</strong>
                                </div>
                                <div class="summary-row ${tienDenBu > 0 ? 'is-deduct' : ''}">
                                    <span>Đền bù thiết bị</span>
                                    <strong><fmt:formatNumber value="${tienDenBu}" pattern="#,##0"/> đ</strong>
                                </div>
                                <div class="summary-row is-subtotal">
                                    <span>Tổng cộng</span>
                                    <strong><fmt:formatNumber value="${tong}" pattern="#,##0"/> đ</strong>
                                </div>
                                <div class="summary-row ${hoaDon.giamGia > 0 ? 'is-deduct' : ''}">
                                    <span>Giảm giá</span>
                                    <strong>
                                        <c:choose>
                                            <c:when test="${hoaDon.giamGia > 0}">&minus; <fmt:formatNumber value="${hoaDon.giamGia}" pattern="#,##0"/> đ</c:when>
                                            <c:otherwise>0 đ</c:otherwise>
                                        </c:choose>
                                    </strong>
                                </div>
                                <div class="summary-row ${booking.tienCoc > 0 ? 'is-deduct' : ''}">
                                    <span>Tiền cọc đã đặt</span>
                                    <strong>
                                        <c:choose>
                                            <c:when test="${booking.tienCoc > 0}">&minus; <fmt:formatNumber value="${booking.tienCoc}" pattern="#,##0"/> đ</c:when>
                                            <c:otherwise>0 đ</c:otherwise>
                                        </c:choose>
                                    </strong>
                                </div>
                            </div>
                            <div class="summary-grand ${conLai < 0 ? 'is-refund' : ''}">
                                <span class="summary-grand-label">
                                    <c:choose>
                                        <c:when test="${conLai < 0}">Hoàn lại cho khách</c:when>
                                        <c:when test="${hoaDon.daThanhToan}">Thanh toán khi trả phòng</c:when>
                                        <c:otherwise>Khách cần thanh toán</c:otherwise>
                                    </c:choose>
                                </span>
                                <span class="summary-grand-amount">
                                    <fmt:formatNumber value="${conLai >= 0 ? conLai : -conLai}" pattern="#,##0"/> đ
                                </span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="bottom-back-row no-print">
                    <a href="<%= ctx %>/khach/datphong" class="btn-outline-ynwa">&laquo; Quay lại danh sách đơn đặt phòng</a>
                </div>

            </c:if>

        </div>
    </div>

</div>
</body>
</html>
