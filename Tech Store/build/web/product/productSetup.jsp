<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ABC Ecommerce - Thêm sản phẩm</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

    <jsp:include page="/common/header.jsp"/>

    <div class="main-content">
        <div class="container">

            <h2 class="page-title">Thêm sản phẩm mới</h2>

            <c:if test="${not empty errorMessage}">
                <div class="msg-error">${errorMessage}</div>
            </c:if>

            <c:if test="${not empty successMessage}">
                <div class="msg-success">${successMessage}</div>
            </c:if>

            <div class="form-box">
                <h3>Thông tin sản phẩm</h3>
                <form action="${pageContext.request.contextPath}/ProductServlet" method="POST">
                    <input type="hidden" name="action" value="insert">

                    <div class="form-row">
                        <div class="form-group">
                            <label for="productId">Mã sản phẩm *</label>
                            <input type="number" id="productId" name="productId" required
                                   placeholder="VD: 1009">
                        </div>
                        <div class="form-group">
                            <label for="productType">Loại sản phẩm</label>
                            <select id="productType" name="productType">
                                <option value="Điện thoại">Điện thoại</option>
                                <option value="Máy tính xách tay">Máy tính xách tay</option>
                                <option value="Máy in">Máy in</option>
                                <option value="Máy tính bảng">Máy tính bảng</option>
                                <option value="Phụ kiện">Phụ kiện</option>
                                <option value="Khác">Khác</option>
                            </select>
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="productName">Tên sản phẩm *</label>
                        <input type="text" id="productName" name="productName" required
                               placeholder="Nhập tên sản phẩm">
                    </div>

                    <div class="form-group">
                        <label for="description">Mô tả</label>
                        <textarea id="description" name="description"
                                  placeholder="Nhập mô tả sản phẩm"></textarea>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="price">Giá ($) *</label>
                            <input type="number" id="price" name="price" step="0.01" min="0" required
                                   placeholder="VD: 999.99">
                        </div>
                        <div class="form-group">
                            <label for="imageUrl">Đường dẫn ảnh</label>
                            <input type="text" id="imageUrl" name="imageUrl"
                                   placeholder="https://...">
                        </div>
                    </div>

                    <div style="margin-top: 15px;">
                        <button type="submit" class="btn btn-red">Lưu sản phẩm</button>
                        <a href="${pageContext.request.contextPath}/ProductServlet?action=home" class="btn btn-gray"
                           style="margin-left: 8px;">Hủy</a>
                    </div>
                </form>
            </div>

        </div>
    </div>

    <jsp:include page="../common/footer.jsp"/>

</body>
</html>
