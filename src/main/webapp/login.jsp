<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Login - Complaint Management</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" />
    <!-- Custom Premium Styles -->
    <link href="${pageContext.request.contextPath}/styles.css" rel="stylesheet" />
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="bi bi-stars text-primary"></i> ResolveIt
        </a>
    </div>
</nav>

<div class="container d-flex justify-content-center align-items-center flex-grow-1 animate-fade-in" style="min-height: calc(100vh - 80px);">
    <div class="glass-card p-5" style="width: 100%; max-width: 420px; position: relative; z-index: 1;">
        <div class="text-center mb-4">
            <h3 class="fw-bold mb-1">Welcome Back</h3>
            <p class="text-muted small">Enter your credentials to access the dashboard</p>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger bg-danger bg-opacity-10 border border-danger border-opacity-25 text-danger rounded-3" role="alert">
                <i class="bi bi-exclamation-triangle-fill me-2"></i> ${error}
            </div>
        </c:if>

        <form method="post" action="${pageContext.request.contextPath}/login">
            <div class="mb-4">
                <label for="username" class="form-label">Username</label>
                <input type="text" id="username" name="username" class="form-control form-control-custom" placeholder="admin" required autofocus />
            </div>
            <div class="mb-4">
                <label for="password" class="form-label d-flex justify-content-between">
                    Password
                </label>
                <input type="password" id="password" name="password" class="form-control form-control-custom" placeholder="••••••••" required />
            </div>
            <button type="submit" class="btn btn-primary-custom w-100 py-2 mb-3">Sign In</button>
        </form>

        <div class="text-center mt-4 border-top border-secondary border-opacity-25 pt-3">
            <div class="mt-2 text-center mb-0"><a href="${pageContext.request.contextPath}/" class="text-muted text-decoration-none small hover-primary">&larr; Return to Home</a></div>
        </div>
    </div>
    
    <!-- Decorative background elements -->
    <div class="blob-1" style="width: 300px; height: 300px; top: 20%; left: 10%;"></div>
    <div class="blob-2" style="width: 400px; height: 400px; bottom: -10%; right: 5%;"></div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
