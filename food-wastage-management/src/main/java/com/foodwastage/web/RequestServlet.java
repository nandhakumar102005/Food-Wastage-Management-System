package com.foodwastage.web;

import com.foodwastage.dao.DonationDAO;
import com.foodwastage.dao.RequestDAO;
import com.foodwastage.dao.NotificationDAO;
import com.foodwastage.dao.UserDAO;
import com.foodwastage.model.Request;
import com.foodwastage.model.Donation;
import com.foodwastage.model.Notification;
import com.foodwastage.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;

@WebServlet(name = "RequestServlet", urlPatterns = "/requests")
public class RequestServlet extends HttpServlet {

    private final RequestDAO requestDAO = new RequestDAO();
    private final DonationDAO donationDAO = new DonationDAO();
    private final NotificationDAO notificationDAO = new NotificationDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (!"NGO".equals(user.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        int donationId = Integer.parseInt(req.getParameter("donationId"));

        Request request = new Request();
        request.setNgoId(user.getId());
        request.setDonationId(donationId);
        request.setStatus("REQUESTED");
        request.setCreatedAt(LocalDateTime.now());

        try {
            requestDAO.create(request);
            donationDAO.updateStatus(donationId, "REQUESTED");
            Donation donation = donationDAO.findById(donationId);
            if (donation != null) {
                // notify donor about pickup request
                Notification donorNotification = new Notification();
                donorNotification.setUserId(donation.getDonorId());
                donorNotification.setMessage("Your donation #" + donation.getId() + " has a new pickup request.");
                donorNotification.setCreatedAt(LocalDateTime.now());
                donorNotification.setRead(false);
                notificationDAO.create(donorNotification);

                // notify NGO as confirmation
                Notification ngoNotification = new Notification();
                ngoNotification.setUserId(user.getId());
                ngoNotification.setMessage("Pickup request submitted for donation #" + donation.getId() + ".");
                ngoNotification.setCreatedAt(LocalDateTime.now());
                ngoNotification.setRead(false);
                notificationDAO.create(ngoNotification);
            }
            resp.sendRedirect("donations");
        } catch (SQLException e) {
            throw new ServletException("Error creating request", e);
        }
    }
}

