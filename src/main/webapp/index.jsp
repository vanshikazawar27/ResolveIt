<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Complaint Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" />
    <!-- Custom Premium Styles -->
    <link href="${pageContext.request.contextPath}/styles.css" rel="stylesheet" />
    <style>
        .hero-section {
            padding: 100px 0;
            position: relative;
            overflow: hidden;
        }
        .hero-blob-large {
            width: 600px;
            height: 600px;
            top: -200px;
            right: -100px;
        }
        .hero-blob-small {
            width: 500px;
            height: 500px;
            bottom: -100px;
            left: -150px;
        }
        .hero-content {
            position: relative;
            z-index: 1;
        }
        .feature-icon {
            font-size: 2.5rem;
            margin-bottom: 1rem;
            color: var(--primary);
            background: rgba(99, 102, 241, 0.1);
            width: 80px;
            height: 80px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 20px;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom sticky-top">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="bi bi-stars text-primary"></i> ResolveIt
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav" aria-controls="mainNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="mainNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li class="nav-item me-3"><span class="text-muted small">Welcome, <strong class="text-white">${sessionScope.user}</strong></span></li>
                        <li class="nav-item"><a class="btn btn-outline-custom btn-sm me-2" href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
                        <li class="nav-item"><a class="btn btn-outline-custom btn-sm border-danger text-danger" href="${pageContext.request.contextPath}/logout">Logout</a></li>
                    </c:when>
                    <c:otherwise>
                        <li class="nav-item">
                            <a class="btn btn-outline-custom ms-lg-3" href="${pageContext.request.contextPath}/login">Login / Register</a>
                        </li>
                    </c:otherwise>
                </c:choose>
            </ul>
        </div>
    </div>
</nav>

<div class="hero-section flex-grow-1 d-flex align-items-center animate-fade-in">
    <div class="blob-1 hero-blob-large"></div>
    <div class="blob-2 hero-blob-small"></div>
    <div class="container hero-content">
        <div class="row align-items-center text-center text-lg-start">
            <div class="col-lg-6 mb-5 mb-lg-0">
                <span class="badge bg-primary bg-opacity-10 text-primary mb-3 px-3 py-2 rounded-pill border border-primary border-opacity-25">Customer Support Platform</span>
                <h1 class="display-4 fw-bold mb-4">Turn Feedback into <br/><span class="text-gradient">Action</span></h1>
                <p class="lead text-muted mb-5 pe-lg-5">A comprehensive and elegant solution to manage, track, and resolve user complaints efficiently. Experience seamless workflow management.</p>
                <div class="d-flex flex-column flex-sm-row gap-3 justify-content-center justify-content-lg-start">
                    <a class="btn btn-primary-custom btn-lg px-5 py-3" href="${pageContext.request.contextPath}/login">Get Started</a>
                    <a class="btn btn-outline-custom btn-lg px-5 py-3" href="${pageContext.request.contextPath}/dashboard">View Dashboard</a>
                </div>
            </div>
            
            <div class="col-lg-6">
                <div class="row g-4">
                    <div class="col-sm-6 text-start">
                        <div class="glass-card p-4 h-100">
                            <div class="feature-icon"><i class="bi bi-rocket-takeoff-fill"></i></div>
                            <h4 class="fw-bold mb-2">Fast Resolution</h4>
                            <p class="text-muted small mb-0">Track status updates in real-time and resolve issues faster than ever.</p>
                        </div>
                    </div>
                    <div class="col-sm-6 text-start mt-sm-5">
                        <div class="glass-card p-4 h-100">
                            <div class="feature-icon"><i class="bi bi-bar-chart-fill"></i></div>
                            <h4 class="fw-bold mb-2">Insightful Data</h4>
                            <p class="text-muted small mb-0">Beautiful analytics to help you understand common pain points.</p>
                        </div>
                    </div>
                    <div class="col-sm-6 text-start">
                        <div class="glass-card p-4 h-100">
                            <div class="feature-icon"><i class="bi bi-shield-lock-fill"></i></div>
                            <h4 class="fw-bold mb-2">Secure</h4>
                            <p class="text-muted small mb-0">Role-based access and bcrypt password hashing ensuring data safety.</p>
                        </div>
                    </div>
                    <div class="col-sm-6 text-start mt-sm-5">
                        <div class="glass-card p-4 h-100 border-primary border-opacity-50">
                            <div class="feature-icon text-white" style="background: linear-gradient(135deg, var(--primary), var(--primary-hover));"><i class="bi bi-gem"></i></div>
                            <h4 class="fw-bold mb-2">Premium UI</h4>
                            <p class="text-muted small mb-0">A modern glassmorphism design that delights your support team.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<footer class="py-4 text-center text-muted border-top border-secondary border-opacity-25 mt-auto position-relative z-1">
    <div class="container">
        <small>&copy; 2026 ResolveIt Platform. Portfolio Project.</small>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
