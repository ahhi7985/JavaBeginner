<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ecommerce - Lỗi</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <jsp:include page="common/header.jsp"/>

    <div class="main-content">
        <div class="container">

            <div class="error-box">
                <h2>&#9888; Đã xảy ra lỗi!</h2>
                <p>
                    <c:choose>
                        <c:when test="${not empty errorMessage}">${errorMessage}</c:when>
                        <c:otherwise>Đã xảy ra lỗi không mong muốn.</c:otherwise>
                    </c:choose>
                </p>
                <div style="margin-top: 20px;">
                    <a href="${pageContext.request.contextPath}/ProductServlet?action=home" class="btn btn-red">Quay lại trang chủ</a>
                </div>
            </div>

        </div>
    </div>

    <jsp:include page="common/footer.jsp"/>

</body>
</html>
