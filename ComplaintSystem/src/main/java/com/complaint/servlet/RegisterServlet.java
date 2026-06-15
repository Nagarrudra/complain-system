package com.complaint.servlet;

import com.complaint.dao.UserDAO;
import com.complaint.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("register.jsp").forward(req, res);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String username = req.getParameter("username").trim();
        String password = req.getParameter("password").trim();
        String confirmPassword = req.getParameter("confirmPassword").trim();
        String email = req.getParameter("email").trim();
        String fullName = req.getParameter("fullName").trim();
        String phone = req.getParameter("phone").trim();

        // Validation
        if (username.isEmpty() || password.isEmpty() || email.isEmpty() || fullName.isEmpty()) {
            req.setAttribute("error", "All fields marked * are required.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Passwords do not match.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        UserDAO dao = new UserDAO();

        if (dao.isUsernameExists(username)) {
            req.setAttribute("error", "Username already taken. Please choose another.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        if (dao.isEmailExists(email)) {
            req.setAttribute("error", "Email already registered. Please login.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        User user = new User(username, password, email, fullName, phone);
        boolean success = dao.registerUser(user);

        if (success) {
            req.setAttribute("success", "Registration successful! You can now login.");
            req.getRequestDispatcher("login.jsp").forward(req, res);
        } else {
            req.setAttribute("error", "Registration failed. Please try again.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }
}
