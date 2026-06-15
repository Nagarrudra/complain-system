<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Redirect to dashboard if already logged in
    if (session.getAttribute("user") != null) {
        com.complaint.model.User u = (com.complaint.model.User) session.getAttribute("user");
        response.sendRedirect(u.isAdmin() ? "admin.jsp" : "dashboard.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Complaint Management System</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body { margin: 0; padding: 0; }
        .hero {
            min-height: 100vh;
            background: linear-gradient(135deg, #1a3a5c 0%, #2d5f8a 60%, #1a3a5c 100%);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            color: white;
            text-align: center;
            padding: 2rem;
        }
        .hero-icon {
            width: 80px; height: 80px;
            background: var(--accent);
            border-radius: 20px;
            display: flex; align-items: center; justify-content: center;
            font-size: 2.5rem;
            margin: 0 auto 1.5rem;
            box-shadow: 0 8px 24px rgba(232,76,61,0.4);
        }
        .hero h1 {
            font-family: 'Playfair Display', serif;
            font-size: 2.8rem;
            line-height: 1.2;
            margin-bottom: 1rem;
        }
        .hero p { font-size: 1.1rem; opacity: 0.85; max-width: 500px; margin: 0 auto 2.5rem; }
        .hero-btns { display: flex; gap: 1rem; justify-content: center; flex-wrap: wrap; }
        .hero-btn {
            padding: 14px 32px;
            border-radius: 10px;
            font-size: 1rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s;
            font-family: 'Outfit', sans-serif;
        }
        .hero-btn-primary { background: var(--accent); color: white; box-shadow: 0 4px 16px rgba(232,76,61,0.3); }
        .hero-btn-primary:hover { background: #ff6b5b; transform: translateY(-2px); }
        .hero-btn-outline { background: rgba(255,255,255,0.1); color: white; border: 2px solid rgba(255,255,255,0.4); backdrop-filter: blur(10px); }
        .hero-btn-outline:hover { background: rgba(255,255,255,0.2); transform: translateY(-2px); }
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 1.5rem;
            max-width: 900px;
            margin: 3rem auto 0;
            width: 100%;
        }
        .feature {
            background: rgba(255,255,255,0.08);
            border: 1px solid rgba(255,255,255,0.1);
            border-radius: 16px;
            padding: 1.5rem;
            text-align: center;
        }
        .feature-icon { font-size: 2rem; margin-bottom: 0.75rem; }
        .feature h3 { font-size: 0.95rem; font-weight: 600; margin-bottom: 0.4rem; }
        .feature p { font-size: 0.82rem; opacity: 0.7; }
    </style>
</head>
<body>
<div class="hero">
    <div class="hero-icon">📋</div>
    <h1>Online Complaint<br>Management System</h1>
    <p>Submit, track and resolve complaints efficiently. A transparent platform for citizens and administrators.</p>
    <div class="hero-btns">
        <a href="login.jsp" class="hero-btn hero-btn-primary">🔐 Login</a>
        <a href="register.jsp" class="hero-btn hero-btn-outline">📝 Register</a>
    </div>
    <div class="features">
        <div class="feature">
            <div class="feature-icon">⚡</div>
            <h3>Quick Submission</h3>
            <p>Submit complaints in seconds</p>
        </div>
        <div class="feature">
            <div class="feature-icon">🔍</div>
            <h3>Real-time Tracking</h3>
            <p>Track status anytime</p>
        </div>
        <div class="feature">
            <div class="feature-icon">🛡️</div>
            <h3>Secure & Reliable</h3>
            <p>Safe authentication system</p>
        </div>
        <div class="feature">
            <div class="feature-icon">📊</div>
            <h3>Admin Dashboard</h3>
            <p>Efficient complaint management</p>
        </div>
    </div>
</div>
</body>
</html>
