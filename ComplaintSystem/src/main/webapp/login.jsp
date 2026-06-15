<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("user") != null) {
        com.complaint.model.User u = (com.complaint.model.User) session.getAttribute("user");
        response.sendRedirect(u.isAdmin() ? "admin.jsp" : "dashboard.jsp");
        return;
    }
    String error = (String) request.getAttribute("error");
    String success = (String) request.getAttribute("success");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Complaint System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="auth-page">
    <div class="auth-container">
        <div class="auth-left">
            <div class="auth-logo">
                <div class="auth-logo-icon">📋</div>
                <span>ComplaintMS</span>
            </div>
            <div class="auth-tagline">
                <h2>Your Voice Matters</h2>
                <p>Submit complaints and track their resolution in real-time. Transparent, efficient, and citizen-friendly.</p>
            </div>
            <ul class="auth-features">
                <li>Submit complaints easily</li>
                <li>Track status in real-time</li>
                <li>Get admin responses</li>
                <li>Unique complaint number</li>
            </ul>
        </div>
        <div class="auth-right">
            <h2 class="auth-form-title">Welcome Back</h2>
            <p class="auth-form-subtitle">Sign in to your account to continue</p>

            <% if (error != null) { %>
                <div class="alert alert-error">⚠️ <%= error %></div>
            <% } %>
            <% if (success != null) { %>
                <div class="alert alert-success">✅ <%= success %></div>
            <% } %>

            <form action="login" method="post">
                <div class="form-group">
                    <label class="form-label">Username <span>*</span></label>
                    <input type="text" name="username" class="form-control" placeholder="Enter your username" required>
                </div>
                <div class="form-group">
                    <label class="form-label">Password <span>*</span></label>
                    <input type="password" name="password" class="form-control" placeholder="Enter your password" required>
                </div>
                <button type="submit" class="btn btn-primary" style="width:100%; justify-content:center; padding:12px;">
                    🔐 Sign In
                </button>
            </form>

            <div class="auth-divider">or</div>

            <div class="auth-link">
                Don't have an account? <a href="register">Register here</a>
            </div>
            <div class="auth-link" style="margin-top:0.5rem;">
                <a href="index.jsp">← Back to Home</a>
            </div>

            <div class="alert alert-info" style="margin-top:1.5rem; font-size:0.82rem;">
                <div>
                    <strong>Demo Credentials:</strong><br>
                    Admin: admin / admin123<br>
                    User: testuser / user123
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
