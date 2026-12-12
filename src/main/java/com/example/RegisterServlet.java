package com.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String confirm = req.getParameter("confirm");

        username = (username == null) ? "" : username.trim();
        password = (password == null) ? "" : password;

        String error = null;
        if (username.isEmpty() || password.isEmpty()) {
            error = "Vui lòng nhập đầy đủ thông tin!";
        } else if (!password.equals(confirm)) {
            error = "Mật khẩu nhập lại không khớp!";
        } else if (!UserStore.register(username, password)) {
            error = "Tài khoản đã tồn tại!";
        }

        if (error != null) {
            req.setAttribute("error", error);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        } else {
            resp.sendRedirect("login?registered=1");
        }
    }
}