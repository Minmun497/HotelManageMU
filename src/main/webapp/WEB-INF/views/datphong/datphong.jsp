<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.mycompany.hotelmumanage.model.User" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    User u = (User) session.getAttribute("user");
    boolean quanLy = u != null && "QUAN_LY".equals(u.getVaiTro());
    String ctx = request.getContextPath();
    String home = ctx + (quanLy ? "/quanly" : "/letan") + "/home";

    String[][] menu = {
        {"tongquan", quanLy ? "Dashboard" : "Trang chủ", quanLy ? "Bảng điều khiển quản lý" : "Quầy lễ tân"},
        {"phong", "Phòng", "Quản lý phòng"},
        {"datphong", "Đặt phòng", "Quản lý đặt phòng"},
        {"checkin", "Check-in / Check-out", "Check-in / Check-out"},
        {"khachhang", "Khách hàng", "Quản lý khách hàng"},
        {"dichvu", "Dịch vụ", "Quản lý dịch vụ"},
        {"hoadon", "Hoá đơn", "Hoá đơn và thanh toán"},
        {"nhanvien", "Nhân viên", "Quản lý nhân viên"}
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
        .filter-group select, .form-grid input, .form-grid select {
            padding: 8px 12px; border: 1px solid #d8cfc4; border-radius: 6px;
            font-size: 14px; background: #fff; color: #2c1e16;
        }
        .btn-outline {
            padding: 6px 12px; border: 1px solid #b8926a; border-radius: 6px;
            color: #6e5034; text-decoration: none; font-size: 13px; background: #faf7f2;
            display: inline-block;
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
        .form-card { border: 1px solid #b8926a; background: #fdfbf8; }
        .form-grid {
            display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 14px; margin: 14px 0;
        }
        .form-field { display: flex; flex-direction: column; gap: 6px; font-size: 13px; font-weight: 600; color: #4a3525; }
        .badge-tt {
            display: inline-block; padding: 4px 10px; border-radius: 12px;
            font-size: 12px; font-weight: 600; background: #efe8de; color: #4a3525;
        }
        .badge-warn {
            display: inline-block; margin-top: 4px; padding: 2px 8px; border-radius: 10px;
            font-size: 11px; background: #fdf2f2; color: #b91c1c; border: 1px solid #f5c2c2;
        }
        .alert-loi { color: #b91c1c; background: #fdf2f2; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; }
        .alert-ok { color: #166534; background: #f0fdf4; padding: 10px 14px; border-radius: 6px; margin-bottom: 14px; border: 1px solid #bbf7d0; }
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
            if ("phong".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly/phong" : "/letan/phong");
            if ("datphong".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly" : "/letan") + "/datphong";
            if ("khachhang".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly" : "/letan") + "/khachhang";
            if ("dichvu".equals(m[0])) linkMenu = ctx + (quanLy ? "/quanly/dichvu" : "/letan/dichvu");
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
                <div class="alert-ok">Đặt phòng thành công!</div>
            </c:if>

            <!-- KHUNG FORM ĐẶT PHÒNG NGAY TRÊN 1 TRANG -->
            <div id="khungFormDatPhong" class="panel form-card" style="display: none;">
                <h3>Tạo đặt phòng mới</h3>
                <form action="${base}" method="post">
                    <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                    <div class="form-grid">
                        <div class="form-field">
                            <label>Phòng *</label>
                            <select name="phongId" required>
                                <c:forEach var="p" items="${dsPhong}">
                                    <option value="${p.id}">Phòng <c:out value="${p.soPhong}"/> - <c:out value="${p.tenLoai}"/> (Tầng ${p.tang})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-field">
                            <label>Khách hàng *</label>
                            <select name="khachHangId" required>
                                <option value="0">-- Chọn khách hàng --</option>
                                <c:forEach var="k" items="${dsKhach}">
                                    <option value="${k.id}" ${khachChon == k.id ? 'selected' : ''}><c:out value="${k.hoTen}"/> - <c:out value="${k.sdt}"/></option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="form-field">
                            <label>Ngày nhận phòng (14:00) *</label>
                            <input type="date" name="ngayDen" value="${ngayDen}" required>
                        </div>
                        <div class="form-field">
                            <label>Ngày trả phòng (12:00) *</label>
                            <input type="date" name="ngayDi" value="${ngayDi}" required>
                        </div>
                        <div class="form-field">
                            <label>Tiền cọc (VNĐ)</label>
                            <input type="text" name="tienCoc" placeholder="VD: 200000" value="<c:out value='${tienCocNhap}'/>">
                        </div>
                    </div>
                    <div style="display: flex; gap: 10px; margin-top: 8px;">
                        <button type="submit" class="btn-sm" style="cursor: pointer;">Xác nhận đặt phòng</button>
                        <button type="button" class="btn-outline" style="cursor: pointer;" onclick="document.getElementById('khungFormDatPhong').style.display='none'">Hủy</button>
                    </div>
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

                    <div>
                        <c:choose>
                            <c:when test="${not empty dsPhong}">
                                <button type="button" class="btn-sm" style="cursor: pointer;" onclick="moFormDatPhong()">+ Đặt phòng mới</button>
                            </c:when>
                            <c:otherwise>
                                <a href="${timPhongUrl}" class="btn-sm">+ Đặt phòng mới</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>

                <table>
                    <tr>
                        <th>ID</th>
                        <th>Khách</th>
                        <th>Phòng</th>
                        <th>Nhận phòng</th>
                        <th>Trả phòng</th>
                        <th>Tiền cọc</th>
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
                                    <td>${b.tienCoc}</td>
                                    <td>
                                        <span class="badge-tt">${b.trangThaiHienThi}</span>
                                        <c:if test="${b.quaNgayDen}">
                                            <br><span class="badge-warn">Quá ngày đến (no-show)</span>
                                        </c:if>
                                    </td>
                                    <td>${b.nguon}</td>
                                    <td>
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
                                            <form action="${base}" method="post" style="display:inline"
                                                  onsubmit="return confirm('Hủy đặt phòng này?')">
                                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                                <input type="hidden" name="action" value="huy">
                                                <input type="hidden" name="id" value="${b.id}">
                                                <button type="submit" class="btn-danger-sm">Hủy</button>
                                            </form>
                                        </c:if>

                                        <c:if test="${b.trangThai == 'DA_NHAN_PHONG'}">
                                            <a href="${dichVuUrl}?datPhongId=${b.id}" class="btn-outline">Gọi dịch vụ</a>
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
    function moFormDatPhong() {
        var khung = document.getElementById('khungFormDatPhong');
        khung.style.display = 'block';
        khung.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
    }
</script>
</body>
</html>