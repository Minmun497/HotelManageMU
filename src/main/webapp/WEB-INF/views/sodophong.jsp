<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User u = (User) session.getAttribute("user");
    boolean quanLy = u != null && "QUAN_LY".equals(u.getVaiTro());
    String ctx = request.getContextPath();
    String tenHienThi = (u != null && u.getTenDangNhap() != null) ? u.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "U";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Sơ đồ phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=2">
    <style>
        /* ===== THANH CÔNG CỤ LỌC & SỐ Ô MỖI TẦNG ===== */
        .toolbar-row {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
        }
        .filter-bar {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .filter-chip {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 15px;
            border-radius: 999px;
            border: 1.5px solid var(--sand-200);
            background: var(--sand-50);
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
            text-transform: none;
            letter-spacing: 0;
            cursor: pointer;
            box-shadow: none;
            transition: var(--transition);
        }
        .filter-chip:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
            transform: none;
            box-shadow: none;
        }
        .filter-chip.active {
            background: var(--espresso-800);
            border-color: var(--espresso-800);
            color: #FFFFFF;
        }
        .dot {
            width: 9px;
            height: 9px;
            border-radius: 50%;
            display: inline-block;
            flex-shrink: 0;
        }
        .dot-trong { background: #16A34A; }
        .dot-dango { background: #2563EB; }
        .dot-dondep { background: #7C3AED; }
        .dot-baotri { background: #DC2626; }

        .slot-ctrl {
            display: inline-flex;
            align-items: center;
            gap: 9px;
            padding: 5px 12px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1.5px solid var(--sand-200);
            font-size: 12.5px;
            font-weight: 600;
            color: var(--text-muted);
        }
        .slot-btn {
            width: 24px;
            height: 24px;
            min-width: 24px;
            padding: 0;
            border-radius: 50%;
            border: 1px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 15px;
            font-weight: 700;
            line-height: 1;
            text-transform: none;
            letter-spacing: 0;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: none;
            transition: var(--transition);
        }
        .slot-btn:hover {
            background: var(--espresso-800);
            border-color: var(--espresso-800);
            color: #FFFFFF;
            transform: none;
            box-shadow: none;
        }
        .slot-val {
            min-width: 14px;
            text-align: center;
            color: var(--espresso-900);
            font-weight: 800;
        }

        /* ===== KHUNG MẶT CẮT TÒA NHÀ ===== */
        .building-scroll {
            overflow-x: auto;
            padding: 4px 18px 16px;
            margin: 0 -18px;
        }
        .building-wrap {
            min-width: 680px;
            max-width: 1240px;
            margin: 0 auto;
        }

        .building-roof {
            background: linear-gradient(180deg, #2A1E16 0%, var(--espresso-900, #1F1712) 100%);
            border-radius: 14px 14px 0 0;
            padding: 14px 24px 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            border-bottom: 4px solid var(--sand-500);
            margin: 0 -8px;
            box-shadow: 0 6px 18px rgba(22, 16, 12, 0.14);
        }
        .roof-brand {
            font-family: var(--font-2);
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 0.2em;
            text-transform: uppercase;
            color: var(--sand-400);
        }
        .roof-summary {
            font-size: 12px;
            font-weight: 500;
            color: rgba(250, 246, 241, 0.72);
        }

        .building-body {
            border-left: 7px solid var(--espresso-800);
            border-right: 7px solid var(--espresso-800);
            background: #FFFFFF;
            box-shadow: var(--shadow-md);
        }

        /* Một tầng mặt cắt */
        .floor-row {
            display: grid;
            grid-template-columns: 126px 1fr;
            border-bottom: 8px solid var(--espresso-800);
        }

        .floor-label-col {
            background: linear-gradient(180deg, #2B2018 0%, #231912 100%);
            color: #FAF6F1;
            border-right: 4px solid var(--sand-500);
            padding: 16px 10px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            gap: 5px;
        }
        .floor-name {
            font-family: var(--font-2);
            font-size: 16px;
            font-weight: 800;
            color: #FFFFFF;
            letter-spacing: 0.02em;
            line-height: 1.2;
        }
        .floor-count {
            font-size: 11px;
            font-weight: 600;
            color: var(--sand-400);
            background: rgba(201, 165, 142, 0.12);
            border: 1px solid rgba(201, 165, 142, 0.25);
            padding: 2px 9px;
            border-radius: 999px;
        }
        .floor-stair-icon {
            margin-top: 6px;
            width: 30px;
            height: 22px;
            border-radius: 4px;
            border: 1px solid rgba(201, 165, 142, 0.35);
            background: rgba(255, 255, 255, 0.04);
            display: flex;
            align-items: center;
            justify-content: center;
            color: rgba(201, 165, 142, 0.72);
        }

        .floor-rooms {
            display: grid;
            grid-template-columns: repeat(4, minmax(140px, 1fr));
            gap: 12px;
            padding: 14px;
            background: #FCFBF8;
            align-items: stretch;
        }

        /* Ô ĐÃ CÓ PHÒNG */
        .room-card {
            position: relative;
            min-height: 132px;
            border-radius: 10px;
            padding: 14px 14px 12px;
            border: 1px solid var(--border-hairline);
            border-top: 4px solid var(--sand-500);
            background: #FFFFFF;
            box-shadow: var(--shadow-sm);
            transition: transform 0.18s ease, box-shadow 0.18s ease, opacity 0.22s ease, filter 0.22s ease;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            gap: 8px;
            overflow: hidden;
        }
        .room-card:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
        }
        .room-card.is-dimmed {
            opacity: 0.18;
            filter: grayscale(0.5);
        }
        .room-card .room-head {
            position: relative;
            z-index: 2;
            display: flex;
            flex-direction: column;
            gap: 3px;
        }
        .room-card .room-num {
            font-family: var(--font-2);
            font-size: 23px;
            font-weight: 800;
            color: var(--espresso-900);
            letter-spacing: -0.02em;
            line-height: 1.08;
        }
        .room-card .room-type {
            font-size: 12.5px;
            color: var(--text-muted);
            font-weight: 500;
        }
        .room-card .room-status {
            position: relative;
            z-index: 2;
            margin-top: 6px;
            display: inline-flex;
            align-items: center;
            align-self: flex-start;
            gap: 6px;
            padding: 4px 10px;
            border-radius: 999px;
            font-size: 11.2px;
            font-weight: 700;
        }
        .room-bed-bg {
            position: absolute;
            right: 10px;
            bottom: 10px;
            opacity: 0.22;
            pointer-events: none;
            z-index: 1;
        }

        .room-card.trangthai-trong { border-top-color: #16A34A; background: #F5FCF7; }
        .room-card.trangthai-trong .room-status { background: var(--ok-bg); color: var(--ok-text); }

        .room-card.trangthai-dango { border-top-color: #2563EB; background: #F3F8FF; }
        .room-card.trangthai-dango .room-status { background: var(--info-bg); color: var(--info-text); }

        .room-card.trangthai-dondep { border-top-color: #7C3AED; background: #F9F5FF; }
        .room-card.trangthai-dondep .room-status { background: var(--clean-bg); color: var(--clean-text); }

        .room-card.trangthai-baotri { border-top-color: #DC2626; background: #FEF6F6; }
        .room-card.trangthai-baotri .room-status { background: var(--err-bg); color: var(--err-text); }

        .room-card.trangthai-khac { border-top-color: var(--sand-400); background: #FCFBF9; }
        .room-card.trangthai-khac .room-status { background: var(--muted-bg); color: var(--muted-text); }

        /* Ô CHƯA CÓ PHÒNG (dấu +) */
        .empty-slot {
            min-height: 132px;
            width: 100%;
            border-radius: 10px;
            border: 1.5px dashed #D8C7B4;
            background: #FBF8F3;
            padding: 12px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 6px;
            color: #9A8672;
            font-family: var(--font-1);
            text-transform: none;
            letter-spacing: 0;
            box-shadow: none;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        .empty-slot:hover {
            border-color: var(--sand-500);
            background: var(--sand-100);
            color: var(--espresso-800);
            transform: none;
            box-shadow: none;
        }
        .empty-slot.is-dimmed {
            opacity: 0.35;
        }
        .plus-circle {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            border: 1.5px solid #D3BFA9;
            background: #FFFFFF;
            color: var(--espresso-800);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            font-weight: 500;
            line-height: 1;
            transition: all 0.2s ease;
        }
        .empty-slot:hover .plus-circle {
            background: var(--espresso-800);
            border-color: var(--espresso-800);
            color: #FFFFFF;
            transform: scale(1.06);
        }
        .empty-title {
            font-size: 12px;
            font-weight: 600;
        }
        .empty-suggest {
            font-size: 10.5px;
            font-weight: 500;
            color: #B09B85;
        }
        .empty-slot.is-readonly {
            cursor: default;
            background: #F9F7F4;
            border-color: #E3DBD0;
            color: #B7AA9C;
        }
        .empty-slot.is-readonly:hover {
            background: #F9F7F4;
            border-color: #E3DBD0;
            color: #B7AA9C;
        }

        /* TẦNG TRỆT / SẢNH LỄ TÂN */
        .lobby-row {
            display: grid;
            grid-template-columns: 126px 1fr;
            min-height: 66px;
            background: linear-gradient(180deg, #F5EFE7 0%, #EAE0D3 100%);
        }
        .lobby-side {
            background: #1B130E;
            color: var(--sand-400);
            border-right: 4px solid var(--sand-500);
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: var(--font-2);
            font-size: 11px;
            font-weight: 800;
            letter-spacing: 0.16em;
            text-transform: uppercase;
        }
        .lobby-main {
            display: flex;
            align-items: flex-end;
            justify-content: center;
            gap: 28px;
            padding: 12px 20px 0;
        }
        .lobby-door {
            width: 82px;
            height: 46px;
            border-radius: 42px 42px 0 0;
            background: linear-gradient(180deg, #3A2A1F 0%, #241912 100%);
            border: 3px solid var(--sand-500);
            border-bottom: none;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .lobby-door::after {
            content: "";
            width: 2px;
            height: 100%;
            background: rgba(201, 165, 142, 0.52);
        }
        .lobby-caption {
            padding-bottom: 15px;
            font-size: 11.5px;
            font-weight: 700;
            letter-spacing: 0.14em;
            text-transform: uppercase;
            color: #4F3A2A;
        }
        .ground-base {
            height: 10px;
            margin: 0 -16px;
            border-radius: 999px;
            background: #16100C;
        }

        /* ===== MODAL GỢI Ý KHI BẤM DẤU + ===== */
        .slot-modal-backdrop {
            position: fixed;
            inset: 0;
            z-index: 9999;
            background: rgba(22, 16, 12, 0.52);
            display: none;
            align-items: center;
            justify-content: center;
            padding: 16px;
        }
        .slot-modal-backdrop.open { display: flex; }
        .slot-modal-box {
            width: 100%;
            max-width: 400px;
            background: #FFFFFF;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 24px 58px rgba(0, 0, 0, 0.28);
        }
        .slot-modal-head {
            background: var(--espresso-900, #1F1712);
            color: #FAF6F1;
            padding: 16px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
        }
        .slot-modal-head h3 {
            margin: 0;
            color: #FFFFFF;
            font-family: var(--font-2);
            font-size: 16px;
            font-weight: 700;
        }
        .slot-modal-close {
            width: 30px;
            height: 30px;
            padding: 0;
            border: none;
            background: transparent;
            color: var(--sand-400);
            font-size: 24px;
            line-height: 1;
            cursor: pointer;
            box-shadow: none;
            text-transform: none;
        }
        .slot-modal-close:hover {
            color: #FFFFFF;
            background: transparent;
            transform: none;
            box-shadow: none;
        }
        .slot-modal-body {
            padding: 20px;
            display: flex;
            flex-direction: column;
            gap: 14px;
        }
        .slot-modal-note {
            font-size: 13.5px;
            line-height: 1.55;
            color: var(--text-muted);
        }
        .suggest-box {
            display: flex;
            align-items: center;
            gap: 8px;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            border-radius: 10px;
            padding: 10px 12px;
        }
        .suggest-box input {
            flex: 1;
            border: none;
            background: transparent;
            font-family: var(--font-2);
            font-size: 18px;
            font-weight: 800;
            color: var(--espresso-900);
            outline: none;
            min-width: 0;
            padding: 0;
        }
        .btn-copy-num {
            padding: 6px 12px;
            border-radius: 7px;
            border: 1px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--espresso-800);
            font-family: var(--font-1);
            font-size: 12px;
            font-weight: 600;
            text-transform: none;
            letter-spacing: 0;
            cursor: pointer;
            box-shadow: none;
        }
        .btn-copy-num:hover {
            background: var(--sand-100);
            transform: none;
            box-shadow: none;
        }
        .slot-modal-actions {
            display: flex;
            justify-content: flex-end;
            gap: 8px;
            margin-top: 4px;
        }
        .btn-modal-cancel {
            height: 38px;
            padding: 0 16px;
            border-radius: 9px;
            border: 1px solid var(--sand-200);
            background: #FFFFFF;
            color: var(--text-muted);
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 600;
            text-transform: none;
            letter-spacing: 0;
            cursor: pointer;
            box-shadow: none;
        }
        .btn-modal-cancel:hover {
            background: var(--sand-50);
            transform: none;
            box-shadow: none;
        }
        .btn-modal-go {
            height: 38px;
            padding: 0 18px;
            border-radius: 9px;
            border: none;
            background: linear-gradient(135deg, var(--sand-500) 0%, var(--sand-600) 100%);
            color: #FFFFFF;
            font-family: var(--font-1);
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }
        .btn-modal-go:hover {
            background: var(--espresso-800);
            color: #FFFFFF;
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Sơ đồ phòng</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; <c:choose><c:when test="${sessionScope.user.vaiTro == 'QUAN_LY'}">Quản lý</c:when><c:when test="${sessionScope.user.vaiTro == 'LE_TAN'}">Lễ tân</c:when><c:when test="${sessionScope.user.vaiTro == 'KHACH_HANG'}">Khách hàng</c:when><c:otherwise>Không xác định</c:otherwise></c:choose></span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">
            <div class="panel" style="padding: 16px 22px;">
                <div class="toolbar-row">
                    <div class="filter-bar">
                        <button type="button" class="filter-chip active" onclick="locPhong('all', this)">Tất cả</button>
                        <button type="button" class="filter-chip" onclick="locPhong('trangthai-trong', this)">
                            <span class="dot dot-trong"></span> Trống
                        </button>
                        <button type="button" class="filter-chip" onclick="locPhong('trangthai-dango', this)">
                            <span class="dot dot-dango"></span> Đang ở / đang dùng
                        </button>
                        <button type="button" class="filter-chip" onclick="locPhong('trangthai-dondep', this)">
                            <span class="dot dot-dondep"></span> Đang dọn dẹp
                        </button>
                        <button type="button" class="filter-chip" onclick="locPhong('trangthai-baotri', this)">
                            <span class="dot dot-baotri"></span> Bảo trì
                        </button>
                    </div>

                    <div class="slot-ctrl" title="Số ô tối thiểu mỗi tầng trên mặt cắt">
                        <span>Ô / tầng</span>
                        <button type="button" class="slot-btn" onclick="doiSoO(-1)" aria-label="Giảm số ô">&minus;</button>
                        <span class="slot-val" id="slotValText">4</span>
                        <button type="button" class="slot-btn" onclick="doiSoO(1)" aria-label="Tăng số ô">+</button>
                    </div>
                </div>
            </div>

            <c:if test="${empty dsNhom}">
                <div class="panel" style="text-align: center; color: var(--text-muted); padding: 42px;">
                    Chưa có phòng nào trong hệ thống.
                </div>
            </c:if>

            <c:if test="${not empty dsNhom}">
                <div class="building-scroll">
                    <div class="building-wrap">
                        <div class="building-roof">
                            <span class="roof-brand">You'll Never Walk Alone &bull; Hotel</span>
                            <span class="roof-summary" id="roofSummary"></span>
                        </div>

                        <div class="building-body" id="buildingBody">
                            <c:forEach var="nhom" items="${dsNhom}">
                                <div class="floor-row floor-group"
                                     data-floor-name="<c:out value='${nhom.ten}'/>"
                                     data-room-count="${nhom.soPhong}">
                                    <div class="floor-label-col">
                                        <div class="floor-name"><c:out value="${nhom.ten}"/></div>
                                        <div class="floor-count">${nhom.soPhong} phòng</div>
                                        <div class="floor-stair-icon" title="Trục cầu thang">
                                            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                                <path d="M4 18h4v-4h4v-4h4V6h4"/>
                                            </svg>
                                        </div>
                                    </div>

                                    <div class="floor-rooms">
                                        <c:forEach var="p" items="${nhom.dsPhong}">
                                            <div class="room-card ${p.lopCss}"
                                                 data-status="${p.lopCss}"
                                                 data-room-num="<c:out value='${p.soPhong}'/>"
                                                 data-room-type="<c:out value='${p.tenLoai}'/>">
                                                <div class="room-head">
                                                    <div class="room-num"><c:out value="${p.soPhong}"/></div>
                                                    <div class="room-type"><c:out value="${p.tenLoai}"/></div>
                                                </div>
                                                <span class="room-status"><c:out value="${p.trangThaiHienThi}"/></span>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <div class="lobby-row">
                            <div class="lobby-side">Trệt</div>
                            <div class="lobby-main">
                                <span class="lobby-caption">Lễ tân</span>
                                <div class="lobby-door" title="Lối vào chính"></div>
                                <span class="lobby-caption">Sảnh đón khách</span>
                            </div>
                        </div>

                        <div class="ground-base"></div>
                    </div>
                </div>
            </c:if>
        </div>
    </div>

</div>

<% if (quanLy) { %>
<div class="slot-modal-backdrop" id="addSlotModal" onclick="if (event.target === this) dongModal();">
    <div class="slot-modal-box">
        <div class="slot-modal-head">
            <h3 id="modalFloorTitle">Thêm phòng mới</h3>
            <button type="button" class="slot-modal-close" onclick="dongModal()" aria-label="Đóng">&times;</button>
        </div>
        <div class="slot-modal-body">
            <div class="slot-modal-note">
                Vị trí này hiện chưa có phòng. Số phòng gợi ý theo tầng:
            </div>
            <div class="suggest-box">
                <input type="text" id="modalSuggestInput" readonly>
                <button type="button" class="btn-copy-num" id="btnCopyRoom" onclick="copySoPhong()">Sao chép</button>
            </div>
            <div class="slot-modal-note" style="font-size: 12.5px;">
                Bấm nút bên dưới để mở trang <strong>Phòng</strong> và thêm phòng mới vào hệ thống.
            </div>
            <div class="slot-modal-actions">
                <button type="button" class="btn-modal-cancel" onclick="dongModal()">Đóng</button>
                <a href="#" class="btn-modal-go" id="btnGoAddRoom">Mở trang Phòng &rarr;</a>
            </div>
        </div>
    </div>
</div>
<% } %>

<script>
    var IS_QUAN_LY = <%= quanLy %>;
    var STORAGE_KEY = 'ynwa_floor_slots';
    var DEFAULT_SLOTS = 4;
    var MIN_SLOTS = 2;
    var MAX_SLOTS = 8;

    // Nếu muốn cố định đường dẫn trang Phòng, điền vào đây (bỏ trống sẽ tự lấy từ menu sidebar)
    var ROOM_PAGE_URL_OVERRIDE = '';

    var activeFilter = 'all';
    var slotsPerFloor = DEFAULT_SLOTS;
    try {
        var saved = parseInt(localStorage.getItem(STORAGE_KEY), 10);
        if (!isNaN(saved) && saved >= MIN_SLOTS && saved <= MAX_SLOTS) {
            slotsPerFloor = saved;
        }
    } catch (e) {}

    function laySoTang(tenTang) {
        var m = String(tenTang || '').match(/\d+/);
        return m ? parseInt(m[0], 10) : null;
    }

    function timUrlTrangPhong() {
        if (ROOM_PAGE_URL_OVERRIDE) return ROOM_PAGE_URL_OVERRIDE;
        var links = document.querySelectorAll('.sidebar a[href]');
        for (var i = 0; i < links.length; i++) {
            var href = links[i].getAttribute('href') || '';
            var text = (links[i].textContent || '').trim().toLowerCase();
            if (!href || href === '#' || href.indexOf('javascript:') === 0) continue;
            if (href.indexOf('sodophong') !== -1 || href.indexOf('floor') !== -1) continue;
            if (href.indexOf('/phong') !== -1 || text === 'phòng') {
                return href;
            }
        }
        return '';
    }

    function layMauTrangThai(statusClass) {
        if (statusClass === 'trangthai-trong') return '#16A34A';
        if (statusClass === 'trangthai-dango') return '#2563EB';
        if (statusClass === 'trangthai-dondep') return '#7C3AED';
        if (statusClass === 'trangthai-baotri') return '#DC2626';
        return '#B68D65';
    }

    function ganIconGiuong() {
        var cards = document.querySelectorAll('.room-card');
        for (var i = 0; i < cards.length; i++) {
            if (cards[i].querySelector('.room-bed-bg')) continue;
            var loai = (cards[i].getAttribute('data-room-type') || '').toLowerCase();
            var color = layMauTrangThai(cards[i].getAttribute('data-status'));
            var svg = '';

            if (loai.indexOf('gia đình') !== -1 || loai.indexOf('family') !== -1) {
                svg = '<svg class="room-bed-bg" width="58" height="36" viewBox="0 0 58 36" fill="none" stroke="' + color + '" stroke-width="2">'
                    + '<rect x="2" y="16" width="32" height="14" rx="2"/><rect x="5" y="10" width="11" height="6" rx="1.5"/>'
                    + '<rect x="20" y="10" width="11" height="6" rx="1.5"/><rect x="38" y="18" width="18" height="12" rx="2"/>'
                    + '<rect x="41" y="12" width="12" height="6" rx="1.5"/><path d="M2 30v4M34 30v4M38 30v4M56 30v4"/></svg>';
            } else if (loai.indexOf('đôi') !== -1 || loai.indexOf('double') !== -1 || loai.indexOf('twin') !== -1) {
                svg = '<svg class="room-bed-bg" width="46" height="34" viewBox="0 0 46 34" fill="none" stroke="' + color + '" stroke-width="2">'
                    + '<rect x="3" y="15" width="40" height="13" rx="2"/><rect x="7" y="9" width="14" height="6" rx="1.5"/>'
                    + '<rect x="25" y="9" width="14" height="6" rx="1.5"/><path d="M3 28v4M43 28v4"/></svg>';
            } else {
                svg = '<svg class="room-bed-bg" width="40" height="34" viewBox="0 0 40 34" fill="none" stroke="' + color + '" stroke-width="2">'
                    + '<rect x="5" y="15" width="30" height="13" rx="2"/><rect x="11" y="9" width="18" height="6" rx="1.5"/>'
                    + '<path d="M5 28v4M35 28v4"/></svg>';
            }
            cards[i].insertAdjacentHTML('beforeend', svg);
        }
    }

    function goiYSoPhong(floorNum, usedMap, offset) {
        if (floorNum === null) return '';
        var candidate = floorNum * 100 + 1;
        var skipped = 0;
        for (var i = 0; i < 99; i++) {
            var code = String(candidate);
            if (!usedMap[code]) {
                if (skipped === offset) return code;
                skipped++;
            }
            candidate++;
        }
        return '';
    }

    function sapXepTangCaoLenTren() {
        var body = document.getElementById('buildingBody');
        if (!body) return;
        var rows = Array.prototype.slice.call(body.querySelectorAll('.floor-row'));
        rows.sort(function (a, b) {
            var na = laySoTang(a.getAttribute('data-floor-name'));
            var nb = laySoTang(b.getAttribute('data-floor-name'));
            if (na === null && nb === null) return 0;
            if (na === null) return 1;
            if (nb === null) return -1;
            return nb - na;
        });
        for (var i = 0; i < rows.length; i++) body.appendChild(rows[i]);
    }

    function veMatCat() {
        var body = document.getElementById('buildingBody');
        if (!body) return;

        var rows = body.querySelectorAll('.floor-row');
        var maxRooms = 1;
        var totalRooms = 0;
        var totalTrong = 0;

        for (var i = 0; i < rows.length; i++) {
            var cards = rows[i].querySelectorAll('.room-card');
            if (cards.length > maxRooms) maxRooms = cards.length;
            totalRooms += cards.length;
            for (var j = 0; j < cards.length; j++) {
                if (cards[j].getAttribute('data-status') === 'trangthai-trong') totalTrong++;
            }
        }

        var cols = Math.max(slotsPerFloor, maxRooms);
        var slotValText = document.getElementById('slotValText');
        if (slotValText) slotValText.textContent = cols;

        var roofSummary = document.getElementById('roofSummary');
        if (roofSummary) {
            roofSummary.textContent = rows.length + ' tầng \u2022 ' + totalRooms + ' phòng (' + totalTrong + ' trống)';
        }

        for (var r = 0; r < rows.length; r++) {
            var row = rows[r];
            var floorName = row.getAttribute('data-floor-name') || '';
            var floorNum = laySoTang(floorName);
            var grid = row.querySelector('.floor-rooms');
            if (!grid) continue;

            grid.style.gridTemplateColumns = 'repeat(' + cols + ', minmax(140px, 1fr))';

            // Xóa ô trống cũ trước khi vẽ lại
            var oldSlots = grid.querySelectorAll('.js-empty-slot');
            for (var k = 0; k < oldSlots.length; k++) {
                grid.removeChild(oldSlots[k]);
            }

            var roomCards = grid.querySelectorAll('.room-card');
            var usedMap = {};
            for (var c = 0; c < roomCards.length; c++) {
                var num = (roomCards[c].getAttribute('data-room-num') || '').trim();
                if (num) usedMap[num] = true;
            }

            var emptyCount = cols - roomCards.length;
            for (var e = 0; e < emptyCount; e++) {
                var suggest = goiYSoPhong(floorNum, usedMap, e);
                if (IS_QUAN_LY) {
                    var btn = document.createElement('button');
                    btn.type = 'button';
                    btn.className = 'empty-slot js-empty-slot';
                    btn.setAttribute('title', 'Thêm phòng vào ' + floorName);
                    (function (fn, sg, fnum) {
                        btn.addEventListener('click', function () {
                            moModalThemPhong(fn, sg, fnum);
                        });
                    })(floorName, suggest, floorNum);

                    var circle = document.createElement('span');
                    circle.className = 'plus-circle';
                    circle.textContent = '+';
                    btn.appendChild(circle);

                    var title = document.createElement('span');
                    title.className = 'empty-title';
                    title.textContent = 'Thêm phòng';
                    btn.appendChild(title);

                    if (suggest) {
                        var sub = document.createElement('span');
                        sub.className = 'empty-suggest';
                        sub.textContent = 'Gợi ý: ' + suggest;
                        btn.appendChild(sub);
                    }
                    grid.appendChild(btn);
                } else {
                    var box = document.createElement('div');
                    box.className = 'empty-slot is-readonly js-empty-slot';
                    var lbl = document.createElement('span');
                    lbl.className = 'empty-title';
                    lbl.textContent = 'Chưa có phòng';
                    box.appendChild(lbl);
                    grid.appendChild(box);
                }
            }
        }

        apDungBoLoc(cols);
    }

    function apDungBoLoc(cols) {
        var rows = document.querySelectorAll('.floor-row');
        for (var g = 0; g < rows.length; g++) {
            var cards = rows[g].querySelectorAll('.room-card');
            var empties = rows[g].querySelectorAll('.js-empty-slot');
            var matched = 0;
            for (var c = 0; c < cards.length; c++) {
                var ok = (activeFilter === 'all') || (cards[c].getAttribute('data-status') === activeFilter);
                cards[c].classList.toggle('is-dimmed', !ok);
                if (ok) matched++;
            }
            for (var e = 0; e < empties.length; e++) {
                empties[e].classList.toggle('is-dimmed', activeFilter !== 'all');
            }
            var countEl = rows[g].querySelector('.floor-count');
            if (countEl) {
                if (activeFilter === 'all') {
                    countEl.textContent = cards.length + (cols ? ('/' + cols) : '') + ' phòng';
                } else {
                    countEl.textContent = matched + '/' + cards.length + ' khớp';
                }
            }
        }
    }

    function locPhong(status, btn) {
        activeFilter = status;
        var chips = document.querySelectorAll('.filter-chip');
        for (var i = 0; i < chips.length; i++) chips[i].classList.remove('active');
        if (btn) btn.classList.add('active');
        var slotValText = document.getElementById('slotValText');
        var cols = slotValText ? parseInt(slotValText.textContent, 10) : null;
        apDungBoLoc(isNaN(cols) ? null : cols);
    }

    function doiSoO(delta) {
        var rows = document.querySelectorAll('.floor-row');
        var maxRooms = MIN_SLOTS;
        for (var i = 0; i < rows.length; i++) {
            var len = rows[i].querySelectorAll('.room-card').length;
            if (len > maxRooms) maxRooms = len;
        }
        var next = slotsPerFloor + delta;
        if (next < Math.max(MIN_SLOTS, maxRooms)) next = Math.max(MIN_SLOTS, maxRooms);
        if (next > MAX_SLOTS) next = MAX_SLOTS;
        slotsPerFloor = next;
        try { localStorage.setItem(STORAGE_KEY, String(slotsPerFloor)); } catch (e) {}
        veMatCat();
    }

    function moModalThemPhong(floorName, suggest, floorNum) {
        var modal = document.getElementById('addSlotModal');
        if (!modal) return;
        document.getElementById('modalFloorTitle').textContent = 'Thêm phòng \u2022 ' + floorName;
        var inp = document.getElementById('modalSuggestInput');
        inp.value = suggest || '';
        var copyBtn = document.getElementById('btnCopyRoom');
        if (copyBtn) {
            copyBtn.textContent = 'Sao chép';
            copyBtn.style.display = suggest ? 'inline-block' : 'none';
        }
        var goLink = document.getElementById('btnGoAddRoom');
        var baseUrl = timUrlTrangPhong();
        if (baseUrl) {
            var sep = baseUrl.indexOf('?') === -1 ? '?' : '&';
            var params = [];
            if (floorNum !== null) params.push('tang=' + encodeURIComponent(floorNum));
            if (suggest) params.push('soPhong=' + encodeURIComponent(suggest));
            goLink.href = params.length ? (baseUrl + sep + params.join('&')) : baseUrl;
            goLink.style.display = 'inline-flex';
        } else {
            goLink.style.display = 'none';
        }
        modal.classList.add('open');
    }

    function dongModal() {
        var modal = document.getElementById('addSlotModal');
        if (modal) modal.classList.remove('open');
    }

    function copySoPhong() {
        var inp = document.getElementById('modalSuggestInput');
        var btn = document.getElementById('btnCopyRoom');
        if (!inp || !inp.value) return;
        inp.select();
        if (navigator.clipboard && navigator.clipboard.writeText) {
            navigator.clipboard.writeText(inp.value).then(function () {
                btn.textContent = 'Đã chép';
            });
        } else {
            document.execCommand('copy');
            btn.textContent = 'Đã chép';
        }
    }

    (function init() {
        sapXepTangCaoLenTren();
        ganIconGiuong();
        veMatCat();
    })();
</script>
</body>
</html>
