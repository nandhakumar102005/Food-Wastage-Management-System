<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>Login - FoodWastage Management</title>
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
            }

            body {
                font-family: 'Outfit', sans-serif;
                min-height: 100vh;
                background: radial-gradient(circle at center, #f0fdf4, #dcfce7, #f0fdf4);
                display: flex;
                align-items: center;
                justify-content: center;
                margin: 0;
            }

            .backdrop {
                position: fixed;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: url('https://www.transparenttextures.com/patterns/cubes.png');
                z-index: -1;
            }

            .auth-card {
                background: var(--glass-bg);
                backdrop-filter: blur(20px);
                border: 1px solid var(--glass-border);
                border-radius: 28px;
                box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.1);
                width: 100%;
                max-width: 420px;
                padding: 3rem;
                animation: slideUp 0.6s ease-out;
            }

            @keyframes slideUp {
                from {
                    opacity: 0;
                    transform: translateY(30px);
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

            .btn-custom {
                background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
                border: none;
                border-radius: 14px;
                padding: 0.9rem;
                color: white;
                font-weight: 700;
                transition: all 0.3s ease;
                box-shadow: 0 10px 15px -3px rgba(16, 185, 129, 0.3);
            }

            .btn-custom:hover {
                transform: scale(1.02);
                box-shadow: 0 20px 25px -5px rgba(16, 185, 129, 0.4);
                color: white;
            }

            .brand-logo {
                width: 64px;
                height: 64px;
                background: rgba(16, 185, 129, 0.1);
                color: var(--primary);
                border-radius: 18px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 2rem;
                margin: 0 auto 1.5rem;
            }
        </style>
    </head>

    <body>
        <div class="backdrop"></div>
        <div class="auth-card">
            <div class="brand-logo">
                <i class="fas fa-leaf"></i>
            </div>
            <h2 class="text-center fw-bold mb-4">Welcome Back</h2>

            <% String error=(String) request.getAttribute("error"); String message=(String)
                request.getAttribute("message"); if (error !=null) { %>
                <div class="alert alert-danger border-0 rounded-4 small p-3 mb-4"><i
                        class="fas fa-exclamation-circle me-2"></i>
                    <%= error %>
                </div>
                <% } else if (message !=null) { %>
                    <div class="alert alert-success border-0 rounded-4 small p-3 mb-4"><i
                            class="fas fa-check-circle me-2"></i>
                        <%= message %>
                    </div>
                    <% } %>

                        <form method="post" action="auth">
                            <input type="hidden" name="action" value="login">
                            <div class="mb-4">
                                <label class="form-label fw-bold small">EMAIL ADDRESS</label>
                                <input type="email" name="email" class="form-control" placeholder="name@example.com"
                                    required>
                            </div>
                            <div class="mb-4">
                                <label class="form-label fw-bold small">PASSWORD</label>
                                <input type="password" name="password" class="form-control" placeholder="••••••••"
                                    required>
                            </div>
                            <button type="submit" class="btn btn-custom w-100 mb-4">Sign In</button>
                        </form>

                        <p class="text-center text-muted small mb-0">
                            Don't have an account? <a href="register.jsp"
                                class="text-primary fw-bold text-decoration-none">Create one</a>
                        </p>
        </div>
    </body>

    </html>