<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ABC Ecommerce - Đăng nhập</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background-color: #f4f7f6;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            margin: 0;
        }
        .login-card {
            background: #fff;
            padding: 30px;
            border-radius: 4px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 400px;
        }
        .login-logo {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: #d63031;
            margin-bottom: 25px;
        }
        .login-logo span { color: #333; }
    </style>
</head>
<body>

    <div class="login-card">
        <div class="login-logo">
            <a href="${pageContext.request.contextPath}/ProductServlet?action=home" style="text-decoration: none; color: inherit;">
                ABC <span>Ecommerce</span>
            </a>
        </div>

        <h2 style="font-size: 18px; margin-bottom: 20px; text-align: center; color: #2d3436;">Đăng nhập</h2>

        <c:if test="${not empty sessionScope.loginMessage}">
            <div class="msg-info">${sessionScope.loginMessage}</div>
            <% session.removeAttribute("loginMessage"); %>
        </c:if>

        <c:if test="${not empty error}">
            <div class="msg-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/LoginServlet" method="POST">
            <div class="form-group">
                <label for="username">Tên đăng nhập</label>
                <input type="text" id="username" name="username" required
                       placeholder="Nhập tên đăng nhập">
            </div>

            <div class="form-group">
                <label for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" required
                       placeholder="Nhập mật khẩu">
            </div>

            <div style="margin-top: 15px;">
                <button type="submit" class="btn btn-red" style="width: 100%;">Đăng nhập</button>
            </div>
        </form>

        <div style="margin-top: 20px; text-align: center; border-top: 1px solid #eee; padding-top: 15px; font-size: 13px;">
            Chưa có tài khoản? <a href="${pageContext.request.contextPath}/RegisterServlet" style="color: #d63031; font-weight: bold;">Đăng ký ngay</a>
        </div>

        <div style="text-align: center; margin-top: 15px;">
            <a href="${pageContext.request.contextPath}/ProductServlet?action=home" style="font-size: 12px; color: #999;">&larr; Quay lại trang chủ</a>
        </div>
    </div>

</body>
</html>
