<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ABC Ecommerce - Chi tiết sản phẩm</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <jsp:include page="/common/header.jsp"/>

    <div class="main-content">
        <div class="container">

            <c:choose>
                <c:when test="${not empty product}">

                    <h2 class="page-title">Chi tiết sản phẩm</h2>

                    <div class="detail-box">
                        <img src="${product.imageUrl}" alt="${product.productName}">

                        <div class="detail-info">
                            <div class="d-type">${product.productType} | Mã SP: ${product.productId}</div>
                            <h2>${product.productName}</h2>
                            <div class="d-price">
                                $<fmt:formatNumber value="${product.price}" pattern="#,##0.00"/>
                            </div>
                            <div class="d-desc">${product.description}</div>

                            <div class="action-buttons">
                                <a href="${pageContext.request.contextPath}/ShoppingCartServlet?action=add&productId=${product.productId}"
                                   class="btn-cart">&#128722; Thêm vào giỏ hàng</a>
                                <a href="${pageContext.request.contextPath}/ShoppingCartServlet?action=add&productId=${product.productId}&buyNow=true"
                                   class="btn-buy-now">&#9889; Mua ngay</a>
                            </div>
                            
                            <a href="${pageContext.request.contextPath}/ProductServlet?action=home" class="btn-back">&larr; Quay lại</a>
                        </div>
                    </div>

                </c:when>
                <c:otherwise>
                    <div class="no-results">
                        <p>Không tìm thấy sản phẩm.</p>
                        <p><a href="${pageContext.request.contextPath}/ProductServlet?action=home">Quay lại trang chủ</a></p>
                    </div>
                </c:otherwise>
            </c:choose>

            <!-- Sản phẩm liên quan -->
            <c:if test="${not empty relatedProducts}">
                <div style="margin-top: 40px;">
                    <h2 class="page-title">Sản phẩm liên quan</h2>
                    <div class="product-grid">
                        <c:forEach var="p" items="${relatedProducts}">
                            <div class="product-item">
                                <a href="${pageContext.request.contextPath}/ProductServlet?action=details&productId=${p.productId}">
                                    <img src="${p.imageUrl}" alt="${p.productName}">
                                </a>
                                <div class="p-name">
                                    <a href="${pageContext.request.contextPath}/ProductServlet?action=details&productId=${p.productId}">
                                        ${p.productName}
                                    </a>
                                </div>
                                <div class="p-id">Mã SP: ${p.productId}</div>
                                <div class="p-price">
                                    $<fmt:formatNumber value="${p.price}" pattern="#,##0.00"/>
                                </div>
                                <a href="${pageContext.request.contextPath}/ProductServlet?action=details&productId=${p.productId}"
                                   class="btn-detail">Xem chi tiết</a>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:if>

        </div>
    </div>

    <jsp:include page="../common/footer.jsp"/>

</body>
</html>
