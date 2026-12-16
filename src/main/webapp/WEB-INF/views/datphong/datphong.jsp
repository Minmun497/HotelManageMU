<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%
    User u = (User) session.getAttribute("user");
    boolean quanLy = u != null && "QUAN_LY".equals(u.getVaiTro());
    String ctx = request.getContextPath();
    String prefix = ctx + (quanLy ? "/quanly" : "/letan");
    String home = prefix + "/home";

    String[][] menu = {
        {"tongquan", quanLy ? "Dashboard" : "Trang chủ"},
        {"phong", "Phòng"},
        {"datphong", "Đặt phòng"},
        {"checkin", "Check-in / Check-out"},
        {"khachhang", "Khách hàng"},
        {"dichvu", "Dịch vụ"},
        {"hoadon", "Hoá đơn"},
        {"nhanvien", "Nhân viên"}
    };
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Quản lý đặt phòng - YOU'LL NEVER WALK ALONE HOTEL</title>
    <link rel="stylesheet" href="<%= ctx %>/static/css/style.css">
    <style>
        .filter-group { display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
        .filter-group select, .form-inline input {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
        }
        .btn-outline {
            padding: 5px 10px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 12px; background: #faf7f2;
            display: inline-block; cursor: pointer; margin: 2px;
        }
        .btn-outline:hover { background: #efe8de; }
        .btn-action-sm {
            padding: 5px 10px; border: 1px solid #b8926a; border-radius: 5px;
            background: #b8926a; color: #fff; cursor: pointer; font-size: 12px;
            text-decoration: none; display: inline-block; margin: 2px;
        }
        .btn-action-sm:hover { opacity: 0.9; }
        .btn-danger-sm {
            padding: 5px 10px; border: 1px solid #d98282; border-radius: 5px;
            background: #fdf2f2; color: #b91c1c; cursor: pointer; font-size: 12px; margin: 2px;
        }
        .badge-tt {
            display: inline-block; padding: 4px 10px; border-radius: 12px;
            font-size: 12px; font-weight: 600; background: #efe8de; color: #4a3525;
        }
        .badge-warn {
            display: inline-block; margin-top: 4px; padding: 2px 8px; border-radius: 10px;
            font-size: 11px; background: #fdf2f2; color: #b91c1c; border: 1px solid #f5c2c2;
        }
        .alert-loi { color: #b91c1c; background: #fdf2f2; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #f5c2c2; }
        .alert-ok { color: #166534; background: #f0fdf4; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #bbf7d0; }
        .extend-box {
            border: 1px solid #b8926a; background: #fdfbf8; margin-bottom: 16px;
        }
        .form-inline { display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
        .num-col { text-align: right; font-variant-numeric: tabular-nums; }
    </style>
</head>
<body>
<div class="app">

    <aside class="sidebar">
        <div class="brand">
            <h1>YOU'LL NEVER WALK ALONE </h1>
            <span>HOTEL</span>
        </div>
        <% for (String[] m : menu) {
            if ("nhanvien".equals(m[0]) && !quanLy) continue;
            String linkMenu = home + "?trang=" + m[0];
            if ("phong".equals(m[0])) linkMenu = prefix + "/phong";
            if ("datphong".equals(m[0])) linkMenu = prefix + "/datphong";
            if ("checkin".equals(m[0])) linkMenu = prefix + "/checkin";
            if ("khachhang".equals(m[0])) linkMenu = prefix + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = prefix + "/dichvu";
            if ("hoadon".equals(m[0])) linkMenu = prefix + "/hoadon";
        %>
            <a href="<%= linkMenu %>" class="<%= "datphong".equals(m[0]) ? "active" : "" %>"><%= m[1] %></a>
        <% } %>
    </aside>

    <div class="main">
        <div class="topbar">
            <h2>Quản lý đặt phòng</h2>
            <div class="user">
                <span><%= u != null ? u.getTenDangNhap() : "" %> (<%= quanLy ? "Quản lý" : "Lễ tân" %>)</span>
                <a href="<%= ctx %>/logout" class="btn">ĐĂNG XUẤT</a>
            </div>
        </div>

        <div class="content">

            <c:if test="${not empty loi}">
                <div class="alert-loi"><c:out value="${loi}"/></div>
            </c:if>
            <c:if test="${param.dat == 'ok'}">
                <div class="alert-ok">Tạo đặt phòng thành công!</div>
            </c:if>

            <!-- ĐỀ XUẤT CHUYỂN PHÒNG KHI GIA HẠN BỊ TRÙNG LỊCH -->
            <c:if test="${phongDeXuat != null}">
                <div class="panel extend-box">
                    <h3>Đề xuất chuyển phòng tương đương để gia hạn đơn #${datPhongIdGiaHan}</h3>
                    <p style="font-size: 14px; margin: 8px 0 12px 0;">
                        Chuyển sang <strong>Phòng <c:out value="${phongDeXuat.soPhong}"/></strong>
                        (<c:out value="${phongDeXuat.tenLoai}"/>) đến ngày <strong>${ngayDiMoiGiaHan}</strong>:
                    </p>
                    <form action="${base}" method="post" class="form-inline">
                        <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                        <input type="hidden" name="action" value="giahanchuyen">
                        <input type="hidden" name="id" value="${datPhongIdGiaHan}">
                        <input type="hidden" name="phongMoiId" value="${phongDeXuat.id}">
                        <input type="hidden" name="ngayDiMoi" value="${ngayDiMoiGiaHan}">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Xác nhận chuyển phòng &amp; gia hạn</button>
                        <a href="${base}" class="btn-outline">Bỏ qua</a>
                    </form>
                </div>
            </c:if>

            <!-- KHUNG FORM GIA HẠN NGÀY TRẢ PHÒNG -->
            <div id="boxGiaHan" class="panel extend-box" style="display: none;">
                <h3 id="tieuDeGiaHan">Gia hạn trả phòng</h3>
                <form action="${base}" method="post" class="form-inline">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <input type="hidden" name="action" value="giahan">
                    <input type="hidden" name="id" id="giaHanId" value="">
                    <label style="font-size: 13px; font-weight: 600;">Ngày trả phòng mới:</label>
                    <input type="date" name="ngayDiMoi" required>
                    <button type="submit" class="btn-sm" style="cursor: pointer;">Lưu gia hạn</button>
                    <button type="button" class="btn-outline" onclick="document.getElementById('boxGiaHan').style.display='none'">Hủy</button>
                </form>
            </div>

            <!-- DANH SÁCH ĐẶT PHÒNG -->
            <div class="panel">
                <div class="toolbar" style="flex-wrap: wrap; gap: 12px;">
                    <form action="${base}" method="get" class="filter-group">
                        <label style="font-size: 14px; font-weight: 600; color: #4a3525;">Trạng thái:</label>
                        <select name="trangThai">
                            <option value="">Tất cả</option>
                            <option value="CHO_XAC_NHAN" ${trangThai == 'CHO_XAC_NHAN' ? 'selected' : ''}>Chờ xác nhận</option>
                            <option value="DA_XAC_NHAN" ${trangThai == 'DA_XAC_NHAN' ? 'selected' : ''}>Đã xác nhận</option>
                            <option value="DA_NHAN_PHONG" ${trangThai == 'DA_NHAN_PHONG' ? 'selected' : ''}>Đã nhận phòng</option>
                            <option value="DA_TRA_PHONG" ${trangThai == 'DA_TRA_PHONG' ? 'selected' : ''}>Đã trả phòng</option>
                            <option value="HUY" ${trangThai == 'HUY' ? 'selected' : ''}>Đã hủy</option>
                        </select>
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Lọc</button>
                    </form>

                    <div style="display: flex; gap: 8px; flex-wrap: wrap;">
                        <a href="${timPhongUrl}" class="btn-sm">+ Đặt phòng mới</a>
                        <a href="${base.replace('/datphong', '/phonghop')}" class="btn-outline">+ Đặt phòng họp</a>
                    </div>
                </div>

                <table>
                    <tr>
                        <th>ID</th>
                        <th>Khách</th>
                        <th>Phòng</th>
                        <th>Nhận phòng</th>
                        <th>Trả phòng</th>
                        <th class="num-col">Tiền cọc</th>
                        <th>Trạng thái</th>
                        <th>Nguồn</th>
                        <th>Thao tác</th>
                    </tr>
                    <c:choose>
                        <c:when test="${empty dsDatPhong}">
                            <tr><td colspan="9" class="empty">Chưa có đặt phòng nào.</td></tr>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="b" items="${dsDatPhong}">
                                <tr>
                                    <td><strong>#${b.id}</strong></td>
                                    <td><c:out value="${b.tenKhach}"/></td>
                                    <td><strong><c:out value="${b.soPhong}"/></strong></td>
                                    <td>${b.ngayDenHienThi}</td>
                                    <td>${b.ngayDiHienThi}</td>
                                    <td class="num-col"><fmt:formatNumber value="${b.tienCoc}" pattern="#,##0"/> đ</td>
                                    <td>
                                        <span class="badge-tt">${b.trangThaiHienThi}</span>
                                        <c:if test="${b.quaNgayDen}">
                                            <br><span class="badge-warn">Quá ngày đến (no-show)</span>
                                        </c:if>
                                    </td>
                                    <td>${b.nguon}</td>
                                    <td style="white-space: nowrap;">
                                        <c:if test="${b.trangThai == 'CHO_XAC_NHAN'}">
                                            <form action="${base}" method="post" style="display:inline">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="xacnhan">
                                                <input type="hidden" name="id" value="${b.id}">
                                                <button type="submit" class="btn-action-sm">Xác nhận</button>
                                            </form>
                                            <form action="${base}" method="post" style="display:inline"
                                                  onsubmit="return confirm('Từ chối đặt phòng này?')">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="tuchoi">
                                                <input type="hidden" name="id" value="${b.id}">
                                                <button type="submit" class="btn-danger-sm">Từ chối</button>
                                            </form>
                                        </c:if>

                                        <c:if test="${b.trangThai == 'DA_XAC_NHAN'}">
                                            <c:if test="${b.denNgayNhan}">
                                                <form action="${base}" method="post" style="display:inline">
                                                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                    <input type="hidden" name="action" value="nhanphong">
                                                    <input type="hidden" name="id" value="${b.id}">
                                                    <button type="submit" class="btn-action-sm">Nhận phòng</button>
                                                </form>
                                            </c:if>
                                            <c:set var="msgHuy" value="Hủy đặt phòng này?"/>
                                            <c:if test="${b.tienCoc > 0}">
                                                <c:set var="msgHuy">Hủy đặt phòng này? Đơn có tiền cọc <fmt:formatNumber value="${b.tienCoc}" pattern="#,##0"/> đ: hoàn lại cho khách.</c:set>
                                            </c:if>
                                            <form action="${base}" method="post" style="display:inline"
                                                  onsubmit="return confirm('${msgHuy}')">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="huy">
                                                <input type="hidden" name="id" value="${b.id}">
                                                <button type="submit" class="btn-danger-sm">Hủy</button>
                                            </form>
                                        </c:if>

                                        <c:if test="${b.trangThai == 'DA_NHAN_PHONG'}">
                                            <a href="${dichVuUrl}?datPhongId=${b.id}" class="btn-outline">Gọi dịch vụ</a>
                                            <button type="button" class="btn-outline" onclick="moGiaHan(${b.id}, '${b.soPhong}')">Gia hạn</button>
                                            <form action="${base}" method="post" style="display:inline"
                                                  onsubmit="return confirm('Trả phòng cho khách này?')">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="traphong">
                                                <input type="hidden" name="id" value="${b.id}">
                                                <button type="submit" class="btn-action-sm">Trả phòng</button>
                                            </form>
                                        </c:if>

                                        <c:if test="${b.trangThai == 'DA_TRA_PHONG'}">
                                            <a href="${hoaDonUrl}?datPhongId=${b.id}" class="btn-outline">Hóa đơn</a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </table>
            </div>

        </div>
    </div>

</div>

<script>
    function moGiaHan(id, soPhong) {
        document.getElementById('giaHanId').value = id;
        document.getElementById('tieuDeGiaHan').innerText = 'Gia hạn trả phòng cho đơn #' + id + ' (Phòng ' + soPhong + ')';
        var box = document.getElementById('boxGiaHan');
        box.style.display = 'block';
        box.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
    }
</script>
</body>
</html>