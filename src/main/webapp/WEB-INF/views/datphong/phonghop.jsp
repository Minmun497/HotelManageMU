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
    <title>Đặt phòng họp theo giờ - YOU'LL NEVER WALK ALONE HOTEL</title>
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
        .rule-chips {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 8px;
        }
        .rule-chip {
            display: inline-flex;
            align-items: center;
            padding: 3px 10px;
            border-radius: 999px;
            background: var(--sand-50);
            border: 1px solid var(--sand-200);
            color: var(--sand-600);
            font-size: 12px;
            font-weight: 600;
        }

        .search-grid-hop {
            display: grid;
            grid-template-columns: repeat(3, minmax(170px, 1fr)) auto;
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
        .room-book-row select {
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
        .room-book-row select:focus {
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
            display: inline-flex;
            align-items: center;
            justify-content: center;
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
            display: inline-flex;
            align-items: center;
            justify-content: center;
            white-space: nowrap;
            transition: var(--transition);
        }
        .btn-outline-ynwa:hover {
            background: var(--sand-100);
            border-color: var(--sand-400);
            color: var(--espresso-900);
        }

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

        .room-list {
            display: grid;
            gap: 14px;
        }
        .room-card-hop {
            border: 1px solid var(--border-hairline);
            border-left: 4px solid var(--sand-500);
            background: #FCFBF8;
            border-radius: 12px;
            padding: 18px 20px;
            transition: var(--transition);
        }
        .room-card-hop:hover {
            background: #FFFFFF;
            box-shadow: var(--shadow-md);
        }
        .room-hop-top {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            margin-bottom: 14px;
            padding-bottom: 12px;
            border-bottom: 1px dashed var(--sand-200);
        }
        .room-hop-title {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }
        .room-badge {
            display: inline-flex;
            padding: 5px 12px;
            border-radius: 8px;
            background: var(--espresso-800);
            color: #FFFFFF;
            font-family: var(--font-2);
            font-size: 14px;
            font-weight: 800;
        }
        .room-type-text {
            font-size: 14px;
            font-weight: 600;
            color: var(--espresso-800);
        }
        .room-metrics {
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 10px;
        }
        .metric-pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 5px 11px;
            border-radius: 8px;
            background: #FFFFFF;
            border: 1px solid var(--sand-200);
            font-size: 13px;
            color: var(--text-muted);
        }
        .metric-pill strong {
            color: var(--espresso-900);
        }
        .metric-price {
            background: var(--sand-100);
            border-color: var(--sand-300, #DCC1AA);
            color: var(--espresso-900);
            font-weight: 600;
            font-variant-numeric: tabular-nums;
        }

        .room-book-row {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            align-items: center;
        }
        .room-book-row select {
            flex: 1;
            min-width: 240px;
            max-width: 420px;
            background: #FFFFFF;
        }

        @media (max-width: 900px) {
            .search-grid-hop {
                grid-template-columns: 1fr 1fr;
            }
        }
        @media (max-width: 600px) {
            .search-grid-hop {
                grid-template-columns: 1fr;
            }
            .btn-primary-ynwa {
                width: 100%;
            }
            .room-book-row select {
                max-width: none;
            }
        }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Đặt phòng họp theo giờ</h2>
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
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>

            <div class="panel">
                <div class="panel-head-row">
                    <div>
                        <h3>Tìm phòng họp trống</h3>
                        <div class="rule-chips">
                            <span class="rule-chip">Khung giờ: 07:00 – 22:00</span>
                            <span class="rule-chip">Bội số: 30 phút</span>
                            <span class="rule-chip">Tối thiểu: 60 phút</span>
                        </div>
                    </div>
                    <a href="${base.replace('/phonghop', '/datphong')}" class="btn-outline-ynwa">&laquo; Về danh sách đặt phòng</a>
                </div>

                <form action="${base}" method="get" class="search-grid-hop">
                    <div class="form-field">
                        <label for="ngay">Ngày *</label>
                        <input type="date" id="ngay" name="ngay" value="<c:out value='${ngayNhap}'/>" required>
                    </div>
                    <div class="form-field">
                        <label for="batDau">Giờ bắt đầu *</label>
                        <input type="time" id="batDau" name="batDau" step="1800" value="<c:out value='${batDauNhap}'/>" required>
                    </div>
                    <div class="form-field">
                        <label for="ketThuc">Giờ kết thúc *</label>
                        <input type="time" id="ketThuc" name="ketThuc" step="1800" value="<c:out value='${ketThucNhap}'/>" required>
                    </div>
                    <div class="form-field">
                        <button type="submit" class="btn-primary-ynwa">Tìm phòng trống</button>
                    </div>
                </form>
            </div>

            <c:if test="${dsPhongTrong != null}">
                <div class="panel">
                    <div class="panel-head-row">
                        <h3>Kết quả phòng họp trống</h3>
                        <span class="count-badge">Tìm thấy ${dsPhongTrong.size()} phòng</span>
                    </div>

                    <c:choose>
                        <c:when test="${empty dsPhongTrong}">
                            <p class="empty" style="text-align: center; padding: 32px; color: var(--text-muted); margin: 0;">
                                Không còn phòng họp trống trong khung giờ này.
                            </p>
                        </c:when>
                        <c:otherwise>
                            <div class="room-list">
                                <c:forEach var="p" items="${dsPhongTrong}">
                                    <div class="room-card-hop">
                                        <form action="${base}" method="post">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="phongId" value="${p.id}">
                                            <input type="hidden" name="ngay" value="<c:out value='${ngayNhap}'/>">
                                            <input type="hidden" name="batDau" value="<c:out value='${batDauNhap}'/>">
                                            <input type="hidden" name="ketThuc" value="<c:out value='${ketThucNhap}'/>">

                                            <div class="room-hop-top">
                                                <div class="room-hop-title">
                                                    <span class="room-badge">Phòng <c:out value="${p.soPhong}"/></span>
                                                    <span class="room-type-text"><c:out value="${p.tenLoai}"/></span>
                                                </div>
                                                <div class="room-metrics">
                                                    <span class="metric-pill">Sức chứa: <strong>${dsSucChua[p.id]} người</strong></span>
                                                    <span class="metric-pill">Thời lượng: <strong>${soBlock} block</strong> (30p/block)</span>
                                                    <span class="metric-pill metric-price">Thành tiền: <strong>${dsTienPhong[p.id]} VNĐ</strong></span>
                                                </div>
                                            </div>

                                            <div class="room-book-row">
                                                <select name="khachHangId" required>
                                                    <option value="0">-- Chọn khách hàng --</option>
                                                    <c:forEach var="k" items="${dsKhach}">
                                                        <option value="${k.id}" ${khachChon == k.id ? 'selected' : ''}>
                                                            <c:out value="${k.hoTen}"/> - <c:out value="${k.sdt}"/>
                                                        </option>
                                                    </c:forEach>
                                                </select>
                                                <button type="submit" class="btn-primary-ynwa">Đặt phòng</button>
                                            </div>
                                        </form>
                                    </div>
                                </c:forEach>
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
