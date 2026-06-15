<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.complaint.model.User, com.complaint.model.Complaint" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) { response.sendRedirect("login.jsp"); return; }
    Complaint c = (Complaint) request.getAttribute("complaint");
    if (c == null) { response.sendRedirect("dashboard.jsp"); return; }
    request.setAttribute("currentPage", "mycomplaints");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Complaint Detail - <%= c.getComplaintNo() %></title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<%@ include file="navbar.jsp" %>
<div class="main-container">
    <div class="page-header">
        <h1 class="page-title">Complaint Detail</h1>
        <p class="page-subtitle">
            <span class="complaint-no"><%= c.getComplaintNo() %></span> &nbsp;|&nbsp;
            <span class="badge <%= c.getStatusBadgeClass() %>"><%= c.getStatus().replace("_"," ") %></span>
        </p>
    </div>

    <div style="margin-bottom:1.5rem;">
        <a href="complaint?action=list" class="btn btn-outline btn-sm">← Back to My Complaints</a>
    </div>

    <div class="detail-grid">
        <!-- Left: Main Details -->
        <div>
            <div class="card" style="margin-bottom:1.5rem;">
                <div class="card-header"><span class="card-title">📋 Complaint Information</span></div>
                <div class="card-body">
                    <div style="display:grid; grid-template-columns:1fr 1fr; gap:1rem;">
                        <div class="detail-item">
                            <div class="detail-label">Complaint No.</div>
                            <div class="detail-value complaint-no"><%= c.getComplaintNo() %></div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-label">Category</div>
                            <div class="detail-value"><%= c.getCategory() %></div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-label">Priority</div>
                            <div class="detail-value"><span class="badge <%= c.getPriorityBadgeClass() %>"><%= c.getPriority() %></span></div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-label">Status</div>
                            <div class="detail-value"><span class="badge <%= c.getStatusBadgeClass() %>"><%= c.getStatus().replace("_"," ") %></span></div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-label">Submitted On</div>
                            <div class="detail-value"><%= c.getCreatedAt() %></div>
                        </div>
                        <div class="detail-item">
                            <div class="detail-label">Last Updated</div>
                            <div class="detail-value"><%= c.getUpdatedAt() %></div>
                        </div>
                    </div>
                    <div class="detail-item" style="margin-top:1rem;">
                        <div class="detail-label">Subject</div>
                        <div class="detail-value" style="font-weight:600;"><%= c.getSubject() %></div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Description</div>
                        <div class="detail-value" style="background:#f8f9fa; padding:1rem; border-radius:8px; line-height:1.6;"><%= c.getDescription() %></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right: Admin Response -->
        <div>
            <div class="card">
                <div class="card-header"><span class="card-title">💬 Admin Response</span></div>
                <div class="card-body">
                    <% if (c.getAdminRemarks() != null && !c.getAdminRemarks().isEmpty()) { %>
                        <div class="alert alert-info">
                            <div>
                                <strong>Admin Remarks:</strong><br>
                                <span style="margin-top:4px; display:block;"><%= c.getAdminRemarks() %></span>
                            </div>
                        </div>
                    <% } else { %>
                        <div class="empty-state" style="padding:2rem 1rem;">
                            <div class="empty-state-icon" style="font-size:2rem;">⏳</div>
                            <h3>Awaiting Response</h3>
                            <p>Admin will update this soon.</p>
                        </div>
                    <% } %>

                    <!-- Status Timeline -->
                    <div style="margin-top:1.5rem;">
                        <div class="detail-label" style="margin-bottom:0.75rem;">Status Timeline</div>
                        <div style="display:flex; flex-direction:column; gap:8px;">
                            <div style="display:flex; align-items:center; gap:10px; font-size:0.85rem;">
                                <span style="width:28px; height:28px; background:var(--success); border-radius:50%; display:flex; align-items:center; justify-content:center; color:white; font-size:0.7rem; flex-shrink:0;">✓</span>
                                <div><strong>Submitted</strong><br><span style="color:#6c757d; font-size:0.78rem;"><%= c.getCreatedAt().toString().substring(0,16) %></span></div>
                            </div>
                            <div style="width:1px; height:12px; background:#dee2e6; margin-left:14px;"></div>
                            <div style="display:flex; align-items:center; gap:10px; font-size:0.85rem;">
                                <span style="width:28px; height:28px; background:<%= "PENDING".equals(c.getStatus()) ? "#fef9e7; border:2px solid #f39c12" : "var(--success)" %>; border-radius:50%; display:flex; align-items:center; justify-content:center; color:<%= "PENDING".equals(c.getStatus()) ? "#b7770d" : "white" %>; font-size:0.7rem; flex-shrink:0;"><%= "PENDING".equals(c.getStatus()) ? "⏳" : "✓" %></span>
                                <div><strong>Under Review</strong></div>
                            </div>
                            <div style="width:1px; height:12px; background:#dee2e6; margin-left:14px;"></div>
                            <div style="display:flex; align-items:center; gap:10px; font-size:0.85rem;">
                                <span style="width:28px; height:28px; background:<%= "RESOLVED".equals(c.getStatus()) ? "var(--success)" : "#dee2e6" %>; border-radius:50%; display:flex; align-items:center; justify-content:center; color:<%= "RESOLVED".equals(c.getStatus()) ? "white" : "#adb5bd" %>; font-size:0.7rem; flex-shrink:0;"><%= "RESOLVED".equals(c.getStatus()) ? "✓" : "○" %></span>
                                <div><strong>Resolved</strong></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
