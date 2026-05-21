package com.foodwastage.web;

import com.foodwastage.dao.DonationDAO;
import com.foodwastage.dao.RequestDAO;
import com.foodwastage.model.Donation;
import com.foodwastage.model.Request;
import com.foodwastage.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "AdminDashboardServlet", urlPatterns = "/admin")
public class AdminDashboardServlet extends HttpServlet {

    private final DonationDAO donationDAO = new DonationDAO();
    private final RequestDAO requestDAO = new RequestDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (!"ADMIN".equals(user.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        try {
            int totalDonations = donationDAO.countAll();
            int totalRequests = requestDAO.countAll();
            req.setAttribute("totalDonations", totalDonations);
            req.setAttribute("totalRequests", totalRequests);
            req.setAttribute("recentDonations", donationDAO.listRecent(10));
            req.setAttribute("recentRequests", requestDAO.listRecent(10));
            req.getRequestDispatcher("admin-dashboard.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Error loading admin dashboard", e);
        }
    }
}

