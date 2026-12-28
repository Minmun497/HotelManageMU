<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();
    String tenHienThi = (currentUser != null && currentUser.getTenDangNhap() != null)
            ? currentUser.getTenDangNhap() : "";
    String chuDau = !tenHienThi.isEmpty() ? tenHienThi.substring(0, 1).toUpperCase() : "Q";
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>${empty thietBi || thietBi.id == 0 ? 'Thêm' : 'Sửa'} thiết bị - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css?v=4">
    <style>
        .topbar a.btn,
        .topbar a.btn:link,
        .topbar a.btn:visited {
            display: inline-flex; align-items: center; justify-content: center;
            height: 36px; padding: 0 16px; margin-left: 0; border-radius: 9px;
            border: 1.5px solid var(--sand-200, #EADBCB); background: #FFFFFF;
            color: var(--espresso-800, #2E2219); font-size: 13px; font-weight: 600;
            text-decoration: none; box-shadow: none;
        }
        .topbar a.btn:hover { background: var(--sand-100, #F4EDE4); border-color: var(--sand-400, #C9A58E); }

        .btn-primary-ynwa, button.btn-primary-ynwa {
            display: inline-flex; align-items: center; justify-content: center;
            height: 40px; padding: 0 22px; margin-left: 0; border-radius: 10px; border: none;
            background: linear-gradient(135deg, var(--sand-500, #B68D65) 0%, var(--sand-600, #8F6844) 100%);
            color: #FFFFFF; font-size: 14px; font-weight: 700; cursor: pointer;
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.22);
        }
        .btn-primary-ynwa:hover { background: var(--espresso-800, #2E2219); }
        .btn-outline-ynwa, a.btn-outline-ynwa {
            display: inline-flex; align-items: center; justify-content: center;
            height: 40px; padding: 0 18px; margin-left: 0; border-radius: 10px;
            border: 1.5px solid var(--sand-200, #EADBCB); background: #FFFFFF;
            color: var(--espresso-800, #2E2219); font-size: 13.5px; font-weight: 600;
            text-decoration: none; box-shadow: none;
        }
        .btn-outline-ynwa:hover { background: var(--sand-100, #F4EDE4); border-color: var(--sand-400, #C9A58E); }

        .alert-box--error {
            padding: 12px 16px; margin-bottom: 18px; border-radius: 12px; font-size: 13.5px;
            background: #FFF6F5; color: #912018; border: 1px solid #F3C4BF; border-left: 4px solid #D92D20;
        }
        .dash-hero {
            padding: 20px 26px;
            background: linear-gradient(125deg, #FFFFFF 0%, #FBF8F3 100%);
            border-left: 4px solid var(--sand-500, #B68D65);
        }
        .hero-row { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px; }

        .form-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 16px; max-width: 760px;
        }
        .form-field { display: flex; flex-direction: column; gap: 6px; }
        .form-field.full { grid-column: 1 / -1; }
        .form-field label { font-size: 13px; font-weight: 700; color: var(--espresso-800, #2E2219); }
        .ynwa-input, .ynwa-textarea {
            width: 100%; box-sizing: border-box; padding: 10px 12px;
            border: 1.5px solid var(--sand-200, #EADBCB); border-radius: 10px;
            background: #FCFAF7; color: var(--espresso-900, #1F1712);
            font-family: var(--font-1, "Inter", sans-serif); font-size: 14px; outline: none;
        }
        .ynwa-input:focus, .ynwa-textarea:focus {
            background: #FFFFFF; border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
        }
        .form-actions { display: flex; gap: 10px; margin-top: 20px; }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>${empty thietBi || thietBi.id == 0 ? 'Thêm' : 'Sửa'} thiết bị</h2>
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
                <div class="alert-box--error"><c:out value="${loi}"/></div>
            </c:if>

            <div class="panel dash-hero">
                <div class="hero-row">
                    <div>
                        <div class="pretitle">Danh mục tài sản</div>
                        <h3 style="margin:2px 0 0; font-size:20px;">
                            ${empty thietBi || thietBi.id == 0 ? 'Thêm thiết bị mới' : 'Cập nhật thông tin thiết bị'}
                        </h3>
                    </div>
                    <a href="${pageContext.request.contextPath}/quanly/thietbi" class="btn-outline-ynwa">&laquo; Về danh sách</a>
                </div>
            </div>

            <div class="panel">
                <c:choose>
                    <c:when test="${donGiaNhap != null}">
                        <c:set var="giaHienThi" value="${donGiaNhap}"/>
                    </c:when>
                    <c:when test="${not empty thietBi}">
                        <c:set var="giaHienThi" value="${thietBi.donGia}"/>
                    </c:when>
                    <c:otherwise>
                        <c:set var="giaHienThi" value=""/>
                    </c:otherwise>
                </c:choose>

                <form action="${pageContext.request.contextPath}/quanly/thietbi" method="post">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="luu">
                    <input type="hidden" name="id" value="${thietBi.id == 0 ? '' : thietBi.id}">

                    <div class="form-grid">
                        <div class="form-field full">
                            <label for="tenThietBi">Tên thiết bị *</label>
                            <input id="tenThietBi" type="text" name="tenThietBi" class="ynwa-input" maxlength="100"
                                   value="<c:out value='${thietBi.tenThietBi}'/>" required>
                        </div>

                        <div class="form-field">
                            <label for="loai">Loại</label>
                            <input id="loai" type="text" name="loai" class="ynwa-input" maxlength="50"
                                   placeholder="VD: Điện tử, Nội thất..." value="<c:out value='${thietBi.loai}'/>">
                        </div>

                        <div class="form-field">
                            <label for="donGia">Giá đền bù (VNĐ) *</label>
                            <input id="donGia" type="text" name="donGia" class="ynwa-input" inputmode="numeric"
                                   placeholder="VD: 500000" value="<c:out value='${giaHienThi}'/>" required>
                        </div>

                        <div class="form-field full">
                            <label for="moTa">Mô tả</label>
                            <textarea id="moTa" name="moTa" class="ynwa-textarea" rows="3" maxlength="255"
                                      placeholder="Ghi chú thêm về thiết bị..."><c:out value="${thietBi.moTa}"/></textarea>
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn-primary-ynwa">Lưu thiết bị</button>
                        <a href="${pageContext.request.contextPath}/quanly/thietbi" class="btn-outline-ynwa">Hủy</a>
                    </div>
                </form>
            </div>
        </div>
    </div>

</div>
</body>
</html>
