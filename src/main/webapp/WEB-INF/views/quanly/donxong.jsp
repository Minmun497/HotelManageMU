<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Phòng cần dọn</title></head>
<body>
    <h2>Phòng cần dọn</h2>
    <p style="color:red"><c:out value="${loi}"/></p>

    <c:choose>
        <c:when test="${empty dsPhongCan}">
            <p>Không có phòng nào cần dọn</p>
        </c:when>
        <c:otherwise>
            <table border="1" cellpadding="6">
                <tr>
                    <th>Phòng</th>
                    <th>Tầng</th>
                    <th></th>
                </tr>
                <c:forEach var="p" items="${dsPhongCan}">
                    <tr>
                        <td><c:out value="${p.soPhong}"/></td>
                        <td><c:out value="${p.tang}"/></td>
                        <td>
                            <form action="${base}" method="post" style="display:inline">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                <input type="hidden" name="id" value="${p.id}">
                                <button type="submit">Dọn xong</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </table>
        </c:otherwise>
    </c:choose>

    <p><a href="${pageContext.request.contextPath}/home">Về trang chủ</a></p>
</body>
</html>
