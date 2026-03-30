<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Submit Ticket - ResolveIt</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" />
    <link href="${pageContext.request.contextPath}/styles.css" rel="stylesheet" />
    <style>
        .sidebar { width: 260px; min-height: 100vh; background: rgba(15,23,42,0.85); backdrop-filter: blur(20px); border-right: 1px solid rgba(255,255,255,0.06); display: flex; flex-direction: column; padding: 1.5rem 1rem; position: fixed; top: 0; left: 0; z-index: 100; }
        .sidebar-brand { font-size: 1.4rem; font-weight: 800; background: linear-gradient(to right, #818cf8, #d8b4fe); background-clip: text; -webkit-background-clip: text; -webkit-text-fill-color: transparent; padding: 0.5rem 0.75rem 2rem; letter-spacing: -0.5px; }
        .nav-link-sidebar { display: flex; align-items: center; gap: 0.75rem; padding: 0.75rem 1rem; border-radius: 12px; color: #94a3b8; font-weight: 500; font-size: 0.9rem; text-decoration: none; transition: all 0.3s ease; margin-bottom: 0.25rem; }
        .nav-link-sidebar:hover { background: rgba(99,102,241,0.1); color: #a5b4fc; }
        .nav-link-sidebar.active { background: rgba(99,102,241,0.2); color: #818cf8; border: 1px solid rgba(99,102,241,0.3); }
        .nav-link-sidebar i { font-size: 1.1rem; width: 1.5rem; text-align: center; }
        .sidebar-divider { border-color: rgba(255,255,255,0.06); margin: 1rem 0; }
        .main-content { margin-left: 260px; min-height: 100vh; padding: 2rem; position: relative; }
        @media (max-width: 768px) { .sidebar { display: none; } .main-content { margin-left: 0; } }
    </style>
</head>
<body>

<!-- Sidebar Navigation -->
<div class="sidebar">
    <div class="sidebar-brand"><i class="bi bi-stars"></i> ResolveIt</div>
    <nav class="flex-grow-1">
        <a href="${pageContext.request.contextPath}/dashboard" class="nav-link-sidebar">
            <i class="bi bi-grid-fill"></i> Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/tickets" class="nav-link-sidebar">
            <i class="bi bi-ticket-detailed-fill"></i> Active Tickets
        </a>
        <a href="${pageContext.request.contextPath}/submit" class="nav-link-sidebar active">
            <i class="bi bi-plus-circle-fill"></i> Submit Ticket
        </a>
    </nav>
    <hr class="sidebar-divider" />
    <div class="px-2 mb-2">
        <div class="text-muted small mb-1">Signed in as</div>
        <div class="fw-bold text-white small mb-3">${sessionScope.user}
            <c:if test="${sessionScope.userRole == 'Admin'}">
                <span class="badge ms-1" style="background:rgba(99,102,241,0.3);color:#a5b4fc;font-size:0.65rem;">Admin</span>
            </c:if>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="nav-link-sidebar" style="border:1px solid rgba(239,68,68,0.3); color: #f87171;">
            <i class="bi bi-box-arrow-right"></i> Logout
        </a>
    </div>
</div>

<!-- Main Content -->
<div class="main-content animate-fade-in">
    <div class="blob-1" style="width: 400px; height: 400px; top: 0; right: -100px; border-radius: 50%; position: fixed; z-index: 0;"></div>
    <div class="blob-2" style="width: 300px; height: 300px; bottom: 100px; left: 300px; border-radius: 50%; position: fixed; z-index: 0;"></div>
    <div class="position-relative" style="z-index: 1;">

    <!-- Page Header -->
    <div class="mb-4">
        <h2 class="fw-bold mb-1">Submit a New Ticket</h2>
        <p class="text-muted small mb-0">Describe the issue and our team will get back to you.</p>
    </div>

    <!-- Flash (error/info) -->
    <c:if test="${not empty flashMessage}">
        <div class="alert alert-danger bg-danger bg-opacity-10 border border-danger border-opacity-25 text-danger rounded-3 alert-dismissible fade show mb-4">
            <i class="bi bi-exclamation-triangle-fill me-2"></i> ${flashMessage}
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row justify-content-center">
        <div class="col-lg-8 col-xl-7">
            <div class="glass-card p-5">
                <form method="post" action="${pageContext.request.contextPath}/submit" novalidate>

                    <div class="row g-3 mb-3">
                        <div class="col-sm-6">
                            <label for="userName" class="form-label">Your Name <span class="text-danger">*</span></label>
                            <input type="text" class="form-control form-control-custom" id="userName" name="userName"
                                   placeholder="e.g. John Doe" required />
                        </div>
                        <div class="col-sm-6">
                            <label for="email" class="form-label">Email <span class="text-muted small">(for notifications)</span></label>
                            <input type="email" class="form-control form-control-custom" id="email" name="email"
                                   placeholder="you@example.com" />
                        </div>
                    </div>

                    <div class="mb-3">
                        <label for="subject" class="form-label">Subject <span class="text-danger">*</span></label>
                        <input type="text" class="form-control form-control-custom" id="subject" name="subject"
                               placeholder="Brief description of the issue" required />
                    </div>

                    <div class="mb-4">
                        <label for="description" class="form-label">Description <span class="text-danger">*</span></label>
                        <textarea class="form-control form-control-custom" id="description" name="description" rows="5"
                                  required placeholder="Please provide as much detail as possible about the issue you're experiencing..."></textarea>
                    </div>

                    <div class="d-flex gap-3">
                        <button type="submit" class="btn btn-primary-custom px-5 py-2">
                            <i class="bi bi-send-fill me-2"></i>Submit Ticket
                        </button>
                        <a href="${pageContext.request.contextPath}/tickets" class="btn btn-outline-custom px-4 py-2">Cancel</a>
                    </div>
                </form>
            </div>

            <!-- Info card -->
            <div class="glass-card p-4 mt-3 d-flex align-items-start gap-3" style="border-left: 3px solid rgba(59,130,246,0.5);">
                <i class="bi bi-info-circle-fill text-info mt-1" style="font-size:1.2rem; flex-shrink:0;"></i>
                <div>
                    <p class="small text-muted mb-0">
                        After submitting, you can track the status of your ticket under <a href="${pageContext.request.contextPath}/tickets" class="text-primary text-decoration-none">Active Tickets</a>.
                        If you provided an email, you will receive a confirmation.
                    </p>
                </div>
            </div>
        </div>
    </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
