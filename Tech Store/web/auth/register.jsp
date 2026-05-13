<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ABC Ecommerce - Đăng ký</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        body {
            background-color: #f4f7f6;
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px 0;
        }
        .reg-card {
            background: #fff;
            padding: 30px;
            border-radius: 4px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px;
        }
        .reg-logo {
            text-align: center;
            font-size: 24px;
            font-weight: bold;
            color: #d63031;
            margin-bottom: 25px;
        }
        .reg-logo span { color: #333; }
    </style>
</head>
<body>

    <div class="reg-card">
        <div class="reg-logo">
            <a href="${pageContext.request.contextPath}/ProductServlet?action=home" style="text-decoration: none; color: inherit;">
                ABC <span>Ecommerce</span>
            </a>
        </div>

        <h2 style="font-size: 18px; margin-bottom: 20px; text-align: center; color: #2d3436;">Đăng ký tài khoản</h2>

        <c:if test="${not empty error}">
            <div class="msg-error">${error}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/RegisterServlet" method="POST" onsubmit="return validateForm()">
            <div class="form-group">
                <label for="username">Tên đăng nhập *</label>
                <input type="text" id="username" name="username" required
                       placeholder="Chọn tên đăng nhập">
            </div>

            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" id="email" name="email"
                       placeholder="Nhập địa chỉ email">
            </div>

            <div class="form-group">
                <label for="password">Mật khẩu *</label>
                <input type="password" id="password" name="password" required
                       placeholder="Tạo mật khẩu">
            </div>

            <div class="form-group">
                <label for="repass">Xác nhận mật khẩu *</label>
                <input type="password" id="repass" name="repass" required
                       placeholder="Nhập lại mật khẩu">
            </div>

            <div style="margin-top: 15px;">
                <button type="submit" class="btn btn-red" style="width: 100%;">Tạo tài khoản</button>
            </div>
        </form>

        <div style="margin-top: 20px; text-align: center; border-top: 1px solid #eee; padding-top: 15px; font-size: 13px;">
            Đã có tài khoản? <a href="${pageContext.request.contextPath}/LoginServlet" style="color: #d63031; font-weight: bold;">Đăng nhập ngay</a>
        </div>

        <div style="text-align: center; margin-top: 15px;">
            <a href="${pageContext.request.contextPath}/ProductServlet?action=home" style="font-size: 12px; color: #999;">&larr; Quay lại trang chủ</a>
        </div>
    </div>

    <script>
        function validateForm() {
            var pass = document.getElementById("password").value;
            var repass = document.getElementById("repass").value;
            if (pass !== repass) {
                alert("Mật khẩu không khớp!");
                return false;
            }
            return true;
        }
    </script>
</body>
</html>
