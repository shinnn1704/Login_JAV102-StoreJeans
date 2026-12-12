<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>JAV102 Jeans Store - Đăng nhập</title>
    <style>
        * { box-sizing: border-box; }
        body { margin: 0; min-height: 100vh; background: #f3f3f1; font-family: Arial, Helvetica, sans-serif;
               color: #1a1a1a; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .card { display: flex; width: 100%; max-width: 1024px; min-height: 508px; background: #fff;
                border-radius: 20px; overflow: hidden; box-shadow: 0 20px 50px rgba(0,0,0,.12); }
        .left { flex: 1; background: #f4f6fb; display: flex; flex-direction: column;
                align-items: center; justify-content: center; text-align: center; padding: 30px; }
        .left h3 { margin: 20px 0 4px; font-size: 22px; color: #16224f; }
        .left p { margin: 0; color: #666; }
        .logo { width: 100%; max-width: 230px; height: auto; }
        .right { flex: 1; padding: 50px 45px; }
        .brand { font-size: 24px; font-weight: bold; margin: 0 0 22px; color: #16224f; }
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
        .ok { background: #e8f5e9; color: #1b6e2d; padding: 10px 12px; border-radius: 8px; margin-bottom: 16px; }
        @media (max-width: 760px) { .left { display: none; } .right { padding: 36px 24px; } }
    </style>
</head>
<body>
<div class="card">
    <div class="left">
        <img src="${pageContext.request.contextPath}/logo/logo.png" alt="JAV102 Jeans Store" class="logo">
        <h3>Quần đẹp, mặc chuẩn</h3>
        <p>Hàng mới về mỗi tuần</p>
    </div>

    <div class="right">
        <div class="brand">JAV102 Jeans Store</div>
        <h1>Đăng nhập</h1>
        <p class="sub">Đăng nhập để xem và mua jeans</p>

        <% String error = (String) request.getAttribute("error"); %>
        <% if (error != null) { %><div class="error"><%= error %></div><% } %>
        <% if ("1".equals(request.getParameter("registered"))) { %>
            <div class="ok">Đăng ký thành công, hãy đăng nhập!</div>
        <% } %>

        <form action="login" method="post">
            <label for="username">Tài khoản</label>
            <input id="username" type="text" name="username" placeholder="Nhập tài khoản" required>
            <label for="password">Mật khẩu</label>
            <input id="password" type="password" name="password" placeholder="Nhập mật khẩu" required>
            <button type="submit">Đăng nhập</button>
        </form>
        <div class="foot">Chưa có tài khoản? <a href="register">Đăng ký</a></div>
    </div>
</div>
</body>
</html>