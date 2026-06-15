<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.complaint.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    if (user.isAdmin()) { response.sendRedirect("admin.jsp"); return; }
    String error = (String) request.getAttribute("error");
    request.setAttribute("currentPage", "submit");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Submit Complaint - Complaint System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="main-container">
    <div class="page-header">
        <h1 class="page-title">Submit New Complaint</h1>
        <p class="page-subtitle">Describe your issue and we'll look into it promptly</p>
    </div>

    <% if (error != null) { %>
        <div class="alert alert-error">⚠️ <%= error %></div>
    <% } %>

    <div class="card" style="max-width: 700px;">
        <div class="card-header">
            <span class="card-title">📝 Complaint Form</span>
        </div>
        <div class="card-body">
            <form action="complaint" method="post">
                <div class="form-row">
                    <div class="form-group">
                        <label class="form-label">Category <span>*</span></label>
                        <select name="category" class="form-control" required>
                            <option value="">-- Select Category --</option>
                            <option value="Road">🛣️ Road / Infrastructure</option>
                            <option value="Water">💧 Water Supply</option>
                            <option value="Electricity">⚡ Electricity</option>
                            <option value="Sanitation">🗑️ Sanitation / Garbage</option>
                            <option value="Street Light">💡 Street Light</option>
                            <option value="Noise">🔊 Noise Pollution</option>
                            <option value="Other">📌 Other</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Priority <span>*</span></label>
                        <select name="priority" class="form-control" required>
                            <option value="MEDIUM">⚡ Medium</option>
                            <option value="HIGH">🔴 High</option>
                            <option value="LOW">🟢 Low</option>
                        </select>
                    </div>
                </div>
                <div class="form-group">
                    <label class="form-label">Subject / Title <span>*</span></label>
                    <input type="text" name="subject" class="form-control" placeholder="Brief title of your complaint (e.g. Pothole on MG Road near bus stop)" required maxlength="200">
                </div>
                <div class="form-group">
                    <label class="form-label">Detailed Description <span>*</span></label>
                    <textarea name="description" class="form-control" rows="6"
                        placeholder="Provide full details: Location, since when, how it's affecting you, etc." required></textarea>
                </div>
                <div style="display:flex; gap:1rem; flex-wrap:wrap;">
                    <button type="submit" class="btn btn-accent">📤 Submit Complaint</button>
                    <a href="dashboard.jsp" class="btn btn-outline">← Cancel</a>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>
