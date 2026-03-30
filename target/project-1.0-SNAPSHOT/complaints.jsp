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
    <!-- Custom Premium Styles -->
    <link href="${pageContext.request.contextPath}/styles.css" rel="stylesheet" />
    <style>
        .dashboard-container {
            position: relative;
            z-index: 1;
        }
        .bg-decorative-1 {
            position: absolute; width: 400px; height: 400px; background: rgba(99,102,241,0.1); filter: blur(80px); top: -100px; left: -100px; z-index: 0; border-radius: 50%;
        }
        .bg-decorative-2 {
            position: absolute; width: 500px; height: 500px; background: rgba(16,185,129,0.05); filter: blur(80px); bottom: -100px; right: -100px; z-index: 0; border-radius: 50%;
        }
        /* Dashboard specific stat cards */
        .stat-card {
            background: rgba(30, 41, 59, 0.6);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.05);
            border-radius: 16px;
            padding: 1.5rem;
            transition: transform 0.3s ease;
        }
        .stat-card:hover { transform: translateY(-3px); }
        .stat-icon {
            width: 48px; height: 48px; border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.5rem; margin-bottom: 1rem;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark navbar-custom sticky-top">
    <div class="container-fluid px-4">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="bi bi-stars text-primary"></i> ResolveIt
        </a>
        <button class="navbar-toggler border-0" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-center">
                <li class="nav-item me-3">
                    <span class="text-muted small">Signed in as <strong class="text-white">${sessionScope.user}</strong></span>
                </li>
                <li class="nav-item">
                    <a class="btn btn-outline-custom btn-sm border-danger text-danger" href="${pageContext.request.contextPath}/logout">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="bg-decorative-1 fixed-top blob-1" style="width: 400px; height: 400px; top: -100px; left: -100px; border-radius: 50%;"></div>
<div class="bg-decorative-2 fixed-bottom blob-2" style="width: 500px; height: 500px; bottom: -100px; right: -100px; border-radius: 50%;"></div>

<div class="container-fluid px-4 py-4 dashboard-container animate-fade-in">
    
    <!-- Stats Row -->
    <div class="row g-3 mb-4">
        <div class="col-xl-3 col-sm-6">
            <div class="stat-card border-primary border-opacity-25 h-100">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-muted small mb-1 fw-bold text-uppercase">Total</p>
                        <h2 class="display-5 fw-bold mb-0">${totalComplaints}</h2>
                    </div>
                    <div class="stat-icon bg-primary bg-opacity-10 text-primary"><i class="bi bi-box-seam-fill"></i></div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-sm-6">
            <div class="stat-card border-warning border-opacity-25 h-100">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-muted small mb-1 fw-bold text-uppercase">Open</p>
                        <h2 class="display-5 fw-bold mb-0 text-warning">${openComplaints}</h2>
                    </div>
                    <div class="stat-icon bg-warning bg-opacity-10 text-warning"><i class="bi bi-hourglass-split"></i></div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-sm-6">
            <div class="stat-card border-info border-opacity-25 h-100">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-muted small mb-1 fw-bold text-uppercase">In Progress</p>
                        <h2 class="display-5 fw-bold mb-0 text-info">${inProgressComplaints}</h2>
                    </div>
                    <div class="stat-icon bg-info bg-opacity-10 text-info"><i class="bi bi-gear-fill"></i></div>
                </div>
            </div>
        </div>
        <div class="col-xl-3 col-sm-6">
            <div class="stat-card border-success border-opacity-25 h-100">
                <div class="d-flex justify-content-between align-items-start">
                    <div>
                        <p class="text-muted small mb-1 fw-bold text-uppercase">Closed</p>
                        <h2 class="display-5 fw-bold mb-0 text-success">${closedComplaints}</h2>
                    </div>
                    <div class="stat-icon bg-success bg-opacity-10 text-success"><i class="bi bi-check-circle-fill"></i></div>
                </div>
            </div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="row g-4 mb-4">
        <div class="col-lg-5">
            <div class="glass-card p-4 h-100">
                <h5 class="fw-bold mb-4">Status Distribution</h5>
                <div style="height: 250px; position: relative;">
                    <canvas id="statusPieChart"></canvas>
                </div>
            </div>
        </div>
        <div class="col-lg-7">
            <div class="glass-card p-4 h-100">
                <h5 class="fw-bold mb-4">Volume Trend (7 Days)</h5>
                <div style="height: 250px; position: relative;">
                    <canvas id="trendLineChart"></canvas>
                </div>
            </div>
        </div>
    </div>

    <!-- Alerts -->
    <c:if test="${not empty flashMessage}">
        <div class="alert alert-success bg-success bg-opacity-10 border border-success border-opacity-25 text-success rounded-3 shadow-sm alert-dismissible fade show" role="alert">
            <i class="bi bi-stars me-2"></i> ${flashMessage}
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <c:if test="${not empty notifications}">
        <div class="glass-card p-3 mb-4 border-info border-opacity-25">
            <h6 class="text-info fw-bold mb-2"><i class="bi bi-bell-fill me-2"></i> Recent Notifications</h6>
            <ul class="mb-0 small text-muted list-unstyled">
                <c:forEach var="note" items="${notifications}">
                    <li class="mb-1 py-1 border-bottom border-light border-opacity-10 last-child-no-border">${note}</li>
                </c:forEach>
            </ul>
        </div>
    </c:if>

    <div class="row g-4">
        <!-- New Complaint Form -->
        <div class="col-xl-4">
            <div class="glass-card p-4 h-100">
                <h4 class="fw-bold mb-1">New Ticket</h4>
                <p class="text-muted small mb-4">Submit a new issue on behalf of a user.</p>
                
                <c:if test="${not empty error}">
                    <div class="alert alert-danger bg-danger bg-opacity-10 border border-danger border-opacity-25 text-danger px-3 py-2 rounded-3 small">
                        ${error}
                    </div>
                </c:if>
                
                <form method="post" action="${pageContext.request.contextPath}/complaints">
                    <div class="mb-3">
                        <label for="userName" class="form-label">User Name *</label>
                        <input type="text" class="form-control form-control-custom" id="userName" name="userName" required />
                    </div>
                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control form-control-custom" id="email" name="email" placeholder="user@example.com" />
                    </div>
                    <div class="mb-3">
                        <label for="subject" class="form-label">Subject *</label>
                        <input type="text" class="form-control form-control-custom" id="subject" name="subject" required />
                    </div>
                    <div class="mb-4">
                        <label for="description" class="form-label">Description *</label>
                        <textarea class="form-control form-control-custom" id="description" name="description" rows="4" required placeholder="Detailed description..."></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary-custom w-100">Submit Ticket</button>
                </form>
            </div>
        </div>

        <!-- Complaints Table -->
        <div class="col-xl-8">
            <div class="glass-card p-4 h-100 d-flex flex-column">
                <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 gap-3">
                    <div>
                        <h4 class="fw-bold mb-1">Active Tickets</h4>
                        <p class="text-muted small mb-0">Manage and update user complaints.</p>
                    </div>
                    <div class="d-flex gap-2">
                        <input id="searchInput" type="text" class="form-control form-control-custom form-control-sm" placeholder="Search..." oninput="filterComplaints()" style="width: 200px;" />
                        <select id="statusFilter" class="form-select form-control-custom form-select-sm" onchange="filterComplaints()" style="width: 130px;">
                            <option value="">All Status</option>
                            <option value="Open">Open</option>
                            <option value="In Progress">In Progress</option>
                            <option value="Closed">Closed</option>
                        </select>
                    </div>
                </div>

                <div class="flex-grow-1 overflow-auto">
                    <c:if test="${empty complaints}">
                        <div class="text-center py-5">
                            <div class="display-1 text-muted opacity-25 mb-3"><i class="bi bi-inbox fs-1"></i></div>
                            <h5 class="text-muted">No tickets found</h5>
                            <p class="small text-muted mb-0">You're all caught up!</p>
                        </div>
                    </c:if>

                    <c:if test="${not empty complaints}">
                        <div class="table-responsive">
                            <table id="complaintsTable" class="table table-custom align-middle mb-0">
                                <thead>
                                <tr>
                                    <th style="width: 60px;">ID</th>
                                    <th>User Info</th>
                                    <th style="width: 35%;">Issue Details</th>
                                    <th>Status</th>
                                    <th>Date</th>
                                    <c:if test="${sessionScope.userRole == 'Admin'}">
                                        <th class="text-end">Action</th>
                                    </c:if>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="c" items="${complaints}">
                                    <tr>
                                        <td class="text-muted">#${c.id}</td>
                                        <td>
                                            <div class="fw-bold">${c.userName}</div>
                                            <div class="small text-muted">${c.email}</div>
                                        </td>
                                        <td>
                                            <div class="fw-bold mb-1 text-truncate" style="max-width: 250px;" title="${c.subject}">${c.subject}</div>
                                            <div class="small text-muted text-truncate" style="max-width: 250px;" title="${c.description}">${c.description}</div>
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${c.status == 'Open'}"><span class="badge badge-status badge-open">Open</span></c:when>
                                                <c:when test="${c.status == 'In Progress'}"><span class="badge badge-status badge-progress">In Progress</span></c:when>
                                                <c:when test="${c.status == 'Closed'}"><span class="badge badge-status badge-closed">Closed</span></c:when>
                                                <c:otherwise><span class="badge badge-status bg-secondary">${c.status}</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="small text-muted">
                                            <span title="Updated: ${c.updatedAt}">${c.createdAt.toString().substring(0, 10)}</span>
                                        </td>
                                        <c:if test="${sessionScope.userRole == 'Admin'}">
                                            <td class="text-end">
                                                <form method="get" action="${pageContext.request.contextPath}/complaints" class="d-flex justify-content-end gap-2 align-items-center mb-0">
                                                    <input type="hidden" name="action" value="updateStatus" />
                                                    <input type="hidden" name="id" value="${c.id}" />
                                                    <select class="form-select form-control-custom form-select-sm py-1" name="status" style="width: 120px;">
                                                        <option value="Open" ${c.status == 'Open' ? 'selected' : ''}>Open</option>
                                                        <option value="In Progress" ${c.status == 'In Progress' ? 'selected' : ''}>In Progress</option>
                                                        <option value="Closed" ${c.status == 'Closed' ? 'selected' : ''}>Closed</option>
                                                    </select>
                                                    <button type="submit" class="btn btn-outline-custom p-1" title="Update Status">
                                                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="20 6 9 17 4 12"></polyline></svg>
                                                    </button>
                                                </form>
                                            </td>
                                        </c:if>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    function filterComplaints() {
        var input = document.getElementById('searchInput').value.toLowerCase();
        var statusFilter = document.getElementById('statusFilter').value;
        var table = document.getElementById('complaintsTable');
        if(!table) return;
        
        var rows = table.getElementsByTagName('tbody')[0].getElementsByTagName('tr');

        for (var i = 0; i < rows.length; i++) {
            var cells = rows[i].getElementsByTagName('td');
            var name = cells[1].innerText.toLowerCase();
            var subjectDesc = cells[2].innerText.toLowerCase();
            var statusBadge = cells[3].innerText.trim();

            var matchText = name.includes(input) || subjectDesc.includes(input);
            var matchStatus = statusFilter === '' || statusBadge === statusFilter;

            rows[i].style.display = (matchText && matchStatus) ? '' : 'none';
        }
    }
</script>
<!-- Chart.js -->
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js" crossorigin="anonymous"></script>
<script>
    // Customize Chart.js defaults for dark theme
    Chart.defaults.color = '#94a3b8';
    Chart.defaults.font.family = "'Inter', sans-serif";
    
    // Status Pie Chart
    const statusPieCtx = document.getElementById('statusPieChart');
    if (statusPieCtx) {
        new Chart(statusPieCtx, {
            type: 'doughnut',
            data: {
                labels: ['Open', 'In Progress', 'Closed'],
                datasets: [{
                    data: [${openComplaints}, ${inProgressComplaints}, ${closedComplaints}],
                    backgroundColor: ['#fbbf24', '#3b82f6', '#10b981'],
                    borderColor: ['#1e293b', '#1e293b', '#1e293b'],
                    borderWidth: 4,
                    hoverOffset: 4
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                cutout: '70%',
                plugins: {
                    legend: { position: 'bottom', labels: { usePointStyle: true, padding: 20 } },
                    tooltip: { backgroundColor: 'rgba(15, 23, 42, 0.9)', padding: 12, cornerRadius: 8 }
                }
            }
        });
    }

    // Trend Line Chart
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
                        const gradient = ctx.createLinearGradient(0, 0, 0, 200);
                        gradient.addColorStop(0, 'rgba(139, 92, 246, 0.4)');
                        gradient.addColorStop(1, 'rgba(139, 92, 246, 0.0)');
                        return gradient;
                    },
                    borderWidth: 3,
                    tension: 0.45,
                    pointBackgroundColor: '#8b5cf6',
                    pointBorderColor: '#1e293b',
                    pointBorderWidth: 2,
                    pointRadius: 4,
                    pointHoverRadius: 6,
                    cubicInterpolationMode: 'monotone'
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    x: { grid: { color: 'rgba(148, 163, 184, 0.05)', drawBorder: false } },
                    y: { 
                        beginAtZero: true, 
                        grid: { color: 'rgba(148, 163, 184, 0.05)', drawBorder: false },
                        ticks: { stepSize: 1 } 
                    }
                },
                plugins: {
                    legend: { display: false },
                    tooltip: { backgroundColor: 'rgba(15, 23, 42, 0.9)', padding: 12, cornerRadius: 8, displayColors: false }
                }
            }
        });
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
