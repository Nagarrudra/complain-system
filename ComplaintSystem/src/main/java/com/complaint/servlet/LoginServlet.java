package com.complaint.servlet;

import com.complaint.dao.UserDAO;
import com.complaint.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        // If already logged in, redirect appropriately
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("user") != null) {
            User u = (User) session.getAttribute("user");
            res.sendRedirect(u.isAdmin() ? "admin.jsp" : "dashboard.jsp");
            return;
        }
        req.getRequestDispatcher("login.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String username = req.getParameter("username").trim();
        String password = req.getParameter("password").trim();

        if (username.isEmpty() || password.isEmpty()) {
            req.setAttribute("error", "Please fill in all fields.");
            req.getRequestDispatcher("login.jsp").forward(req, res);
            return;
        }

        UserDAO dao = new UserDAO();
        User user = dao.loginUser(username, password);

        if (user != null) {
            HttpSession session = req.getSession(true);
            session.setAttribute("user", user);
            session.setAttribute("userId", user.getId());
            session.setAttribute("username", user.getUsername());
            session.setAttribute("role", user.getRole());

            // Redirect based on role
            if (user.isAdmin()) {
                res.sendRedirect("admin.jsp");
            } else {
                res.sendRedirect("dashboard.jsp");
            }
        } else {
            req.setAttribute("error", "Invalid username or password. Please try again.");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        }
    }
}
