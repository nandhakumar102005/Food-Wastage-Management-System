package com.foodwastage.web;

import com.foodwastage.dao.NotificationDAO;
import com.foodwastage.model.Notification;
import com.foodwastage.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "NotificationServlet", urlPatterns = "/notifications")
public class NotificationServlet extends HttpServlet {

    private final NotificationDAO notificationDAO = new NotificationDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }
        User user = (User) session.getAttribute("user");

        boolean ajax = "1".equals(req.getParameter("ajax"));
        try {
            List<Notification> notifications = notificationDAO.listUnreadByUser(user.getId());
            if (ajax) {
                resp.setContentType("application/json");
                PrintWriter out = resp.getWriter();
                out.print("[");
                for (int i = 0; i < notifications.size(); i++) {
                    Notification n = notifications.get(i);
                    out.print("{\"id\":" + n.getId() +
                            ",\"message\":\"" + escapeJson(n.getMessage()) + "\"}");
                    if (i < notifications.size() - 1) {
                        out.print(",");
                    }
                }
                out.print("]");
                out.flush();
            } else {
                req.setAttribute("notifications", notifications);
                req.getRequestDispatcher("notifications.jsp").forward(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException("Error loading notifications", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendError(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }
        User user = (User) session.getAttribute("user");
        String action = req.getParameter("action");
        if ("markAllRead".equals(action)) {
            try {
                notificationDAO.markAllReadByUser(user.getId());
                resp.setStatus(HttpServletResponse.SC_NO_CONTENT);
            } catch (SQLException e) {
                throw new ServletException("Error marking notifications read", e);
            }
        } else {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }

    private String escapeJson(String s) {
        return s.replace("\\", "\\\\").replace("\"", "\\\"");
    }
}

