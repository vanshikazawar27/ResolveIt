<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dashboard - ResolveIt</title>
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
        .stat-card { background: rgba(30, 41, 59, 0.6); backdrop-filter: blur(12px); border: 1px solid rgba(255,255,255,0.06); border-radius: 16px; padding: 1.5rem; transition: transform 0.3s ease, box-shadow 0.3s ease; }
        .stat-card:hover { transform: translateY(-4px); box-shadow: 0 20px 40px -15px rgba(0,0,0,0.5); }
        .stat-icon { width: 48px; height: 48px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 1.3rem; margin-bottom: 1rem; }
        .page-header { margin-bottom: 2rem; }
        @media (max-width: 768px) { .sidebar { display: none; } .main-content { margin-left: 0; } }
    </style>
</head>
<body>

<!-- Sidebar Navigation -->
<div class="sidebar">
    <div class="sidebar-brand"><i class="bi bi-stars"></i> ResolveIt</div>
    <nav class="flex-grow-1">
        <a href="${pageContext.request.contextPath}/dashboard" class="nav-link-sidebar active">
            <i class="bi bi-grid-fill"></i> Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/tickets" class="nav-link-sidebar">
            <i class="bi bi-ticket-detailed-fill"></i> Active Tickets
        </a>
        <a href="${pageContext.request.contextPath}/submit" class="nav-link-sidebar">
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
    <div class="blob-1" style="width: 400px; height: 400px; top: -100px; right: -100px; border-radius: 50%; position: fixed; z-index: 0;"></div>
    <div class="blob-2" style="width: 500px; height: 500px; bottom: -100px; left: 200px; border-radius: 50%; position: fixed; z-index: 0;"></div>

    <div class="position-relative" style="z-index:1;">

    <!-- Page Header -->
    <div class="page-header">
        <h2 class="fw-bold mb-1">Overview Dashboard</h2>
        <p class="text-muted small">Welcome back, <strong class="text-white">${sessionScope.user}</strong>. Here's your system at a glance.</p>
    </div>

    <!-- Flash -->
    <c:if test="${not empty flashMessage}">
        <div class="alert alert-success bg-success bg-opacity-10 border border-success border-opacity-25 text-success rounded-3 alert-dismissible fade show mb-4" role="alert">
            <i class="bi bi-stars me-2"></i> ${flashMessage}
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- KPI Stats -->
    <div class="row g-3 mb-4">
        <div class="col-xl-3 col-sm-6">
            <div class="stat-card" style="border-left: 3px solid rgba(99,102,241,0.5);">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-muted small mb-1 fw-bold text-uppercase" style="letter-spacing:1px;">Total Tickets</p>
                        <h2 class="display-5 fw-bold mb-0">${totalComplaints}</h2>
                    </div>
                    <div class="stat-icon bg-primary bg-opacity-10 text-primary"><i class="bi bi-box-seam-fill"></i></div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-sm-6">
            <div class="stat-card" style="border-left: 3px solid rgba(245,158,11,0.5);">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-muted small mb-1 fw-bold text-uppercase" style="letter-spacing:1px;">Open</p>
                        <h2 class="display-5 fw-bold mb-0 text-warning">${openComplaints}</h2>
                    </div>
                    <div class="stat-icon bg-warning bg-opacity-10 text-warning"><i class="bi bi-hourglass-split"></i></div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-sm-6">
            <div class="stat-card" style="border-left: 3px solid rgba(59,130,246,0.5);">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-muted small mb-1 fw-bold text-uppercase" style="letter-spacing:1px;">In Progress</p>
                        <h2 class="display-5 fw-bold mb-0 text-info">${inProgressComplaints}</h2>
                    </div>
                    <div class="stat-icon bg-info bg-opacity-10 text-info"><i class="bi bi-gear-fill"></i></div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-sm-6">
            <div class="stat-card" style="border-left: 3px solid rgba(16,185,129,0.5);">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-muted small mb-1 fw-bold text-uppercase" style="letter-spacing:1px;">Closed</p>
                        <h2 class="display-5 fw-bold mb-0 text-success">${closedComplaints}</h2>
                    </div>
                    <div class="stat-icon bg-success bg-opacity-10 text-success"><i class="bi bi-check-circle-fill"></i></div>
                </div>
            </div>
        </div>
    </div>

    <!-- Charts Section -->
    <div class="row g-4 mb-4">
        <div class="col-lg-5">
            <div class="glass-card p-4 h-100">
                <h5 class="fw-bold mb-1">Status Breakdown</h5>
                <p class="text-muted small mb-4">Distribution of ticket statuses</p>
                <div style="height: 270px; position: relative;">
                    <canvas id="statusPieChart"></canvas>
                </div>
            </div>
        </div>
        <div class="col-lg-7">
            <div class="glass-card p-4 h-100">
                <h5 class="fw-bold mb-1">Ticket Volume</h5>
                <p class="text-muted small mb-4">New tickets created in the last 7 days</p>
                <div style="height: 270px; position: relative;">
                    <canvas id="trendLineChart"></canvas>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick links row -->
    <div class="row g-4">
        <div class="col-md-6">
            <a href="${pageContext.request.contextPath}/tickets" class="text-decoration-none">
                <div class="glass-card p-4 d-flex align-items-center gap-3" style="border-left: 3px solid rgba(99,102,241,0.5);">
                    <div class="stat-icon bg-primary bg-opacity-10 text-primary" style="margin-bottom:0; flex-shrink:0;"><i class="bi bi-ticket-detailed-fill"></i></div>
                    <div>
                        <h6 class="fw-bold mb-1">View Active Tickets</h6>
                        <p class="text-muted small mb-0">Browse, search and filter all tickets</p>
                    </div>
                    <i class="bi bi-arrow-right ms-auto text-muted"></i>
                </div>
            </a>
        </div>
        <div class="col-md-6">
            <a href="${pageContext.request.contextPath}/submit" class="text-decoration-none">
                <div class="glass-card p-4 d-flex align-items-center gap-3" style="border-left: 3px solid rgba(139,92,246,0.5);">
                    <div class="stat-icon bg-opacity-10 text-primary" style="margin-bottom:0; flex-shrink:0; background: rgba(139,92,246,0.1); color:#a78bfa !important;"><i class="bi bi-plus-circle-fill"></i></div>
                    <div>
                        <h6 class="fw-bold mb-1">Submit a New Ticket</h6>
                        <p class="text-muted small mb-0">Create a new complaint or issue</p>
                    </div>
                    <i class="bi bi-arrow-right ms-auto text-muted"></i>
                </div>
            </a>
        </div>
    </div>

    </div><!-- /position-relative -->
</div><!-- /main-content -->

<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js" crossorigin="anonymous"></script>
<script>
    Chart.defaults.color = '#94a3b8';
    Chart.defaults.font.family = "'Outfit', sans-serif";

    const statusPieCtx = document.getElementById('statusPieChart');
    if (statusPieCtx) {
        new Chart(statusPieCtx, {
            type: 'doughnut',
            data: {
                labels: ['Open', 'In Progress', 'Closed'],
                datasets: [{
                    data: [${openComplaints}, ${inProgressComplaints}, ${closedComplaints}],
                    backgroundColor: ['rgba(251,191,36,0.85)', 'rgba(129,140,248,0.85)', 'rgba(52,211,153,0.85)'],
                    borderColor: ['#1e293b'],
                    borderWidth: 4,
                    hoverOffset: 6
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '72%',
                plugins: {
                    legend: { position: 'bottom', labels: { usePointStyle: true, padding: 20, font: { size: 13 } } },
                    tooltip: { backgroundColor: 'rgba(15,23,42,0.95)', padding: 14, cornerRadius: 10 }
                }
            }
        });
    }

    const trendLineCtx = document.getElementById('trendLineChart');
    if (trendLineCtx) {
        new Chart(trendLineCtx, {
            type: 'line',
            data: {
                labels: ${dailyLabelsJson},
                datasets: [{
                    label: 'New Tickets',
                    data: ${dailyValuesJson},
                    fill: true,
                    borderColor: '#8b5cf6',
                    backgroundColor: (context) => {
                        const ctx = context.chart.ctx;
                        const gradient = ctx.createLinearGradient(0, 0, 0, 220);
                        gradient.addColorStop(0, 'rgba(139,92,246,0.45)');
                        gradient.addColorStop(1, 'rgba(139,92,246,0.0)');
                        return gradient;
                    },
                    borderWidth: 3,
                    tension: 0.45,
                    cubicInterpolationMode: 'monotone',
                    pointBackgroundColor: '#8b5cf6',
                    pointBorderColor: '#1e293b',
                    pointBorderWidth: 2,
                    pointRadius: 5,
                    pointHoverRadius: 7
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    x: { grid: { color: 'rgba(148,163,184,0.05)' } },
                    y: { beginAtZero: true, grid: { color: 'rgba(148,163,184,0.05)' }, ticks: { stepSize: 1 } }
                },
                plugins: {
                    legend: { display: false },
                    tooltip: { backgroundColor: 'rgba(15,23,42,0.95)', padding: 14, cornerRadius: 10, displayColors: false }
                }
            }
        });
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
