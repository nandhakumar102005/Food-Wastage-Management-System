<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.foodwastage.model.Donation" %>
            <%@ page import="com.foodwastage.model.Request" %>
                <%@ page import="com.foodwastage.model.Notification" %>
                    <%@ page import="com.foodwastage.model.User" %>
                        <% User user=(User) session.getAttribute("user"); if (user==null ||
                            !"NGO".equals(user.getRole())) { response.sendRedirect("login.jsp"); return; }
                            List<Donation> donations = (List<Donation>) request.getAttribute("donations");
                                List<Request> requests = (List<Request>) request.getAttribute("requests");
                                        List<Notification> notifications = (List<Notification>)
                                                request.getAttribute("notifications");
                                                %>
                                                <!DOCTYPE html>
                                                <html lang="en">

                                                <head>
                                                    <meta charset="UTF-8">
                                                    <title>NGO Dashboard - FoodWastage</title>
                                                    <meta name="viewport" content="width=device-width, initial-scale=1">
                                                    <link
                                                        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                                                        rel="stylesheet">
                                                    <link
                                                        href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap"
                                                        rel="stylesheet">
                                                    <link rel="stylesheet"
                                                        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                                                    <style>
                                                        :root {
                                                            --primary: #f59e0b;
                                                            --primary-light: #fbbf24;
                                                            --primary-dark: #cc6a02;
                                                            --secondary: #6366f1;
                                                            --glass-bg: rgba(255, 255, 255, 0.7);
                                                            --glass-border: rgba(255, 255, 255, 0.2);
                                                            --text-main: #1f2937;
                                                            --text-muted: #6b7280;
                                                        }

                                                        body {
                                                            font-family: 'Outfit', sans-serif;
                                                            min-height: 100vh;
                                                            background: radial-gradient(circle at top right, #fffbeb, #fef3c7, #fffbeb);
                                                            color: var(--text-main);
                                                            margin: 0;
                                                            padding: 0;
                                                        }

                                                        .backdrop {
                                                            min-height: 100vh;
                                                            background: url('https://www.transparenttextures.com/patterns/cubes.png');
                                                            padding-bottom: 3rem;
                                                        }

                                                        .navbar-glass {
                                                            background: rgba(245, 158, 11, 0.85);
                                                            backdrop-filter: blur(20px);
                                                            border-bottom: 1px solid var(--glass-border);
                                                            padding: 1rem 0;
                                                        }

                                                        .glass-card {
                                                            background: var(--glass-bg);
                                                            backdrop-filter: blur(12px);
                                                            border: 1px solid var(--glass-border);
                                                            border-radius: 28px;
                                                            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.05);
                                                            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
                                                            margin-bottom: 30px;
                                                            overflow: hidden;
                                                            animation: fadeIn 0.6s ease-out forwards;
                                                        }

                                                        .card-header-custom {
                                                            padding: 1.5rem;
                                                            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
                                                            background: rgba(245, 158, 11, 0.03);
                                                        }

                                                        .card-header-custom h3,
                                                        .card-header-custom h4 {
                                                            margin: 0;
                                                            font-weight: 700;
                                                            background: linear-gradient(135deg, var(--primary-dark), var(--secondary));
                                                            -webkit-background-clip: text;
                                                            -webkit-text-fill-color: transparent;
                                                        }

                                                        .btn-custom {
                                                            background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
                                                            border: none;
                                                            border-radius: 14px;
                                                            padding: 0.8rem 1.8rem;
                                                            color: white;
                                                            font-weight: 700;
                                                            box-shadow: 0 10px 20px rgba(245, 158, 11, 0.2);
                                                            transition: all 0.3s ease;
                                                        }

                                                        .btn-custom:hover {
                                                            transform: scale(1.02);
                                                            box-shadow: 0 15px 30px rgba(245, 158, 11, 0.3);
                                                            color: white;
                                                        }

                                                        .table thead th {
                                                            background: rgba(245, 158, 11, 0.05);
                                                            color: var(--primary-dark);
                                                            border: none;
                                                            padding: 1.2rem;
                                                            font-weight: 700;
                                                            text-transform: uppercase;
                                                            font-size: 0.75rem;
                                                            letter-spacing: 0.05em;
                                                        }

                                                        .status-badge {
                                                            padding: 0.6rem 1.2rem;
                                                            border-radius: 12px;
                                                            font-weight: 700;
                                                            font-size: 0.75rem;
                                                            display: inline-block;
                                                            text-transform: uppercase;
                                                        }

                                                        .status-REJECTED {
                                                            background: #fee2e2;
                                                            color: #ef4444;
                                                        }

                                                        .status-COMPLETED {
                                                            background: #d1fae5;
                                                            color: #10b981;
                                                        }

                                                        .status-APPROVED {
                                                            background: #dbeafe;
                                                            color: #3b82f6;
                                                        }

                                                        .status-REQUESTED {
                                                            background: #fef3c7;
                                                            color: #d97706;
                                                        }

                                                        .profile-img {
                                                            width: 120px;
                                                            height: 120px;
                                                            border-radius: 35px;
                                                            object-fit: cover;
                                                            border: 5px solid white;
                                                            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
                                                        }

                                                        @keyframes fadeIn {
                                                            from {
                                                                opacity: 0;
                                                                transform: translateY(20px);
                                                            }

                                                            to {
                                                                opacity: 1;
                                                                transform: translateY(0);
                                                            }
                                                        }
                                                    </style>
                                                </head>

                                                <body>
                                                    <div class="backdrop">
                                                        <nav class="navbar navbar-expand-lg navbar-dark navbar-glass">
                                                            <div class="container">
                                                                <a class="navbar-brand fw-bold" href="#"><i
                                                                        class="fas fa-hand-holding-heart me-2"></i>FoodWastage
                                                                    NGO</a>
                                                                <div class="ms-auto d-flex align-items-center">
                                                                    <span class="text-white me-4 fw-600"><i
                                                                            class="fas fa-user-circle me-2"></i>
                                                                        <%= user.getName() %>
                                                                    </span>
                                                                    <form method="post" action="auth" class="m-0">
                                                                        <input type="hidden" name="action"
                                                                            value="logout">
                                                                        <button
                                                                            class="btn btn-outline-light btn-sm rounded-pill px-4 fw-bold">Logout</button>
                                                                    </form>
                                                                </div>
                                                            </div>
                                                        </nav>

                                                        <div class="container mt-5">
                                                            <div class="row">
                                                                <div class="col-lg-8">
                                                                    <!-- Browse Donations -->
                                                                    <div class="glass-card mb-4">
                                                                        <div class="card-header-custom">
                                                                            <h3><i class="fas fa-search me-2"></i>Browse
                                                                                New Donations</h3>
                                                                        </div>
                                                                        <div class="card-body p-0">
                                                                            <% if (donations !=null &&
                                                                                !donations.isEmpty()) { %>
                                                                                <div class="table-responsive">
                                                                                    <table
                                                                                        class="table table-hover align-middle m-0">
                                                                                        <thead>
                                                                                            <tr>
                                                                                                <th>Food & Donor Details
                                                                                                </th>
                                                                                                <th>Quantity</th>
                                                                                                <th>Action</th>
                                                                                            </tr>
                                                                                        </thead>
                                                                                        <tbody>
                                                                                            <% for (Donation d :
                                                                                                donations) { %>
                                                                                                <tr>
                                                                                                    <td>
                                                                                                        <div
                                                                                                            class="fw-bold fs-5 text-warning mb-2">
                                                                                                            <%= d.getFoodType()
                                                                                                                %>
                                                                                                        </div>
                                                                                                        <div
                                                                                                            class="p-3 bg-light rounded-4 border border-white">
                                                                                                            <div
                                                                                                                class="mb-2">
                                                                                                                <span
                                                                                                                    class="badge bg-white text-dark shadow-sm px-3 py-2 rounded-pill">
                                                                                                                    <i
                                                                                                                        class="fas fa-user me-2 text-warning"></i>
                                                                                                                    <%= d.getDonorName()
                                                                                                                        %>
                                                                                                                </span>
                                                                                                            </div>
                                                                                                            <div
                                                                                                                class="small text-muted mb-1">
                                                                                                                <i
                                                                                                                    class="fas fa-phone-alt me-2"></i>
                                                                                                                <%= d.getDonorPhone()
                                                                                                                    %>
                                                                                                            </div>
                                                                                                            <div
                                                                                                                class="small text-muted mb-2">
                                                                                                                <i
                                                                                                                    class="fas fa-map-marker-alt me-2"></i>
                                                                                                                <%= d.getDonorAddress()
                                                                                                                    %>
                                                                                                            </div>
                                                                                                            <div
                                                                                                                class="small fw-500 text-danger bg-danger bg-opacity-10 px-2 py-1 rounded d-inline-block">
                                                                                                                <i
                                                                                                                    class="fas fa-clock me-1"></i>
                                                                                                                Expire:
                                                                                                                <%= (d.getExpiry() != null ? d.getExpiry().format(java.time.format.DateTimeFormatter.ofPattern("MMM dd, yyyy HH:mm")) : "N/A") %>
                                                                                                            </div>
                                                                                                        </div>
                                                                                                    </td>
                                                                                                    <td><span
                                                                                                            class="badge bg-warning bg-opacity-10 text-dark px-3 py-2 rounded-pill fw-bold">
                                                                                                            <%= d.getQuantity()
                                                                                                                %>
                                                                                                        </span></td>
                                                                                                    <td>
                                                                                                        <form
                                                                                                            method="post"
                                                                                                            action="requests"
                                                                                                            class="m-0">
                                                                                                            <input
                                                                                                                type="hidden"
                                                                                                                name="donationId"
                                                                                                                value="<%= d.getId() %>">
                                                                                                            <button
                                                                                                                type="submit"
                                                                                                                class="btn btn-custom btn-sm w-100 shadow-sm">Request
                                                                                                                Pickup</button>
                                                                                                        </form>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <% } %>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </div>
                                                                                <% } else { %>
                                                                                    <div
                                                                                        class="p-5 text-center text-muted">
                                                                                        <div class="mb-3"><i
                                                                                                class="fas fa-box-open fa-3x opacity-25"></i>
                                                                                        </div>
                                                                                        <h5>No available donations at
                                                                                            the moment</h5>
                                                                                        <p>Check back later for surplus
                                                                                            food in your area.</p>
                                                                                    </div>
                                                                                    <% } %>
                                                                        </div>
                                                                    </div>

                                                                    <!-- Pickup History -->
                                                                    <div class="glass-card">
                                                                        <div
                                                                            class="card-header-custom d-flex justify-content-between align-items-center">
                                                                            <h4><i
                                                                                    class="fas fa-history me-2"></i>Pickup
                                                                                History</h4>
                                                                            <span
                                                                                class="small text-muted fw-bold">Manage
                                                                                active pickups</span>
                                                                        </div>
                                                                        <div class="card-body p-0">
                                                                            <% if (requests !=null &&
                                                                                !requests.isEmpty()) { %>
                                                                                <div class="table-responsive">
                                                                                    <table
                                                                                        class="table table-hover align-middle m-0">
                                                                                        <thead>
                                                                                            <tr>
                                                                                                <th>Donated Item & Donor
                                                                                                    Info</th>
                                                                                                <th>Status & Actions
                                                                                                </th>
                                                                                            </tr>
                                                                                        </thead>
                                                                                        <tbody>
                                                                                            <% for (Request r :
                                                                                                requests) { %>
                                                                                                <tr>
                                                                                                    <td>
                                                                                                        <div
                                                                                                            class="fw-bold text-dark mb-2">
                                                                                                            <%= r.getFoodType()
                                                                                                                %>
                                                                                                        </div>
                                                                                                        <div
                                                                                                            class="small text-muted">
                                                                                                            <div
                                                                                                                class="mb-1">
                                                                                                                <i
                                                                                                                    class="fas fa-user me-2 text-warning"></i>Donor:
                                                                                                                <%= r.getDonorName()
                                                                                                                    %>
                                                                                                            </div>
                                                                                                            <div
                                                                                                                class="mb-1">
                                                                                                                <i
                                                                                                                    class="fas fa-phone-alt me-2 text-warning"></i>
                                                                                                                <%= r.getDonorPhone()
                                                                                                                    %>
                                                                                                            </div>
                                                                                                            <div
                                                                                                                class="mb-1">
                                                                                                                <i
                                                                                                                    class="fas fa-map-marker-alt me-2 text-warning"></i>
                                                                                                                <%= r.getDonorAddress()
                                                                                                                    %>
                                                                                                            </div>
                                                                                                        </div>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <div
                                                                                                            class="d-flex align-items-center gap-3">
                                                                                                            <span
                                                                                                                class="status-badge status-<%= r.getStatus() %> shadow-sm">
                                                                                                                <%= r.getStatus()
                                                                                                                    %>
                                                                                                            </span>
                                                                                                            <% if
                                                                                                                ("APPROVED".equals(r.getStatus()))
                                                                                                                { %>
                                                                                                                <form
                                                                                                                    method="post"
                                                                                                                    action="update-request"
                                                                                                                    class="m-0">
                                                                                                                    <input
                                                                                                                        type="hidden"
                                                                                                                        name="requestId"
                                                                                                                        value="<%= r.getId() %>">
                                                                                                                    <input
                                                                                                                        type="hidden"
                                                                                                                        name="action"
                                                                                                                        value="PICKED_UP">
                                                                                                                    <button
                                                                                                                        type="submit"
                                                                                                                        class="btn btn-success btn-sm rounded-pill px-3 fw-bold shadow-sm">
                                                                                                                        <i
                                                                                                                            class="fas fa-check-circle me-1"></i>
                                                                                                                        Mark
                                                                                                                        as
                                                                                                                        Completed
                                                                                                                    </button>
                                                                                                                </form>
                                                                                                                <% } %>
                                                                                                        </div>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <% } %>
                                                                                        </tbody>
                                                                                    </table>
                                                                                </div>
                                                                                <% } else { %>
                                                                                    <div
                                                                                        class="p-4 text-center text-muted">
                                                                                        You haven't requested any
                                                                                        pickups yet.</div>
                                                                                    <% } %>
                                                                        </div>
                                                                    </div>
                                                                </div>

                                                                <div class="col-lg-4">
                                                                    <!-- NGO Profile Card -->
                                                                    <div class="glass-card text-center p-4">
                                                                        <h3 class="fw-bold mb-1 mt-2">
                                                                            <%= user.getName() %>
                                                                        </h3>
                                                                        <span
                                                                            class="badge bg-warning bg-opacity-10 text-warning px-4 py-2 rounded-pill mb-3 mt-2 fw-bold">VERIFIED
                                                                            NGO</span>

                                                                        <div
                                                                            class="text-start mt-3 bg-white bg-opacity-50 p-3 rounded-4">
                                                                            <div class="d-flex align-items-center mb-3">
                                                                                <div
                                                                                    class="bg-warning bg-opacity-10 text-warning p-2 rounded-3 me-3">
                                                                                    <i class="fas fa-envelope"></i>
                                                                                </div>
                                                                                <div>
                                                                                    <div class="small text-muted">
                                                                                        Official Email</div>
                                                                                    <div class="fw-bold small">
                                                                                        <%= user.getEmail() %>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                            <div class="d-flex align-items-center mb-3">
                                                                                <div
                                                                                    class="bg-warning bg-opacity-10 text-warning p-2 rounded-3 me-3">
                                                                                    <i class="fas fa-phone"></i>
                                                                                </div>
                                                                                <div>
                                                                                    <div class="small text-muted">
                                                                                        Contact Center</div>
                                                                                    <div class="fw-bold small">
                                                                                        <%= user.getPhone() %>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                            <div class="d-flex align-items-center">
                                                                                <div
                                                                                    class="bg-warning bg-opacity-10 text-warning p-2 rounded-3 me-3">
                                                                                    <i
                                                                                        class="fas fa-map-marker-alt"></i>
                                                                                </div>
                                                                                <div>
                                                                                    <div class="small text-muted">Base
                                                                                        City</div>
                                                                                    <div class="fw-bold small">
                                                                                        <%= user.getCity() %>
                                                                                    </div>
                                                                                </div>
                                                                            </div>

                                                                            <div class="d-grid gap-2 mt-4 text-center">
                                                                                <a href="profile"
                                                                                    class="btn btn-outline-warning border-2 rounded-4 fw-bold shadow-sm pt-2 pb-2">
                                                                                    <i
                                                                                        class="fas fa-cog me-2"></i>Account
                                                                                    Settings
                                                                                </a>
                                                                            </div>
                                                                        </div>
                                                                    </div>

                                                                    <!-- NGO Alerts -->
                                                                    <div class="glass-card p-4">
                                                                        <h5 class="fw-bold mb-4"><i
                                                                                class="fas fa-bell me-2 text-warning"></i>NGO
                                                                            Alerts</h5>
                                                                        <% if (notifications !=null &&
                                                                            !notifications.isEmpty()) { %>
                                                                            <% for (Notification n : notifications) { %>
                                                                                <div
                                                                                    class="alert alert-light border-0 shadow-sm mb-3 p-3 rounded-4 bg-white">
                                                                                    <div
                                                                                        class="d-flex gap-3 align-items-center">
                                                                                        <div
                                                                                            class="bg-warning bg-opacity-10 text-warning p-2 rounded-3">
                                                                                            <i
                                                                                                class="fas fa-info-circle"></i>
                                                                                        </div>
                                                                                        <div>
                                                                                            <div
                                                                                                class="small fw-500 text-dark">
                                                                                                <%= n.getMessage() %>
                                                                                            </div><span
                                                                                                class="text-muted"
                                                                                                style="font-size: 0.65rem;">New
                                                                                                Update</span>
                                                                                        </div>
                                                                                    </div>
                                                                                </div>
                                                                                <% } %>
                                                                                    <% } else { %>
                                                                                        <p
                                                                                            class="text-muted small text-center py-4">
                                                                                            No new alerts.</p>
                                                                                        <% } %>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <script
                                                        src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
                                                </body>

                                                </html>