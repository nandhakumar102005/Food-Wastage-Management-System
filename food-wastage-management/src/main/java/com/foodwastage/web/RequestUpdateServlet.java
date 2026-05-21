package com.foodwastage.web;

import com.foodwastage.dao.DonationDAO;
import com.foodwastage.dao.RequestDAO;
import com.foodwastage.dao.NotificationDAO;
import com.foodwastage.dao.UserDAO;
import com.foodwastage.model.Donation;
import com.foodwastage.model.Notification;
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
import java.time.LocalDateTime;

@WebServlet(name = "RequestUpdateServlet", urlPatterns = "/update-request")
public class RequestUpdateServlet extends HttpServlet {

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

        String action = req.getParameter("action"); // APPROVE, REJECT, PICKED_UP
        if (action == null || action.isEmpty()) {
            resp.sendRedirect("donations");
            return;
        }

        try {
            int requestId = Integer.parseInt(req.getParameter("requestId"));
            Request requestObj = requestDAO.findById(requestId);
            if (requestObj == null) {
                resp.sendRedirect("donations");
                return;
            }

            Donation donation = donationDAO.findById(requestObj.getDonationId());
            if (donation == null) return;

            if ("DONOR".equals(user.getRole()) && donation.getDonorId() == user.getId()) {
                if ("APPROVE".equals(action)) {
                    requestDAO.updateStatus(requestId, "APPROVED");
                    
                    // Notify NGO
                    Notification n = new Notification();
                    n.setUserId(requestObj.getNgoId());
                    n.setMessage("Your pickup request for donation #" + donation.getId() + " was APPROVED.");
                    n.setCreatedAt(LocalDateTime.now());
                    n.setRead(false);
                    notificationDAO.create(n);
                    
                } else if ("REJECT".equals(action)) {
                    requestDAO.updateStatus(requestId, "REJECTED");
                    donationDAO.updateStatus(donation.getId(), "AVAILABLE");
                    
                    // Notify NGO
                    Notification n = new Notification();
                    n.setUserId(requestObj.getNgoId());
                    n.setMessage("Your pickup request for donation #" + donation.getId() + " was REJECTED.");
                    n.setCreatedAt(LocalDateTime.now());
                    n.setRead(false);
                    notificationDAO.create(n);
                } else if ("DONATED".equals(action) && "APPROVED".equals(requestObj.getStatus())) {
                    requestDAO.updateStatus(requestId, "COMPLETED");
                    donationDAO.updateStatus(donation.getId(), "PICKED_UP");

                    // Notify NGO
                    Notification n = new Notification();
                    n.setUserId(requestObj.getNgoId());
                    n.setMessage("The donor has marked donation #" + donation.getId() + " as successfully collected.");
                    n.setCreatedAt(LocalDateTime.now());
                    n.setRead(false);
                    notificationDAO.create(n);
                }
            } else if ("NGO".equals(user.getRole()) && requestObj.getNgoId() == user.getId()) {
                if ("PICKED_UP".equals(action) && "APPROVED".equals(requestObj.getStatus())) {
                    requestDAO.updateStatus(requestId, "COMPLETED");
                    donationDAO.updateStatus(donation.getId(), "PICKED_UP");
                    
                    // Notify Donor
                    Notification n = new Notification();
                    n.setUserId(donation.getDonorId());
                    n.setMessage("Your donation #" + donation.getId() + " was successfully PICKED UP.");
                    n.setCreatedAt(LocalDateTime.now());
                    n.setRead(false);
                    notificationDAO.create(n);
                }
            }
            resp.sendRedirect("donations");
        } catch (SQLException | NumberFormatException e) {
            throw new ServletException("Error updating request", e);
        }
    }
}
