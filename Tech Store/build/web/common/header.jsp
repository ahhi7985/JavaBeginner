<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!-- Menu chính -->
<div class="top-menu">
    <div class="top-menu-inner">
        <ul>
            <li><a href="${pageContext.request.contextPath}/ProductServlet?action=home">Trang chủ</a></li>
            <c:if test="${not empty sessionScope.acc and sessionScope.acc.role eq 'ADMIN'}">
                <li><a href="${pageContext.request.contextPath}/ProductServlet?action=setup">Thêm sản phẩm</a></li>
            </c:if>
            <li><a href="${pageContext.request.contextPath}/ShoppingCartServlet?action=view">Giỏ hàng
                <c:if test="${not empty sessionScope.cart and sessionScope.cart.totalItems > 0}">
                    (${sessionScope.cart.totalItems})
                </c:if>
            </a></li>
        </ul>
        <ul class="menu-right">
            <c:choose>
                <c:when test="${not empty sessionScope.acc}">
                    <li><a style="cursor: default;">Xin chào, <strong>${sessionScope.acc.username}</strong>
                        <c:if test="${sessionScope.acc.role eq 'ADMIN'}">
                            <span style="color: #ffd700;">(Admin)</span>
                        </c:if>
                    </a></li>
                    <li><a href="${pageContext.request.contextPath}/LogoutServlet">Đăng xuất</a></li>
                </c:when>
                <c:otherwise>
                    <li><a href="${pageContext.request.contextPath}/LoginServlet">Đăng nhập</a></li>
                    <li><a href="${pageContext.request.contextPath}/RegisterServlet">Đăng ký</a></li>
                </c:otherwise>
            </c:choose>
        </ul>
    </div>
</div>

<!-- Header -->
<div class="header">
    <div class="header-inner">
        <a href="${pageContext.request.contextPath}/ProductServlet?action=home" class="logo">ABC <span>Ecommerce</span></a>

        <form action="${pageContext.request.contextPath}/ProductServlet" method="GET" class="search-form">
            <input type="hidden" name="action" value="search">
            <input type="text" name="keyword" placeholder="Tìm kiếm theo tên hoặc mô tả..."
                   value="${keyword}">
            <button type="submit">Tìm kiếm</button>
        </form>

        <a href="${pageContext.request.contextPath}/ShoppingCartServlet?action=view" class="cart-link">
            &#128722; Giỏ hàng
            <c:if test="${not empty sessionScope.cart and sessionScope.cart.totalItems > 0}">
                (${sessionScope.cart.totalItems})
            </c:if>
        </a>
    </div>
</div>
