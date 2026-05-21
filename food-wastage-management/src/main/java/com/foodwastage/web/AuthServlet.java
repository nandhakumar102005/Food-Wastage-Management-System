package com.foodwastage.web;

import com.foodwastage.dao.UserDAO;
import com.foodwastage.model.User;
import com.foodwastage.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "AuthServlet", urlPatterns = "/auth")
public class AuthServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("register".equals(action)) {
            handleRegister(req, resp);
        } else if ("login".equals(action)) {
            handleLogin(req, resp);
        } else if ("logout".equals(action)) {
            HttpSession session = req.getSession(false);
            if (session != null) {
                session.invalidate();
            }
            resp.sendRedirect("index.jsp");
        } else {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action");
        }
    }

    private void handleRegister(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String role = req.getParameter("role");
        String address = req.getParameter("address");
        String city = req.getParameter("city");
        String phone = req.getParameter("phone");

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPasswordHash(PasswordUtil.hashPassword(password));
        user.setRole(role);
        user.setAddress(address);
        user.setCity(city);
        user.setPhone(phone);

        try {
            userDAO.create(user);
            req.setAttribute("message", "Registration successful. Please log in.");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
        } catch (SQLException e) {
            throw new ServletException("Error registering user", e);
        }
    }

    private void handleLogin(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String passwordHash = PasswordUtil.hashPassword(password);

        try {
            User user = userDAO.findByEmailAndPassword(email, passwordHash);
            if (user == null) {
                req.setAttribute("error", "Invalid credentials");
                req.getRequestDispatcher("login.jsp").forward(req, resp);
                return;
            }

            HttpSession session = req.getSession(true);
            session.setAttribute("user", user);

            switch (user.getRole()) {
                case "DONOR":
                case "NGO":
                    resp.sendRedirect("donations");
                    break;
                case "ADMIN":
                    resp.sendRedirect("admin");
                    break;
                default:
                    resp.sendRedirect("index.jsp");
            }
        } catch (SQLException e) {
            throw new ServletException("Error logging in", e);
        }
    }
}

