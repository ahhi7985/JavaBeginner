<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ABC Ecommerce - Trang chủ</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <jsp:include page="/common/header.jsp"/>

    <div class="main-content">
        <div class="container">

            <h2 class="page-title">${pageTitle}</h2>

            <c:if test="${not empty successMessage}">
                <div class="msg-success">${successMessage}</div>
            </c:if>

            <div class="content-with-sidebar">
                <!-- Sidebar Categories -->
                <div class="sidebar">
                    <h3>Danh mục sản phẩm</h3>
                    <ul class="category-list">
                        <li>
                            <a href="${pageContext.request.contextPath}/ProductServlet?action=home" 
                               class="${empty selectedCategory ? 'active' : ''}">
                                Tất cả sản phẩm
                            </a>
                        </li>
                        <c:forEach var="cat" items="${categories}">
                            <li>
                                <a href="${pageContext.request.contextPath}/ProductServlet?action=category&type=${cat}"
                                   class="${selectedCategory eq cat ? 'active' : ''}">
                                    ${cat}
                                </a>
                            </li>
                        </c:forEach>
                    </ul>
                </div>

                <!-- Product Grid -->
                <div class="main-area">
                    <c:choose>
                        <c:when test="${not empty productList}">
                            <div class="product-grid">
                                <c:forEach var="p" items="${productList}">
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
                        </c:when>
                        <c:otherwise>
                            <div class="no-results">
                                <p>Không tìm thấy sản phẩm nào.</p>
                                <c:if test="${not empty keyword}">
                                    <p><a href="${pageContext.request.contextPath}/ProductServlet?action=home">Quay lại tất cả sản phẩm</a></p>
                                </c:if>
                            </div>
                        </c:otherwise>
                    </c:choose>

                    <!-- Pagination -->
                    <c:if test="${totalPages > 1}">
                        <div class="pagination">
                            <c:if test="${currentPage > 1}">
                                <c:choose>
                                    <c:when test="${not empty keyword}">
                                        <a href="${pageContext.request.contextPath}/ProductServlet?action=search&keyword=${keyword}&page=${currentPage - 1}">&laquo; Trước</a>
                                    </c:when>
                                    <c:when test="${not empty selectedCategory}">
                                        <a href="${pageContext.request.contextPath}/ProductServlet?action=category&type=${selectedCategory}&page=${currentPage - 1}">&laquo; Trước</a>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/ProductServlet?action=home&page=${currentPage - 1}">&laquo; Trước</a>
                                    </c:otherwise>
                                </c:choose>
                            </c:if>

                            <c:forEach begin="1" end="${totalPages}" var="i">
                                <c:choose>
                                    <c:when test="${currentPage eq i}">
                                        <span class="current">${i}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <c:choose>
                                            <c:when test="${not empty keyword}">
                                                <a href="${pageContext.request.contextPath}/ProductServlet?action=search&keyword=${keyword}&page=${i}">${i}</a>
                                            </c:when>
                                            <c:when test="${not empty selectedCategory}">
                                                <a href="${pageContext.request.contextPath}/ProductServlet?action=category&type=${selectedCategory}&page=${i}">${i}</a>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="${pageContext.request.contextPath}/ProductServlet?action=home&page=${i}">${i}</a>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:otherwise>
                                </c:choose>
                            </c:forEach>

                            <c:if test="${currentPage < totalPages}">
                                <c:choose>
                                    <c:when test="${not empty keyword}">
                                        <a href="${pageContext.request.contextPath}/ProductServlet?action=search&keyword=${keyword}&page=${currentPage + 1}">Sau &raquo;</a>
                                    </c:when>
                                    <c:when test="${not empty selectedCategory}">
                                        <a href="${pageContext.request.contextPath}/ProductServlet?action=category&type=${selectedCategory}&page=${currentPage + 1}">Sau &raquo;</a>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${pageContext.request.contextPath}/ProductServlet?action=home&page=${currentPage + 1}">Sau &raquo;</a>
                                    </c:otherwise>
                                </c:choose>
                            </c:if>
                        </div>
                    </c:if>
                </div>
            </div>

        </div>
    </div>

    <jsp:include page="../common/footer.jsp"/>

</body>
</html>
