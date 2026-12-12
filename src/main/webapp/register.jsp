<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>JAV102 Jeans Store - Đăng ký</title>
    <style>
        * { box-sizing: border-box; }
        body { margin: 0; min-height: 100vh; background: #f3f3f1; font-family: Arial, Helvetica, sans-serif;
               color: #1a1a1a; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .card { width: 100%; max-width: 460px; background: #fff; border-radius: 20px;
                padding: 40px 45px; box-shadow: 0 20px 50px rgba(0,0,0,.12); }
        .logo { width: 110px; display: block; margin: 0 auto 16px; }
        h1 { margin: 0; font-size: 32px; }
        .sub { margin: 4px 0 26px; color: #666; }
        label { display: block; font-size: 14px; color: #444; margin-bottom: 6px; }
        input { width: 100%; padding: 14px; font-size: 16px; border: 1px solid #ccc;
                border-radius: 10px; margin-bottom: 18px; outline: none; }
        input:focus { border-color: #16224f; }
        button { width: 100%; padding: 14px; font-size: 18px; font-weight: bold; color: #fff;
                 background: #16224f; border: 0; border-radius: 10px; cursor: pointer; }
        button:hover { background: #24347a; }
        .foot { text-align: center; margin-top: 18px; color: #555; }
        .foot a { color: #0b57b7; font-weight: bold; text-decoration: none; }
        .error { background: #fdecea; color: #b3261e; padding: 10px 12px; border-radius: 8px; margin-bottom: 16px; }
    </style>
</head>
<body>
<div class="card">
    <img src="${pageContext.request.contextPath}/images/logo.png" alt="JAV102 Jeans Store" class="logo">
    <h1>Đăng ký</h1>
    <p class="sub">Tạo tài khoản để mua jeans</p>

    <% String error = (String) request.getAttribute("error"); %>
    <% if (error != null) { %><div class="error"><%= error %></div><% } %>

    <form action="register" method="post">
        <label for="username">Tài khoản</label>
        <input id="username" type="text" name="username" placeholder="Nhập tài khoản" required>
        <label for="password">Mật khẩu</label>
        <input id="password" type="password" name="password" placeholder="Nhập mật khẩu" required>
        <label for="confirm">Nhập lại mật khẩu</label>
        <input id="confirm" type="password" name="confirm" placeholder="Nhập lại mật khẩu" required>
        <button type="submit">Đăng ký</button>
    </form>
    <div class="foot">Đã có tài khoản? <a href="login">Đăng nhập</a></div>
</div>
</body>
</html>