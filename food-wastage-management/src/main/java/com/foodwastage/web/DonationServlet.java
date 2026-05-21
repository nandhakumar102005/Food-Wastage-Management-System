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
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet(name = "DonationServlet", urlPatterns = "/donations")
public class DonationServlet extends HttpServlet {

    private final DonationDAO donationDAO = new DonationDAO();
    private final RequestDAO requestDAO = new RequestDAO();
    private final NotificationDAO notificationDAO = new NotificationDAO();
    private final UserDAO userDAO = new UserDAO();
    private final DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        User user = (User) session.getAttribute("user");
        if (!"DONOR".equals(user.getRole())) {
            resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        String foodType = req.getParameter("foodType");
        String quantity = req.getParameter("quantity");
        String expiryStr = req.getParameter("expiry"); // "2026-02-26T18:00"

        Donation donation = new Donation();
        donation.setDonorId(user.getId());
        donation.setFoodType(foodType);
        donation.setQuantity(quantity);
        donation.setExpiry(LocalDateTime.parse(expiryStr, formatter));
        donation.setStatus("AVAILABLE");
        donation.setCity(user.getCity());

        try {
            donationDAO.create(donation);
            // notify NGOs in same city about new donation
            userDAO.listNgosByCity(user.getCity()).forEach(ngo -> {
                Notification n = new Notification();
                n.setUserId(ngo.getId());
                n.setMessage("New donation available in your city: " + foodType + " (" + quantity + ")");
                n.setCreatedAt(LocalDateTime.now());
                n.setRead(false);
                try {
                    notificationDAO.create(n);
                } catch (Exception ignored) {
                }
            });
            resp.sendRedirect("donations");
        } catch (SQLException e) {
            throw new ServletException("Error creating donation", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }
        User user = (User) session.getAttribute("user");

        try {
            // Load unread notifications for the current user for the dashboards
            List<Notification> notifications = notificationDAO.listUnreadByUser(user.getId());
            req.setAttribute("notifications", notifications);

            if ("DONOR".equals(user.getRole())) {
                List<Donation> donations = donationDAO.listByDonor(user.getId());
                // For donor, we don't strictly need donor name on the donation object (since it's their own), 
                // but we will enrich it anyway for consistency.
                for (Donation d : donations) {
                    d.setDonorName(user.getName());
                    d.setDonorPhone(user.getPhone());
                }
                
                // Fetch requests for these donations to show to donor
                List<Request> requests = requestDAO.listByDonor(user.getId());
                // Enrich requests with NGO info and Donation Info
                for (Request r : requests) {
                    Donation d = donationDAO.findById(r.getDonationId());
                    if (d != null) {
                        r.setFoodType(d.getFoodType());
                        r.setDonorName(user.getName());
                        r.setDonorPhone(user.getPhone());
                        r.setDonorAddress(user.getAddress());
                    }
                    User ngo = userDAO.findById(r.getNgoId());
                    if (ngo != null) {
                        r.setNgoName(ngo.getName());
                        r.setNgoPhone(ngo.getPhone());
                        r.setNgoAddress(ngo.getAddress());
                    }
                }
                
                req.setAttribute("donations", donations);
                req.setAttribute("requests", requests);
                req.getRequestDispatcher("donor-dashboard.jsp").forward(req, resp);
            } else if ("NGO".equals(user.getRole())) {
                List<Donation> donations = donationDAO.listAvailableByCity(user.getCity());
                if (donations.isEmpty()) {
                    donations = donationDAO.listAvailableAll();
                }
                // Enrich donations with Donor info
                for (Donation d : donations) {
                    User donor = userDAO.findById(d.getDonorId());
                    if (donor != null) {
                        d.setDonorName(donor.getName());
                        d.setDonorPhone(donor.getPhone());
                        d.setDonorAddress(donor.getAddress());
                    }
                }

                List<Request> requests = requestDAO.listByNgo(user.getId());
                // Enrich requests with Donation and Donor info
                for (Request r : requests) {
                    Donation d = donationDAO.findById(r.getDonationId());
                    if (d != null) {
                        r.setFoodType(d.getFoodType());
                        User donor = userDAO.findById(d.getDonorId());
                        if (donor != null) {
                            r.setDonorName(donor.getName());
                            r.setDonorPhone(donor.getPhone());
                            r.setDonorAddress(donor.getAddress());
                        }
                    }
                    User ngo = userDAO.findById(r.getNgoId());
                    if (ngo != null) {
                         r.setNgoName(ngo.getName());
                         r.setNgoPhone(ngo.getPhone());
                         r.setNgoAddress(ngo.getAddress());
                    }
                }

                req.setAttribute("donations", donations);
                req.setAttribute("requests", requests);
                req.getRequestDispatcher("ngo-dashboard.jsp").forward(req, resp);
            } else {
                resp.sendError(HttpServletResponse.SC_FORBIDDEN);
            }
        } catch (SQLException e) {
            throw new ServletException("Error loading dashboard data", e);
        }
    }
}

