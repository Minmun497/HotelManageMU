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
    <title>Thiết bị phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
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
            height: 38px; padding: 0 18px; margin-left: 0; border-radius: 10px; border: none;
            background: linear-gradient(135deg, var(--sand-500, #B68D65) 0%, var(--sand-600, #8F6844) 100%);
            color: #FFFFFF; font-size: 13.5px; font-weight: 700; cursor: pointer;
            box-shadow: 0 4px 12px rgba(142, 101, 64, 0.22);
        }
        .btn-primary-ynwa:hover { background: var(--espresso-800, #2E2219); }
        .btn-outline-ynwa, a.btn-outline-ynwa, button.btn-outline-ynwa {
            display: inline-flex; align-items: center; justify-content: center;
            height: 36px; padding: 0 14px; margin-left: 0; border-radius: 9px;
            border: 1.5px solid var(--sand-200, #EADBCB); background: #FFFFFF;
            color: var(--espresso-800, #2E2219); font-size: 13px; font-weight: 600;
            text-decoration: none; cursor: pointer; box-shadow: none;
        }
        .btn-outline-ynwa:hover { background: var(--sand-100, #F4EDE4); border-color: var(--sand-400, #C9A58E); }
        .btn-danger-ynwa, button.btn-danger-ynwa {
            display: inline-flex; align-items: center; justify-content: center;
            height: 34px; padding: 0 12px; margin-left: 0; border-radius: 8px;
            border: 1.5px solid #F2B8B5; background: #FFF6F6; color: #B42318;
            font-size: 12.5px; font-weight: 600; cursor: pointer; box-shadow: none;
        }
        .btn-danger-ynwa:hover { background: #FEE4E2; border-color: #E28681; }

        .dash-hero {
            padding: 20px 26px;
            background: linear-gradient(125deg, #FFFFFF 0%, #FBF8F3 100%);
            border-left: 4px solid var(--sand-500, #B68D65);
        }
        .hero-row {
            display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px;
        }
        .alert-box--error {
            padding: 12px 16px; margin-bottom: 18px; border-radius: 12px; font-size: 13.5px;
            background: #FFF6F5; color: #912018; border: 1px solid #F3C4BF; border-left: 4px solid #D92D20;
        }
        .ynwa-input, .ynwa-select {
            height: 36px; padding: 0 11px; border: 1.5px solid var(--sand-200, #EADBCB);
            border-radius: 9px; background: #FCFAF7; color: var(--espresso-900, #1F1712);
            font-family: var(--font-1, "Inter", sans-serif); font-size: 13px; outline: none;
        }
        .ynwa-input:focus, .ynwa-select:focus {
            background: #FFFFFF; border-color: var(--sand-500, #B68D65);
            box-shadow: 0 0 0 3px rgba(182, 141, 101, 0.16);
        }
        .inline-form { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }
        .badge-loai {
            display: inline-flex; padding: 3px 10px; border-radius: 999px;
            background: var(--sand-100, #F4EDE4); border: 1px solid var(--sand-200, #EADBCB);
            color: var(--espresso-800, #2E2219); font-size: 12px; font-weight: 600;
        }
        .add-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 12px; align-items: end;
        }
        .add-field { display: flex; flex-direction: column; gap: 5px; }
        .add-field label { font-size: 12px; font-weight: 700; color: var(--text-muted, #76695E); }
        .add-field .ynwa-input, .add-field .ynwa-select { width: 100%; height: 38px; box-sizing: border-box; }
        .table-responsive { overflow-x: auto; }
    </style>
</head>
<body>
<div class="app">

    <jsp:include page="/WEB-INF/views/common/sidebar.jsp" />

    <div class="main">
        <div class="topbar">
            <h2>Thiết bị phòng</h2>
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
                        <div class="pretitle">Cơ sở vật chất &amp; tài sản</div>
                        <h3 style="margin:2px 0 0; font-size:20px;">
                            Thiết bị trong phòng <c:out value="${phong.soPhong}"/>
                        </h3>
                    </div>
                    <div style="display:flex; gap:8px; flex-wrap:wrap;">
                        <a href="<%= ctx %>/quanly/thietbi" class="btn-outline-ynwa">Danh mục thiết bị</a>
                        <a href="<%= ctx %>/quanly/phong" class="btn-outline-ynwa">&laquo; Về danh sách phòng</a>
                    </div>
                </div>
            </div>

            <c:if test="${not empty phong}">
                <c:set var="url" value="${pageContext.request.contextPath}/quanly/phongthietbi"/>

                <div class="panel">
                    <h3>Đang có trong phòng</h3>
                    <div class="table-responsive">
                        <table>
                            <thead>
                                <tr>
                                    <th>Thiết bị</th>
                                    <th>Loại</th>
                                    <th>Số lượng / Tình trạng / Ghi chú</th>
                                    <th style="text-align:right; width:90px;">Gỡ bỏ</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${empty dsThietBiPhong}">
                                        <tr><td colspan="4" class="empty">Phòng chưa có thiết bị nào.</td></tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="r" items="${dsThietBiPhong}">
                                            <tr>
                                                <td><strong><c:out value="${r.tenThietBi}"/></strong></td>
                                                <td>
                                                    <c:choose>
                                                        <c:when test="${not empty r.loai}"><span class="badge-loai"><c:out value="${r.loai}"/></span></c:when>
                                                        <c:otherwise>-</c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td>
                                                    <form action="${url}" method="post" class="inline-form">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="sua">
                                                        <input type="hidden" name="phongId" value="${phong.id}">
                                                        <input type="hidden" name="id" value="${r.id}">
                                                        <input type="number" name="soLuong" class="ynwa-input" min="1" value="${r.soLuong}" style="width:70px;" required>
                                                        <select name="tinhTrang" class="ynwa-select">
                                                            <option value="TOT" ${r.tinhTrang == 'TOT' ? 'selected' : ''}>Tốt</option>
                                                            <option value="HONG" ${r.tinhTrang == 'HONG' ? 'selected' : ''}>Hỏng</option>
                                                            <option value="DANG_SUA" ${r.tinhTrang == 'DANG_SUA' ? 'selected' : ''}>Đang sửa</option>
                                                        </select>
                                                        <input type="text" name="ghiChu" class="ynwa-input" maxlength="255" style="min-width:180px; flex:1;"
                                                               placeholder="Ghi chú..." value="<c:out value='${r.ghiChu}'/>">
                                                        <button type="submit" class="btn-outline-ynwa" style="height:34px; font-size:12.5px;">Lưu</button>
                                                    </form>
                                                </td>
                                                <td style="text-align:right; white-space:nowrap;">
                                                    <form action="${url}" method="post" style="display:inline;"
                                                          data-ten="<c:out value='${r.tenThietBi}'/>"
                                                          onsubmit="return confirm('Gỡ thiết bị ' + this.dataset.ten + ' khỏi phòng?');">
                                                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                        <input type="hidden" name="action" value="xoa">
                                                        <input type="hidden" name="phongId" value="${phong.id}">
                                                        <input type="hidden" name="id" value="${r.id}">
                                                        <button type="submit" class="btn-danger-ynwa">Gỡ</button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="panel">
                    <h3>+ Thêm thiết bị vào phòng</h3>
                    <form action="${url}" method="post" class="add-grid">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="them">
                        <input type="hidden" name="phongId" value="${phong.id}">

                        <div class="add-field">
                            <label>Thiết bị</label>
                            <select name="thietBiId" class="ynwa-select" required>
                                <option value="">-- Chọn thiết bị --</option>
                                <c:forEach var="t" items="${dsThietBi}">
                                    <option value="${t.id}" ${t.id == thietBiIdNhap ? 'selected' : ''}><c:out value="${t.tenThietBi}"/></option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="add-field">
                            <label>Số lượng</label>
                            <input type="number" name="soLuong" class="ynwa-input" min="1"
                                   value="<c:out value='${empty soLuongNhap ? 1 : soLuongNhap}'/>" required>
                        </div>

                        <div class="add-field">
                            <label>Tình trạng</label>
                            <select name="tinhTrang" class="ynwa-select">
                                <option value="TOT" ${tinhTrangNhap == 'TOT' ? 'selected' : ''}>Tốt</option>
                                <option value="HONG" ${tinhTrangNhap == 'HONG' ? 'selected' : ''}>Hỏng</option>
                                <option value="DANG_SUA" ${tinhTrangNhap == 'DANG_SUA' ? 'selected' : ''}>Đang sửa</option>
                            </select>
                        </div>

                        <div class="add-field">
                            <label>Ghi chú</label>
                            <input type="text" name="ghiChu" class="ynwa-input" maxlength="255"
                                   placeholder="Ghi chú nếu có..." value="<c:out value='${ghiChuNhap}'/>">
                        </div>

                        <div>
                            <button type="submit" class="btn-primary-ynwa" style="width:100%;">Thêm vào phòng</button>
                        </div>
                    </form>
                </div>
            </c:if>
        </div>
    </div>

</div>
</body>
</html>
