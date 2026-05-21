<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <title>FoodWastage - Share Food, Spread Happiness</title>
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap"
            rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <style>
            :root {
                --primary: #10b981;
                --primary-dark: #059669;
                --secondary: #6366f1;
                --text-main: #1f2937;
            }

            body {
                font-family: 'Outfit', sans-serif;
                color: var(--text-main);
                overflow-x: hidden;
            }

            .hero-section {
                min-height: 100vh;
                background: radial-gradient(circle at top right, #f0fdf4, #fff, #f0fdf4);
                position: relative;
                padding-top: 100px;
                display: flex;
                align-items: center;
            }

            .hero-section::after {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: url('https://www.transparenttextures.com/patterns/cubes.png');
                opacity: 0.5;
                z-index: 0;
                pointer-events: none;
            }

            .navbar-custom {
                background: rgba(255, 255, 255, 0.8);
                backdrop-filter: blur(15px);
                border-bottom: 1px solid rgba(0, 0, 0, 0.05);
                padding: 1.2rem 0;
                z-index: 1000;
            }

            .glass-card {
                background: rgba(255, 255, 255, 0.7);
                backdrop-filter: blur(10px);
                border: 1px solid rgba(255, 255, 255, 0.3);
                border-radius: 32px;
                box-shadow: 0 30px 60px rgba(0, 0, 0, 0.08);
                padding: 3rem;
                animation: slideLeft 0.8s ease-out;
            }

            @keyframes slideLeft {
                from {
                    opacity: 0;
                    transform: translateX(50px);
                }

                to {
                    opacity: 1;
                    transform: translateX(0);
                }
            }

            .btn-primary-custom {
                background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
                border: none;
                border-radius: 16px;
                padding: 1rem 2.5rem;
                color: white;
                font-weight: 700;
                box-shadow: 0 15px 30px rgba(16, 185, 129, 0.2);
                transition: all 0.3s ease;
            }

            .btn-primary-custom:hover {
                transform: translateY(-4px);
                box-shadow: 0 20px 40px rgba(16, 185, 129, 0.3);
                color: white;
            }

            .feature-badge {
                width: 56px;
                height: 56px;
                background: rgba(16, 185, 129, 0.1);
                color: var(--primary);
                border-radius: 16px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.5rem;
                margin-bottom: 1.5rem;
            }

            h1.display-3 {
                font-weight: 800;
                background: linear-gradient(135deg, #064e3b, #059669);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
                line-height: 1.1;
            }

            .hero-img {
                width: 100%;
                border-radius: 40px;
                box-shadow: 0 40px 80px rgba(0, 0, 0, 0.15);
                animation: floating 3s ease-in-out infinite;
            }

            @keyframes floating {
                0% {
                    transform: translateY(0px);
                }

                50% {
                    transform: translateY(-20px);
                }

                100% {
                    transform: translateY(0px);
                }
            }
        </style>
    </head>

    <body>
        <nav class="navbar navbar-expand-lg navbar-light fixed-top navbar-custom">
            <div class="container">
                <a class="navbar-brand fw-bold fs-4" href="#"><i
                        class="fas fa-leaf text-success me-2"></i>FoodWastage</a>
                <div class="ms-auto">
                    <a href="login.jsp" class="btn fw-bold text-dark me-3">Sign In</a>
                    <a href="register.jsp" class="btn btn-primary-custom px-4 rounded-pill">Get Started</a>
                </div>
            </div>
        </nav>

        <div class="hero-section">
            <div class="container position-relative" style="z-index: 1;">
                <div class="row align-items-center g-5">
                    <div class="col-lg-6">
                        <span
                            class="badge bg-success bg-opacity-10 text-success px-4 py-2 rounded-pill fw-bold mb-4">THE
                            ZERO WASTE MOVEMENT</span>
                        <h1 class="display-3 mb-4">Don't Waste,<br>Just Share.</h1>
                        <p class="lead text-muted mb-5 fs-5">
                            We connect surplus food with local communities and NGOs.
                            Join thousands of donors in making sure no plate goes empty while reducing environmental
                            impact.
                        </p>
                        <div class="d-flex gap-3">
                            <a href="register.jsp" class="btn btn-primary-custom rounded-pill">Start Donating</a>
                            <a href="login.jsp"
                                class="btn btn-outline-dark border-2 rounded-pill px-5 fw-bold">Login</a>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="glass-card">
                            <img src="https://images.pexels.com/photos/6646917/pexels-photo-6646917.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1"
                                class="hero-img mb-5" alt="Community Food Sharing">
                            <div class="row g-4 text-start">
                                <div class="col-sm-6">
                                    <div class="feature-badge"><i class="fas fa-utensils"></i></div>
                                    <h5 class="fw-bold">Donors</h5>
                                    <p class="small text-muted mb-0">List surplus food from hotels or homes
                                        effortlessly.</p>
                                </div>
                                <div class="col-sm-6">
                                    <div class="feature-badge"><i class="fas fa-hand-holding-heart"></i></div>
                                    <h5 class="fw-bold">NGOs</h5>
                                    <p class="small text-muted mb-0">Discover and request local food pickups for those
                                        in need.</p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>

    </html>