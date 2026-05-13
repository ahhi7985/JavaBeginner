<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ecommerce - Giỏ hàng</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <jsp:include page="/common/header.jsp"/>

    <div class="main-content">
        <div class="container">

            <h2 class="page-title">&#128722; Giỏ hàng</h2>

            <c:if test="${not empty errorMessage}">
                <div class="msg-error">${errorMessage}</div>
            </c:if>

            <c:choose>
                <c:when test="${not empty sessionScope.cart and sessionScope.cart.totalItems > 0}">

                    <!-- Bảng giỏ hàng -->
                    <form action="${pageContext.request.contextPath}/ShoppingCartServlet" method="POST">
                        <input type="hidden" name="action" value="update">
                        <table class="data-table">
                            <thead>
                                <tr>
                                    <th>Hình ảnh</th>
                                    <th>Sản phẩm</th>
                                    <th>Đơn giá</th>
                                    <th>Số lượng</th>
                                    <th>Thành tiền</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="entry" items="${sessionScope.cart.items}">
                                    <c:set var="item" value="${entry.value}"/>
                                    <tr>
                                        <td>
                                            <img src="${item.product.imageUrl}" alt="${item.product.productName}">
                                        </td>
                                        <td>
                                            <strong>${item.product.productName}</strong><br>
                                            <small style="color:#999">${item.product.productType}</small>
                                            <input type="hidden" name="productId" value="${item.product.productId}">
                                        </td>
                                        <td>$<fmt:formatNumber value="${item.product.price}" pattern="#,##0.00"/></td>
                                        <td>
                                            <input type="number" name="quantity_${item.product.productId}"
                                                   value="${item.quantity}" min="1" max="99">
                                        </td>
                                        <td><strong>$<fmt:formatNumber value="${item.lineTotal}" pattern="#,##0.00"/></strong></td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/ShoppingCartServlet?action=remove&productId=${item.product.productId}"
                                               class="btn btn-red btn-sm"
                                               onclick="return confirm('Bạn có chắc muốn xóa sản phẩm này?');">Xóa</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>

                        <div class="cart-total">
                            Tổng cộng: $<fmt:formatNumber value="${sessionScope.cart.totalAmount}" pattern="#,##0.00"/>
                        </div>

                        <div style="text-align: right; margin-bottom: 20px;">
                            <button type="submit" class="btn btn-orange">Cập nhật giỏ hàng</button>
                            <a href="${pageContext.request.contextPath}/ProductServlet?action=home" class="btn btn-gray" style="margin-left: 8px;">Tiếp tục mua sắm</a>
                        </div>
                    </form>

                    <!-- Thông tin giao hàng -->
                    <div class="form-box" style="max-width: 100%;">
                        <h3>Thông tin giao hàng</h3>
                        <form action="${pageContext.request.contextPath}/OrderServlet" method="POST">

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="customerName">Họ và tên *</label>
                                    <input type="text" id="customerName" name="customerName" required
                                           placeholder="Nhập họ và tên">
                                </div>
                                <div class="form-group">
                                    <label for="email">Email *</label>
                                    <input type="email" id="email" name="email" required
                                           placeholder="Nhập email"
                                           value="${sessionScope.acc.email}">
                                </div>
                            </div>

                            <div class="form-group">
                                <label for="address">Địa chỉ giao hàng *</label>
                                <input type="text" id="address" name="address" required
                                       placeholder="Nhập địa chỉ giao hàng">
                            </div>

                            <div class="form-row">
                                <div class="form-group">
                                    <label for="phone">Số điện thoại *</label>
                                    <input type="text" id="phone" name="phone" required
                                           placeholder="Nhập số điện thoại">
                                </div>
                                <div class="form-group">
                                    <label for="note">Ghi chú (Tùy chọn)</label>
                                    <input type="text" id="note" name="note"
                                           placeholder="Yêu cầu đặc biệt">
                                </div>
                            </div>

                            <div style="margin-top: 15px; text-align: center;">
                                <button type="submit" class="btn btn-red" style="padding: 10px 40px; font-size: 15px;">
                                    Đặt hàng - $<fmt:formatNumber value="${sessionScope.cart.totalAmount}" pattern="#,##0.00"/>
                                </button>
                            </div>

                        </form>
                    </div>

                </c:when>
                <c:otherwise>
                    <div class="no-results">
                        <p>Giỏ hàng của bạn đang trống.</p>
                        <p style="margin-top: 10px;">
                            <a href="${pageContext.request.contextPath}/ProductServlet?action=home" class="btn btn-red">Bắt đầu mua sắm</a>
                        </p>
                    </div>
                </c:otherwise>
            </c:choose>

        </div>
    </div>

    <jsp:include page="../common/footer.jsp"/>

</body>
</html>
