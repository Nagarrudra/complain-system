<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Complaint System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="auth-page">
    <div class="auth-container" style="max-width:860px;">
        <div class="auth-left">
            <div class="auth-logo">
                <div class="auth-logo-icon">📋</div>
                <span>ComplaintMS</span>
            </div>
            <div class="auth-tagline">
                <h2>Create Your Account</h2>
                <p>Join our platform and start raising complaints that will be heard and resolved promptly.</p>
            </div>
            <ul class="auth-features">
                <li>Free to register</li>
                <li>Track all your complaints</li>
                <li>Get instant complaint ID</li>
                <li>Admin updates in real-time</li>
            </ul>
        </div>
        <div class="auth-right" style="overflow-y:auto; max-height:600px;">
            <h2 class="auth-form-title">Create Account</h2>
            <p class="auth-form-subtitle">Fill in your details to get started</p>

            <% if (error != null) { %>
                <div class="alert alert-error">⚠️ <%= error %></div>
            <% } %>

            <form action="register" method="post">
                <div class="form-group">
                    <label class="form-label">Full Name <span>*</span></label>
                    <input type="text" name="fullName" class="form-control" placeholder="Your full name" required>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label">Username <span>*</span></label>
                        <input type="text" name="username" class="form-control" placeholder="Choose username" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Phone</label>
                        <input type="tel" name="phone" class="form-control" placeholder="Mobile number">
                    </div>
                </div>
                <div class="form-group">
                    <label class="form-label">Email Address <span>*</span></label>
                    <input type="email" name="email" class="form-control" placeholder="your@email.com" required>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label">Password <span>*</span></label>
                        <input type="password" name="password" class="form-control" placeholder="Min. 6 characters" required>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Confirm Password <span>*</span></label>
                        <input type="password" name="confirmPassword" class="form-control" placeholder="Repeat password" required>
                    </div>
                </div>
                <button type="submit" class="btn btn-accent" style="width:100%; justify-content:center; padding:12px;">
                    📝 Create Account
                </button>
            </form>

            <div class="auth-link" style="margin-top:1.25rem;">
                Already have an account? <a href="login">Sign in here</a>
            </div>
        </div>
    </div>
</div>
</body>
</html>
