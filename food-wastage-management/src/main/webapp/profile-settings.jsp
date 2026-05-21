<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.foodwastage.model.User" %>
        <% User user=(User) session.getAttribute("user"); if (user==null) { response.sendRedirect("login.jsp"); return;
            } %>
            <!DOCTYPE html>
            <html lang="en">

            <head>
                <meta charset="UTF-8">
                <title>Account Settings - FoodWastage</title>
                <meta name="viewport" content="width=device-width, initial-scale=1">
                <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
                <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap"
                    rel="stylesheet">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
                <style>
                    :root {
                        --primary: #10b981;
                        --primary-dark: #059669;
                        --glass-bg: rgba(255, 255, 255, 0.85);
                        --glass-border: rgba(255, 255, 255, 0.2);
                        --text-main: #1f2937;
                    }

                    body {
                        font-family: 'Outfit', sans-serif;
                        min-height: 100vh;
                        background: radial-gradient(circle at top right, #f0fdf4, #dcfce7, #f0fdf4);
                        color: var(--text-main);
                        display: flex;
                        align-items: center;
                        justify-content: center;
                    }

                    .settings-card {
                        background: var(--glass-bg);
                        backdrop-filter: blur(20px);
                        border: 1px solid var(--glass-border);
                        border-radius: 32px;
                        box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.1);
                        width: 100%;
                        max-width: 600px;
                        padding: 3rem;
                        animation: fadeIn 0.6s ease-out;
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

                    .form-control {
                        border-radius: 14px;
                        padding: 0.8rem 1.2rem;
                        border: 1px solid rgba(0, 0, 0, 0.1);
                        background: rgba(255, 255, 255, 0.5);
                    }

                    .form-control:focus {
                        box-shadow: 0 0 0 4px rgba(16, 185, 129, 0.1);
                        border-color: var(--primary);
                    }

                    .btn-save {
                        background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
                        border: none;
                        border-radius: 14px;
                        padding: 0.9rem;
                        color: white;
                        font-weight: 700;
                        transition: all 0.3s ease;
                    }

                    .btn-save:hover {
                        transform: scale(1.02);
                        box-shadow: 0 15px 30px rgba(16, 185, 129, 0.3);
                    }

                    .back-link {
                        color: var(--text-main);
                        text-decoration: none;
                        font-weight: 600;
                        display: inline-flex;
                        align-items: center;
                        gap: 8px;
                        margin-bottom: 2rem;
                        transition: color 0.3s;
                    }

                    .back-link:hover {
                        color: var(--primary);
                    }
                </style>
            </head>

            <body>
                <div class="settings-card">
                    <a href="donations" class="back-link"><i class="fas fa-arrow-left"></i> Back to Dashboard</a>
                    <h2 class="fw-bold mb-4">Account Settings</h2>

                    <% String message=(String) request.getAttribute("message"); if (message !=null) { %>
                        <div class="alert alert-success border-0 rounded-4 p-3 mb-4"><i
                                class="fas fa-check-circle me-2"></i>
                            <%= message %>
                        </div>
                        <% } %>

                            <form method="post" action="profile">
                                <div class="row g-4">
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold small">FULL NAME</label>
                                        <input type="text" name="name" class="form-control"
                                            value="<%= user.getName() %>" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold small">EMAIL ADDRESS</label>
                                        <input type="email" name="email" class="form-control"
                                            value="<%= user.getEmail() %>" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold small">PHONE NUMBER</label>
                                        <input type="text" name="phone" class="form-control"
                                            value="<%= user.getPhone() %>" required>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label fw-bold small">CITY</label>
                                        <input type="text" name="city" class="form-control"
                                            value="<%= user.getCity() %>" required>
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label fw-bold small">ADDRESS</label>
                                        <textarea name="address" class="form-control" rows="3"
                                            required><%= user.getAddress() %></textarea>
                                    </div>
                                    <div class="col-12 mt-5">
                                        <button type="submit" class="btn btn-save w-100">Save Changes</button>
                                    </div>
                                </div>
                            </form>
                </div>
            </body>

            </html>