<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="java.util.List" %>
        <%@ page import="com.foodwastage.model.Donation" %>
            <%@ page import="com.foodwastage.model.Request" %>
                <%@ page import="com.foodwastage.model.Notification" %>
                    <%@ page import="com.foodwastage.model.User" %>
                        <% User user=(User) session.getAttribute("user"); if (user==null ||
                            !"DONOR".equals(user.getRole())) { response.sendRedirect("login.jsp"); return; }
                            List<Donation> donations = (List<Donation>) request.getAttribute("donations");
                                List<Request> requests = (List<Request>) request.getAttribute("requests");
                                        List<Notification> notifications = (List<Notification>)
                                                request.getAttribute("notifications");
                                                %>
                                                <!DOCTYPE html>
                                                <html lang="en">

                                                <head>
                                                    <meta charset="UTF-8">
                                                    <title>Donor Dashboard - FoodWastage</title>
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
                                                            --primary: #10b981;
                                                            --primary-light: #34d399;
                                                            --primary-dark: #059669;
                                                            --secondary: #6366f1;
                                                            --glass-bg: rgba(255, 255, 255, 0.7);
                                                            --glass-border: rgba(255, 255, 255, 0.2);
                                                            --text-main: #1f2937;
                                                            --text-muted: #6b7280;
                                                        }

                                                        body {
                                                            font-family: 'Outfit', sans-serif;
                                                            min-height: 100vh;
                                                            background: radial-gradient(circle at top left, #f0fdf4, #dcfce7, #f0fdf4);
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
                                                            background: rgba(16, 185, 129, 0.85);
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

                                                        .glass-card:hover {
                                                            transform: translateY(-5px);
                                                            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.1);
                                                        }

                                                        .card-header-custom {
                                                            padding: 1.5rem;
                                                            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
                                                            background: rgba(16, 185, 129, 0.03);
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
                                                            border-radius: 16px;
                                                            padding: 0.8rem 1.8rem;
                                                            color: white;
                                                            font-weight: 700;
                                                            box-shadow: 0 10px 20px rgba(16, 185, 129, 0.2);
                                                            transition: all 0.3s ease;
                                                        }

                                                        .btn-custom:hover {
                                                            transform: scale(1.02);
                                                            box-shadow: 0 15px 30px rgba(16, 185, 129, 0.3);
                                                            color: white;
                                                        }

                                                        .table thead th {
                                                            background: rgba(16, 185, 129, 0.05);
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

                                                        .stepper {
                                                            display: flex;
                                                            justify-content: space-between;
                                                            position: relative;
                                                            margin: 2rem 1rem;
                                                        }

                                                        .stepper::before {
                                                            content: '';
                                                            position: absolute;
                                                            top: 15px;
                                                            left: 5%;
                                                            width: 90%;
                                                            height: 3px;
                                                            background: #f3f4f6;
                                                            z-index: 1;
                                                        }

                                                        .step {
                                                            position: relative;
                                                            z-index: 2;
                                                            width: 32px;
                                                            height: 32px;
                                                            border-radius: 50%;
                                                            background: #f3f4f6;
                                                            display: flex;
                                                            align-items: center;
                                                            justify-content: center;
                                                            font-size: 11px;
                                                            color: #9ca3af;
                                                            transition: all 0.4s ease;
                                                            border: 4px solid var(--glass-bg);
                                                        }

                                                        .step.active {
                                                            background: var(--primary);
                                                            color: white;
                                                            box-shadow: 0 0 0 5px rgba(16, 185, 129, 0.1);
                                                        }

                                                        .step-label {
                                                            position: absolute;
                                                            top: 40px;
                                                            font-size: 0.65rem;
                                                            font-weight: 700;
                                                            color: var(--text-muted);
                                                            width: 80px;
                                                            text-align: center;
                                                            left: 50%;
                                                            transform: translateX(-50%);
                                                        }

                                                        .step.active+.step-label {
                                                            color: var(--primary-dark);
                                                        }

                                                        .floating-input {
                                                            border-radius: 16px;
                                                            border: 1px solid rgba(0, 0, 0, 0.08);
                                                            padding: 1rem 1.2rem;
                                                            transition: all 0.3s ease;
                                                            background: rgba(255, 255, 255, 0.5);
                                                        }

                                                        .floating-input:focus {
                                                            border-color: var(--primary);
                                                            box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
                                                            background: white;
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
                                                                        class="fas fa-leaf me-2"></i>FoodWastage
                                                                    Donor</a>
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
                                                                    <!-- Donation Tracker -->
                                                                    <div class="glass-card">
                                                                        <div
                                                                            class="card-header-custom d-flex justify-content-between align-items-center">
                                                                            <h3><i
                                                                                    class="fas fa-truck-loading me-2"></i>Donation
                                                                                Tracker</h3>
                                                                            <span
                                                                                class="badge bg-success bg-opacity-10 text-success rounded-pill px-3 py-2">
                                                                                <%= (requests !=null) ? requests.size()
                                                                                    : 0 %> active requests
                                                                            </span>
                                                                        </div>
                                                                        <div class="card-body p-0">
                                                                            <% if (requests !=null &&
                                                                                !requests.isEmpty()) { %>
                                                                                <div class="table-responsive">
                                                                                    <table
                                                                                        class="table table-hover align-middle m-0">
                                                                                        <thead>
                                                                                            <tr>
                                                                                                <th>Food & NGO Contact
                                                                                                </th>
                                                                                                <th>Status Tracker</th>
                                                                                                <th>Actions</th>
                                                                                            </tr>
                                                                                        </thead>
                                                                                        <tbody>
                                                                                            <% for (Request r :
                                                                                                requests) { String
                                                                                                s=r.getStatus(); if
                                                                                                (s==null) s="UNKNOWN" ;
                                                                                                String cls1="step " +
                                                                                                (("REQUESTED".equals(s)
                                                                                                || "APPROVED" .equals(s)
                                                                                                || "COMPLETED"
                                                                                                .equals(s)) ? "active"
                                                                                                : "" ); String
                                                                                                cls2="step " +
                                                                                                (("APPROVED".equals(s)
                                                                                                || "COMPLETED"
                                                                                                .equals(s)) ? "active"
                                                                                                : "" ); String
                                                                                                cls3="step " +
                                                                                                ("COMPLETED".equals(s)
                                                                                                ? "active" : "" ); %>
                                                                                                <tr>
                                                                                                    <td>
                                                                                                        <div
                                                                                                            class="fw-bold fs-5 text-primary mb-2">
                                                                                                            <%= r.getFoodType()
                                                                                                                %>
                                                                                                        </div>
                                                                                                        <div
                                                                                                            class="p-3 bg-light rounded-4 border border-white">
                                                                                                            <div
                                                                                                                class="mb-2">
                                                                                                                <span
                                                                                                                    class="badge bg-white text-dark shadow-sm px-3 py-2 rounded-pill">
                                                                                                                    <i
                                                                                                                        class="fas fa-building me-2 text-primary"></i>
                                                                                                                    <%= r.getNgoName()
                                                                                                                        %>
                                                                                                                </span>
                                                                                                            </div>
                                                                                                            <div
                                                                                                                class="small text-muted mb-1">
                                                                                                                <i
                                                                                                                    class="fas fa-phone-alt me-2"></i>
                                                                                                                <%= r.getNgoPhone()
                                                                                                                    %>
                                                                                                            </div>
                                                                                                            <div
                                                                                                                class="small text-muted">
                                                                                                                <i
                                                                                                                    class="fas fa-map-marker-alt me-2"></i>
                                                                                                                <%= r.getNgoAddress()
                                                                                                                    %>
                                                                                                            </div>
                                                                                                        </div>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <% if
                                                                                                            ("REJECTED".equals(s))
                                                                                                            { %>
                                                                                                            <div
                                                                                                                class="text-center py-4">
                                                                                                                <span
                                                                                                                    class="status-badge status-REJECTED"><i
                                                                                                                        class="fas fa-times-circle me-2"></i>Rejected</span>
                                                                                                            </div>
                                                                                                            <% } else {
                                                                                                                %>
                                                                                                                <div
                                                                                                                    class="stepper">
                                                                                                                    <div
                                                                                                                        class="<%= cls1 %>">
                                                                                                                        <i
                                                                                                                            class="fas fa-paper-plane"></i>
                                                                                                                        <div
                                                                                                                            class="step-label">
                                                                                                                            Requested
                                                                                                                        </div>
                                                                                                                    </div>
                                                                                                                    <div
                                                                                                                        class="<%= cls2 %>">
                                                                                                                        <i
                                                                                                                            class="fas fa-check"></i>
                                                                                                                        <div
                                                                                                                            class="step-label">
                                                                                                                            Approved
                                                                                                                        </div>
                                                                                                                    </div>
                                                                                                                    <div
                                                                                                                        class="<%= cls3 %>">
                                                                                                                        <i
                                                                                                                            class="fas fa-heart"></i>
                                                                                                                        <div
                                                                                                                            class="step-label">
                                                                                                                            Donated
                                                                                                                        </div>
                                                                                                                    </div>
                                                                                                                </div>
                                                                                                                <% } %>
                                                                                                    </td>
                                                                                                    <td>
                                                                                                        <% if
                                                                                                            ("REQUESTED".equals(s))
                                                                                                            { %>
                                                                                                            <div
                                                                                                                class="d-grid gap-2">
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
                                                                                                                        value="APPROVE">
                                                                                                                    <button
                                                                                                                        type="submit"
                                                                                                                        class="btn btn-sm btn-success w-100 rounded-pill fw-bold py-2 shadow-sm">Approve</button>
                                                                                                                </form>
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
                                                                                                                        value="REJECT">
                                                                                                                    <button
                                                                                                                        type="submit"
                                                                                                                        class="btn btn-sm btn-outline-danger w-100 rounded-pill fw-bold py-2">Reject</button>
                                                                                                                </form>
                                                                                                            </div>
                                                                                                            <% } else if
                                                                                                                ("APPROVED".equals(s))
                                                                                                                { %>
                                                                                                                <div
                                                                                                                    class="d-grid gap-2">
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
                                                                                                                            value="DONATED">
                                                                                                                        <button
                                                                                                                            type="submit"
                                                                                                                            class="btn btn-sm btn-primary w-100 rounded-pill fw-bold py-2 shadow-sm">Mark
                                                                                                                            as
                                                                                                                            Donated</button>
                                                                                                                    </form>
                                                                                                                </div>
                                                                                                                <% } else
                                                                                                                    { %>
                                                                                                                    <div
                                                                                                                        class="text-center">
                                                                                                                        <span
                                                                                                                            class="status-badge status-<%= s %>">
                                                                                                                            <%= s
                                                                                                                                %>
                                                                                                                        </span>
                                                                                                                    </div>
                                                                                                                    <% }
                                                                                                                        %>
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
                                                                                                class="fas fa-inbox fa-3x opacity-25"></i>
                                                                                        </div>
                                                                                        <h5>No active pickup requests
                                                                                        </h5>
                                                                                        <p>Your food donations awaiting
                                                                                            pickup will appear here.</p>
                                                                                    </div>
                                                                                    <% } %>
                                                                        </div>
                                                                    </div>

                                                                    <!-- New Donation Form -->
                                                                    <div class="glass-card">
                                                                        <div class="card-header-custom">
                                                                            <h4><i
                                                                                    class="fas fa-plus-circle me-2"></i>Announce
                                                                                New Donation</h4>
                                                                        </div>
                                                                        <div class="card-body p-4">
                                                                            <form method="post" action="donations">
                                                                                <div class="row g-4">
                                                                                    <div class="col-md-6">
                                                                                        <label
                                                                                            class="form-label fw-bold small">FOOD
                                                                                            TYPE</label>
                                                                                        <input type="text"
                                                                                            name="foodType"
                                                                                            class="form-control floating-input"
                                                                                            placeholder="e.g. Biryani, Bread"
                                                                                            required>
                                                                                    </div>
                                                                                    <div class="col-md-6">
                                                                                        <label
                                                                                            class="form-label fw-bold small">QUANTITY</label>
                                                                                        <input type="text"
                                                                                            name="quantity"
                                                                                            class="form-control floating-input"
                                                                                            placeholder="e.g. 10 kg, 50 packets"
                                                                                            required>
                                                                                    </div>
                                                                                    <div class="col-md-12">
                                                                                        <label
                                                                                            class="form-label fw-bold small">EXPIRE
                                                                                            DATE & TIME</label>
                                                                                        <input type="datetime-local"
                                                                                            name="expiry"
                                                                                            class="form-control floating-input"
                                                                                            required>
                                                                                    </div>
                                                                                    <div class="col-12">
                                                                                        <label
                                                                                            class="form-label fw-bold small">PICKUP
                                                                                            ADDRESS & NOTES</label>
                                                                                        <textarea name="address"
                                                                                            class="form-control floating-input"
                                                                                            rows="3"
                                                                                            placeholder="Exact location and pickup instructions..."
                                                                                            required></textarea>
                                                                                    </div>
                                                                                    <div class="col-12 text-end">
                                                                                        <button type="submit"
                                                                                            class="btn btn-custom px-5 py-3">
                                                                                            <i
                                                                                                class="fas fa-broadcast-tower me-2"></i>Broadcast
                                                                                            Donation
                                                                                        </button>
                                                                                    </div>
                                                                                </div>
                                                                            </form>
                                                                        </div>
                                                                    </div>
                                                                </div>

                                                                <div class="col-lg-4">
                                                                    <!-- Profile Card -->
                                                                    <div class="glass-card text-center p-4">
                                                                        <h3 class="fw-bold mb-1 mt-2">
                                                                            <%= user.getName() %>
                                                                        </h3>
                                                                        <span
                                                                            class="badge bg-success bg-opacity-10 text-success px-4 py-2 rounded-pill mb-3 mt-2 fw-bold">PLATINUM
                                                                            DONOR</span>

                                                                        <div
                                                                            class="text-start mt-3 bg-white bg-opacity-50 p-3 rounded-4">
                                                                            <div class="d-flex align-items-center mb-3">
                                                                                <div
                                                                                    class="bg-success bg-opacity-10 text-success p-2 rounded-3 me-3">
                                                                                    <i class="fas fa-envelope"></i>
                                                                                </div>
                                                                                <div>
                                                                                    <div class="small text-muted">Email
                                                                                        Verified</div>
                                                                                    <div class="fw-bold small">
                                                                                        <%= user.getEmail() %>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                            <div class="d-flex align-items-center mb-3">
                                                                                <div
                                                                                    class="bg-success bg-opacity-10 text-success p-2 rounded-3 me-3">
                                                                                    <i class="fas fa-phone"></i>
                                                                                </div>
                                                                                <div>
                                                                                    <div class="small text-muted">Direct
                                                                                        Line</div>
                                                                                    <div class="fw-bold small">
                                                                                        <%= user.getPhone() %>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                            <div class="d-flex align-items-center">
                                                                                <div
                                                                                    class="bg-success bg-opacity-10 text-success p-2 rounded-3 me-3">
                                                                                    <i
                                                                                        class="fas fa-map-marker-alt"></i>
                                                                                </div>
                                                                                <div>
                                                                                    <div class="small text-muted">
                                                                                        Primary City</div>
                                                                                    <div class="fw-bold small">
                                                                                        <%= user.getCity() %>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>

                                                                        <div class="text-center mt-4">
                                                                            <a href="profile"
                                                                                class="btn btn-custom w-100 py-3 rounded-4 shadow-lg">
                                                                                <i class="fas fa-cog me-2"></i>Account
                                                                                Settings
                                                                            </a>
                                                                        </div>
                                                                    </div>

                                                                    <!-- Live Notifications -->
                                                                    <div class="glass-card p-4">
                                                                        <h5 class="fw-bold mb-4"><i
                                                                                class="fas fa-bell me-2 text-primary"></i>Live
                                                                            Alerts</h5>
                                                                        <% if (notifications !=null &&
                                                                            !notifications.isEmpty()) { %>
                                                                            <% for (Notification n : notifications) { %>
                                                                                <div
                                                                                    class="alert alert-light border-0 shadow-sm mb-3 p-3 rounded-4 bg-white">
                                                                                    <div
                                                                                        class="d-flex gap-3 align-items-center">
                                                                                        <div
                                                                                            class="bg-success bg-opacity-10 text-success p-2 rounded-3">
                                                                                            <i
                                                                                                class="fas fa-info-circle"></i>
                                                                                        </div>
                                                                                        <div>
                                                                                            <div
                                                                                                class="small fw-500 text-dark">
                                                                                                <%= n.getMessage() %>
                                                                                            </div><span
                                                                                                class="text-muted"
                                                                                                style="font-size: 0.65rem;">Moments
                                                                                                ago</span>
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