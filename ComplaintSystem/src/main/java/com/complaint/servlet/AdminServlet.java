package com.complaint.servlet;

import com.complaint.dao.ComplaintDAO;
import com.complaint.dao.UserDAO;
import com.complaint.model.Complaint;
import com.complaint.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class AdminServlet extends HttpServlet {

    // Check admin access
    private boolean isAdmin(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return false;
        }
        User u = (User) session.getAttribute("user");
        if (!u.isAdmin()) {
            res.sendRedirect("dashboard.jsp");
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!isAdmin(req, res)) return;

        String action = req.getParameter("action");
        ComplaintDAO dao = new ComplaintDAO();

        if ("view".equals(action)) {
            // View single complaint detail (admin)
            int id = Integer.parseInt(req.getParameter("id"));
            Complaint c = dao.getComplaintById(id);
            req.setAttribute("complaint", c);
            req.getRequestDispatcher("admin-complaint-detail.jsp").forward(req, res);

        } else if ("filter".equals(action)) {
            // Filter by status
            String status = req.getParameter("status");
            List<Complaint> complaints = dao.getComplaintsByStatus(status);
            req.setAttribute("complaints", complaints);
            req.setAttribute("filterStatus", status);
            req.getRequestDispatcher("admin-complaints.jsp").forward(req, res);

        } else {
            // Default: show all complaints
            List<Complaint> complaints = dao.getAllComplaints();
            req.setAttribute("complaints", complaints);

            // Dashboard stats
            req.setAttribute("totalComplaints", dao.countByStatus("ALL"));
            req.setAttribute("pendingCount", dao.countByStatus("PENDING"));
            req.setAttribute("progressCount", dao.countByStatus("IN_PROGRESS"));
            req.setAttribute("resolvedCount", dao.countByStatus("RESOLVED"));
            req.setAttribute("rejectedCount", dao.countByStatus("REJECTED"));
            req.setAttribute("totalUsers", new UserDAO().getTotalUsers());

            req.getRequestDispatcher("admin.jsp").forward(req, res);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        if (!isAdmin(req, res)) return;

        String action = req.getParameter("action");
        ComplaintDAO dao = new ComplaintDAO();

        if ("updateStatus".equals(action)) {
            int id = Integer.parseInt(req.getParameter("complaintId"));
            String status = req.getParameter("status");
            String remarks = req.getParameter("remarks");

            boolean success = dao.updateComplaintStatus(id, status, remarks);

            if (success) {
                req.setAttribute("success", "Complaint status updated successfully!");
            } else {
                req.setAttribute("error", "Failed to update status.");
            }

            // Reload complaint detail
            Complaint c = dao.getComplaintById(id);
            req.setAttribute("complaint", c);
            req.getRequestDispatcher("admin-complaint-detail.jsp").forward(req, res);
        }
    }
}
