<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.foodwastage.model.User" %>
<%@ page import="java.util.List" %>
<%@ page import="com.foodwastage.model.Donation" %>
<%@ page import="com.foodwastage.model.Request" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    Integer totalDonations = (Integer) request.getAttribute("totalDonations");
    Integer totalRequests = (Integer) request.getAttribute("totalRequests");
    List<Donation> recentDonations = (List<Donation>) request.getAttribute("recentDonations");
    List<Request> recentRequests = (List<Request>) request.getAttribute("recentRequests");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;
            background-image: url('https://images.pexels.com/photos/1181675/pexels-photo-1181675.jpeg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
        }
        .backdrop {
            min-height: 100vh;
            background: rgba(0, 0, 0, 0.65);
        }
        .dashboard-card {
            background: rgba(255, 255, 255, 0.96);
            border-radius: 16px;
        }
        .navbar {
            backdrop-filter: blur(6px);
        }
    </style>
</head>
<body>
<div class="backdrop">
<nav class="navbar navbar-expand-lg navbar-dark bg-success bg-opacity-75">
    <div class="container">
        <a class="navbar-brand" href="#">Admin Dashboard</a>
        <div class="ms-auto">
            <span class="text-white me-3">Hi, <%= user.getName() %></span>
            <form class="d-inline" method="post" action="auth">
                <input type="hidden" name="action" value="logout">
                <button class="btn btn-outline-light btn-sm">Logout</button>
            </form>
        </div>
    </div>
</nav>

<div class="container py-4 text-white">
    <div class="row mb-4">
        <div class="col-md-6">
            <div class="card shadow mb-3 dashboard-card">
                <div class="card-body text-center">
                    <h5 class="text-muted">Total Donations</h5>
                    <h2 class="text-success"><%= totalDonations != null ? totalDonations : 0 %></h2>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card shadow mb-3 dashboard-card">
                <div class="card-body text-center">
                    <h5 class="text-muted">Total Pickup Requests</h5>
                    <h2 class="text-success"><%= totalRequests != null ? totalRequests : 0 %></h2>
                </div>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-md-6">
            <div class="card shadow mb-3 dashboard-card">
                <div class="card-body">
                    <h5 class="text-success">Recent Donations</h5>
                    <table class="table table-sm">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Food</th>
                            <th>Qty</th>
                            <th>Status</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            if (recentDonations != null) {
                                for (Donation d : recentDonations) {
                        %>
                        <tr>
                            <td><%= d.getId() %></td>
                            <td><%= d.getFoodType() %></td>
                            <td><%= d.getQuantity() %></td>
                            <td><span class="badge bg-secondary"><%= d.getStatus() %></span></td>
                        </tr>
                        <%
                                }
                            }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card shadow mb-3 dashboard-card">
                <div class="card-body">
                    <h5 class="text-success">Recent Pickup Requests</h5>
                    <table class="table table-sm">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>NGO ID</th>
                            <th>Donation ID</th>
                            <th>Status</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            if (recentRequests != null) {
                                for (Request r : recentRequests) {
                        %>
                        <tr>
                            <td><%= r.getId() %></td>
                            <td><%= r.getNgoId() %></td>
                            <td><%= r.getDonationId() %></td>
                            <td><span class="badge bg-secondary"><%= r.getStatus() %></span></td>
                        </tr>
                        <%
                                }
                            }
                        %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>

