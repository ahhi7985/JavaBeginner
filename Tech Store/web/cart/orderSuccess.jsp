<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ecommerce - Đặt hàng thành công</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <jsp:include page="/common/header.jsp"/>

    <div class="main-content">
        <div class="container">

            <div class="success-box">
                <h2>&#10004; Đặt hàng thành công!</h2>

                <c:if test="${not empty customerName}">
                    <p>Cảm ơn bạn, <strong>${customerName}</strong>!</p>
                </c:if>

                <c:if test="${not empty orderId}">
                    <p class="order-id">Mã đơn hàng: #${orderId}</p>
                </c:if>

                <c:if test="${not empty totalAmount}">
                    <p>Tổng thanh toán: <strong>$<fmt:formatNumber value="${totalAmount}" pattern="#,##0.00"/></strong></p>
                </c:if>

                <p style="color: #999; margin-top: 15px;">
                    Đơn hàng của bạn đã được tiếp nhận và đang được xử lý.<br>
                    Chúng tôi sẽ liên hệ với bạn sớm để thông báo chi tiết giao hàng.
                </p>

                <div style="margin-top: 25px;">
                    <a href="${pageContext.request.contextPath}/ProductServlet?action=home" class="btn btn-red">Tiếp tục mua sắm</a>
                </div>
            </div>

        </div>
    </div>

    <jsp:include page="../common/footer.jsp"/>

</body>
</html>
