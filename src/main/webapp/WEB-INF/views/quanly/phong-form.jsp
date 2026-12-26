<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String prefix = ctx + "/quanly";
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null) ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "Q";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${phong != null && phong.id > 0 ? 'Sửa thông tin phòng' : 'Thêm phòng'} - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            margin-bottom: 20px;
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
            font-size: 17px;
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
            font-size: 13px;
            font-weight: 800;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px 20px;
            margin-bottom: 22px;
        }
        .form-field {
            display: flex;
            flex-direction: column;
            gap: 6px;
            min-width: 0;
        }
        .form-field label {
            font-size: 13px;
            font-weight: 600;
            color: var(--espresso-800);
        }
        .form-field input,
        .form-field select {
            width: 100%;
            height: 43px;
            padding: 0 14px;
            border: 1.5px solid var(--sand-200);
            border-radius: 10px;
            font-family: var(--font-1);
            font-size: 14px;
            background: #FCFAF7;
            color: var(--espresso-900);
            outline: none;
            box-sizing: border-box;
            transition: var(--transition);
        }
        .form-field input:focus,
        .form-field select:focus {
            background: #FFFFFF;
            border-color: var(--sand-500);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.18);
        }

        .form-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            padding-top: 16px;
            border-top: 1px solid var(--border-hairline);
        }
        .btn-primary-ynwa {
            height: 42px;
            padding: 0 24px;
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
            height: 42px;
            padding: 0 20px;
            border-radius: 10px;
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

        @media (max-width: 720px) {
            .form-grid {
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
            <h2>${phong != null && phong.id > 0 ? 'Sửa thông tin phòng' : 'Thêm phòng mới'}</h2>
            <div class="user">
                <div class="user-pill">
                    <span class="user-avatar"><%= chuDau %></span>
                    <span><c:out value="${sessionScope.user.tenDangNhap}"/> &bull; Quản lý</span>
                </div>
                <a href="<%= ctx %>/logout" class="btn">Đăng xuất</a>
            </div>
        </div>

        <div class="content">
            <div class="panel">
                <div class="panel-head-row">
                    <div class="head-title-wrap">
                        <div class="head-icon">
                            <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M2 18v-5a2 2 0 0 1 2-2h16a2 2 0 0 1 2 2v5"/>
                                <path d="M4 11V7a2 2 0 0 1 2-2h12a2 2 0 0 1 2 2v4"/>
                                <path d="M2 18h20"/>
                            </svg>
                        </div>
                        <c:choose>
                            <c:when test="${phong != null && phong.id > 0}">
                                <h3>Cập nhật thông tin phòng</h3>
                                <span class="room-badge"><c:out value="${phong.soPhong}"/></span>
                            </c:when>
                            <c:otherwise>
                                <h3>Thông tin phòng mới</h3>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <a href="<%= prefix %>/phong" class="btn-outline-ynwa">&laquo; Về danh sách phòng</a>
                </div>

                <c:if test="${not empty loi}">
                    <div class="alert-loi"><c:out value="${loi}"/></div>
                </c:if>

                <form method="post" action="<%= prefix %>/phong">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">
                    <c:if test="${phong != null && phong.id > 0}">
                        <input type="hidden" name="id" value="${phong.id}">
                    </c:if>

                    <div class="form-grid">
                        <div class="form-field">
                            <label for="soPhong">Số phòng *</label>
                            <input type="text" id="soPhong" name="soPhong" value="<c:out value='${phong.soPhong}'/>" placeholder="VD: 101, 202..." required>
                        </div>

                        <div class="form-field">
                            <label for="tang">Tầng</label>
                            <input type="text" id="tang" name="tang" value="<c:out value='${tangNhap != null ? tangNhap : phong.tang}'/>" placeholder="VD: 1, 2, 3">
                        </div>

                        <div class="form-field">
                            <label for="loaiPhongId">Loại phòng *</label>
                            <select id="loaiPhongId" name="loaiPhongId" required>
                                <option value="">-- Chọn loại phòng --</option>
                                <c:forEach var="lp" items="${dsLoaiPhong}">
                                    <option value="${lp.id}" ${phong != null && phong.loaiPhongId == lp.id ? 'selected' : ''}>
                                        <c:out value="${lp.tenLoai}"/> (<fmt:formatNumber value="${lp.donGia}" pattern="#,##0"/> đ)
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <c:if test="${phong != null && phong.id > 0 && phong.trangThai != 'DANG_O'}">
                            <div class="form-field">
                                <label for="trangThai">Trạng thái</label>
                                <select id="trangThai" name="trangThai">
                                    <option value="">Giữ nguyên (${phong.trangThai})</option>
                                    <c:if test="${phong.trangThai == 'DANG_DON_DEP' || phong.trangThai == 'BAO_TRI'}">
                                        <option value="TRONG" ${trangThaiChon == 'TRONG' ? 'selected' : ''}>Trống</option>
                                    </c:if>
                                    <c:if test="${phong.trangThai == 'TRONG' || phong.trangThai == 'DANG_DON_DEP'}">
                                        <option value="BAO_TRI" ${trangThaiChon == 'BAO_TRI' ? 'selected' : ''}>Bảo trì</option>
                                    </c:if>
                                </select>
                            </div>
                        </c:if>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn-primary-ynwa">Lưu</button>
                        <a href="<%= prefix %>/phong" class="btn-outline-ynwa btn-lg">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</div>
</body>
</html>
