package com.user;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.util.ArrayList;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ComplaintServlet", urlPatterns = {"/complaints", "/dashboard", "/tickets", "/submit"})
public class ComplaintServlet extends HttpServlet {

    private final ComplaintDao dao = new ComplaintDao();

    private boolean requireLogin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        if (req.getSession(false) == null || req.getSession(false).getAttribute("user") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return true;
        }
        return false;
    }

    /** Loads all statistics data into request attributes */
    private void loadStatsAndComplaints(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        String userRole = (String) session.getAttribute("userRole");
        Integer userId = (Integer) session.getAttribute("userId");

        List<Complaint> complaints;
        if ("Admin".equals(userRole)) {
            complaints = dao.getAllComplaints();
        } else {
            complaints = dao.getComplaintsByUserId(userId != null ? userId : -1);
        }

        long open = complaints.stream().filter(c -> "Open".equalsIgnoreCase(c.getStatus())).count();
        long inProgress = complaints.stream().filter(c -> "In Progress".equalsIgnoreCase(c.getStatus())).count();
        long closed = complaints.stream().filter(c -> "Closed".equalsIgnoreCase(c.getStatus())).count();

        // Trend data for last 7 days
        LocalDate today = LocalDate.now();
        Map<LocalDate, Long> dailyCount = new LinkedHashMap<>();
        for (int i = 6; i >= 0; i--) {
            dailyCount.put(today.minusDays(i), 0L);
        }
        for (Complaint c : complaints) {
            if (c.getCreatedAt() != null) {
                LocalDate date = c.getCreatedAt().toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
                if (dailyCount.containsKey(date)) {
                    dailyCount.put(date, dailyCount.get(date) + 1);
                }
            }
        }
        String dailyLabelsJson = dailyCount.keySet().stream()
                .map(d -> "\"" + d.toString() + "\"")
                .collect(Collectors.joining(",", "[", "]"));
        String dailyValuesJson = dailyCount.values().stream()
                .map(String::valueOf)
                .collect(Collectors.joining(",", "[", "]"));

        req.setAttribute("complaints", complaints);
        req.setAttribute("totalComplaints", complaints.size());
        req.setAttribute("openComplaints", open);
        req.setAttribute("inProgressComplaints", inProgress);
        req.setAttribute("closedComplaints", closed);
        req.setAttribute("dailyLabelsJson", dailyLabelsJson);
        req.setAttribute("dailyValuesJson", dailyValuesJson);
    }

    /** Loads flash messages from session into request */
    private void loadFlash(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return;
        String flash = (String) session.getAttribute("flashMessage");
        if (flash != null) {
            req.setAttribute("flashMessage", flash);
            session.removeAttribute("flashMessage");
        }
        @SuppressWarnings("unchecked")
        List<String> notifications = (List<String>) session.getAttribute("notifications");
        if (notifications != null) {
            req.setAttribute("notifications", notifications);
            session.removeAttribute("notifications");
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (requireLogin(req, resp)) return;

        String path = req.getServletPath();
        HttpSession session = req.getSession(false);
        String userRole = (String) session.getAttribute("userRole");

        switch (path) {
            case "/dashboard":
                loadStatsAndComplaints(req);
                loadFlash(req);
                req.getRequestDispatcher("/dashboard.jsp").forward(req, resp);
                break;

            case "/tickets":
                String action = req.getParameter("action");
                if ("updateStatus".equals(action)) {
                    if (!"Admin".equals(userRole)) {
                        session.setAttribute("flashMessage", "Unauthorized: Only Admins can update status.");
                        resp.sendRedirect(req.getContextPath() + "/tickets");
                        return;
                    }
                    String idStr = req.getParameter("id");
                    String status = req.getParameter("status");
                    if (idStr != null && status != null) {
                        try {
                            int id = Integer.parseInt(idStr);
                            dao.updateComplaintStatus(id, status);
                            if ("Closed".equalsIgnoreCase(status)) {
                                @SuppressWarnings("unchecked")
                                List<String> notifs = (List<String>) session.getAttribute("notifications");
                                if (notifs == null) notifs = new ArrayList<>();
                                notifs.add("Complaint #" + id + " is resolved. Great job!");
                                session.setAttribute("notifications", notifs);
                                session.setAttribute("flashMessage", "Complaint #" + id + " has been marked as Closed.");
                            } else {
                                session.setAttribute("flashMessage", "Complaint status updated to " + status + ".");
                            }
                            // Email notification
                            Complaint updated = dao.getComplaintById(id);
                            if (updated != null && updated.getEmail() != null && !updated.getEmail().isEmpty()) {
                                final String e = updated.getEmail();
                                final String u = updated.getUserName();
                                final String s = updated.getSubject();
                                new Thread(() -> EmailService.sendStatusUpdate(e, u, s, status)).start();
                            }
                        } catch (NumberFormatException ex) {
                            session.setAttribute("flashMessage", "Error: Invalid complaint ID.");
                        }
                    }
                    resp.sendRedirect(req.getContextPath() + "/tickets");
                    return;
                }
                loadStatsAndComplaints(req);
                loadFlash(req);
                req.getRequestDispatcher("/tickets.jsp").forward(req, resp);
                break;

            case "/submit":
                loadFlash(req);
                req.getRequestDispatcher("/submit.jsp").forward(req, resp);
                break;

            default:
                resp.sendRedirect(req.getContextPath() + "/dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (requireLogin(req, resp)) return;
        HttpSession session = req.getSession(true);
        req.setCharacterEncoding("UTF-8");

        String path = req.getServletPath();
        if ("/submit".equals(path)) {
            String userName = req.getParameter("userName");
            String email = req.getParameter("email");
            String subject = req.getParameter("subject");
            String description = req.getParameter("description");
            Integer userId = (Integer) session.getAttribute("userId");

            if (userName == null || userName.trim().isEmpty() ||
                subject == null || subject.trim().isEmpty() ||
                description == null || description.trim().isEmpty()) {
                session.setAttribute("flashMessage", "ValidationError: Name, Subject, and Description are required.");
                resp.sendRedirect(req.getContextPath() + "/submit");
                return;
            }
            if (email != null && !email.trim().isEmpty()) {
                if (!email.trim().matches("^[A-Za-z0-9+_.-]+@(.+)$")) {
                    session.setAttribute("flashMessage", "ValidationError: Please provide a valid email address.");
                    resp.sendRedirect(req.getContextPath() + "/submit");
                    return;
                }
            }
            Complaint complaint = new Complaint(userName.trim(), email == null ? "" : email.trim(), subject.trim(), description.trim());
            if (userId != null) {
                complaint.setUserId(userId);
            }
            dao.insertComplaint(complaint);
            // Async email
            final String finalEmail = email, finalName = userName, finalSubject = subject;
            new Thread(() -> EmailService.sendNewTicketConfirmation(finalEmail, finalName, finalSubject)).start();
            session.setAttribute("flashMessage", "Ticket submitted successfully!");
            resp.sendRedirect(req.getContextPath() + "/tickets");
        } else {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
        }
    }
}
