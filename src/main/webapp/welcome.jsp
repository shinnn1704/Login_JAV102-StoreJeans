<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String user = (String) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>JAV102 Jeans Store - Trang chủ</title>
    <style>
        body { margin: 0; min-height: 100vh; background: #f3f3f1; font-family: Arial, Helvetica, sans-serif;
               display: flex; align-items: center; justify-content: center; padding: 20px; }
        .card { background: #fff; border-radius: 20px; padding: 40px 50px; text-align: center;
                box-shadow: 0 20px 50px rgba(0,0,0,.12); }
        .logo { width: 140px; }
        h1 { color: #16224f; margin: 16px 0 6px; }
        p { color: #666; }
        a { display: inline-block; margin-top: 16px; padding: 12px 28px; background: #16224f;
            color: #fff; text-decoration: none; border-radius: 10px; font-weight: bold; }
        a:hover { background: #24347a; }
    </style>
</head>
<body>
<div class="card">
    <img src="${pageContext.request.contextPath}/images/logo.png" alt="JAV102 Jeans Store" class="logo">
    <h1>Xin chào, <%= user %>!</h1>
    <p>Bạn đã đăng nhập thành công.</p>
    <a href="logout">Đăng xuất</a>
</div>
</body>
</html>