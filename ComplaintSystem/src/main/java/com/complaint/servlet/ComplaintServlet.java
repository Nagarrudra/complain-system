package com.complaint.servlet;

import com.complaint.dao.ComplaintDAO;
import com.complaint.model.Complaint;
import com.complaint.model.User;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class ComplaintServlet extends HttpServlet {

    // GET: show complaint list or single complaint detail
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");

        if ("view".equals(action)) {
            // View single complaint detail
            int id = Integer.parseInt(req.getParameter("id"));
            ComplaintDAO dao = new ComplaintDAO();
            Complaint c = dao.getComplaintById(id);
            if (c != null && (c.getUserId() == user.getId() || user.isAdmin())) {
                req.setAttribute("complaint", c);
                req.getRequestDispatcher("complaint-detail.jsp").forward(req, res);
            } else {
                res.sendRedirect("dashboard.jsp");
            }
        } else {
            // List complaints for user
            ComplaintDAO dao = new ComplaintDAO();
            req.setAttribute("complaints", dao.getComplaintsByUser(user.getId()));
            req.getRequestDispatcher("my-complaints.jsp").forward(req, res);
        }
    }

    // POST: submit new complaint
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String category = req.getParameter("category");
        String subject = req.getParameter("subject").trim();
        String description = req.getParameter("description").trim();
        String priority = req.getParameter("priority");

        if (subject.isEmpty() || description.isEmpty() || category == null) {
            req.setAttribute("error", "All fields are required.");
            req.getRequestDispatcher("submit-complaint.jsp").forward(req, res);
            return;
        }

        Complaint c = new Complaint();
        c.setUserId(user.getId());
        c.setCategory(category);
        c.setSubject(subject);
        c.setDescription(description);
        c.setPriority(priority != null ? priority : "MEDIUM");

        ComplaintDAO dao = new ComplaintDAO();
        boolean success = dao.submitComplaint(c);

        if (success) {
            req.setAttribute("success", "Complaint submitted successfully! Complaint No: " + c.getComplaintNo());
            req.getRequestDispatcher("dashboard.jsp").forward(req, res);
        } else {
            req.setAttribute("error", "Failed to submit complaint. Please try again.");
            req.getRequestDispatcher("submit-complaint.jsp").forward(req, res);
        }
    }
}
