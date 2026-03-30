<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en" data-bs-theme="dark">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Active Tickets - ResolveIt</title>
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
        <a href="${pageContext.request.contextPath}/tickets" class="nav-link-sidebar active">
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
    <div class="blob-2" style="width: 500px; height: 500px; bottom: -100px; right: -100px; border-radius: 50%; position: fixed; z-index: 0;"></div>
    <div class="position-relative" style="z-index: 1;">

    <!-- Page Header -->
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-3">
        <div>
            <h2 class="fw-bold mb-1">Active Tickets</h2>
            <p class="text-muted small mb-0">Browse, search and manage all complaint tickets.</p>
        </div>
        <a href="${pageContext.request.contextPath}/submit" class="btn btn-primary-custom">
            <i class="bi bi-plus-circle me-2"></i>New Ticket
        </a>
    </div>

    <!-- Summary badges -->
    <div class="d-flex gap-2 flex-wrap mb-4">
        <span class="badge rounded-pill px-3 py-2" style="background:rgba(255,255,255,0.05); color:#94a3b8; font-size:0.8rem;">
           Total: <strong class="text-white ms-1">${totalComplaints}</strong>
        </span>
        <span class="badge rounded-pill px-3 py-2 badge-open">Open: ${openComplaints}</span>
        <span class="badge rounded-pill px-3 py-2 badge-progress">In Progress: ${inProgressComplaints}</span>
        <span class="badge rounded-pill px-3 py-2 badge-closed">Closed: ${closedComplaints}</span>
    </div>

    <!-- Flash Message -->
    <c:if test="${not empty flashMessage}">
        <div class="alert alert-success bg-success bg-opacity-10 border border-success border-opacity-25 text-success rounded-3 alert-dismissible fade show mb-4">
            <i class="bi bi-check-circle-fill me-2"></i> ${flashMessage}
            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- Tickets Table Card -->
    <div class="glass-card p-4">
        <div class="d-flex flex-column flex-md-row justify-content-between align-items-md-center mb-4 gap-3">
            <div class="d-flex gap-2 flex-wrap">
                <input id="searchInput" type="text" class="form-control form-control-custom form-control-sm" placeholder="Search by name or subject..." oninput="filterComplaints()" style="width: 220px;" />
                <select id="statusFilter" class="form-select form-control-custom form-select-sm" onchange="filterComplaints()" style="width: 140px;">
                    <option value="">All Status</option>
                    <option value="Open">Open</option>
                    <option value="In Progress">In Progress</option>
                    <option value="Closed">Closed</option>
                </select>
            </div>
        </div>

        <c:if test="${empty complaints}">
            <div class="text-center py-5 my-3">
                <i class="bi bi-inbox fs-1 text-muted opacity-50"></i>
                <h5 class="text-muted mt-3">No tickets found</h5>
                <p class="small text-muted mb-3">You're all caught up! No complaints to show.</p>
                <a href="${pageContext.request.contextPath}/submit" class="btn btn-primary-custom btn-sm">Submit a Ticket</a>
            </div>
        </c:if>

        <c:if test="${not empty complaints}">
            <div class="table-responsive">
                <table id="complaintsTable" class="table table-custom align-middle mb-0">
                    <thead>
                    <tr>
                        <th style="width: 60px;">ID</th>
                        <th>User Info</th>
                        <th style="width: 38%;">Issue Details</th>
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
                                <div class="fw-bold mb-1 text-truncate" style="max-width: 280px;" title="${c.subject}">${c.subject}</div>
                                <div class="small text-muted text-truncate" style="max-width: 280px;" title="${c.description}">${c.description}</div>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${c.status == 'Open'}"><span class="badge-status badge-open">Open</span></c:when>
                                    <c:when test="${c.status == 'In Progress'}"><span class="badge-status badge-progress">In Progress</span></c:when>
                                    <c:when test="${c.status == 'Closed'}"><span class="badge-status badge-closed">Closed</span></c:when>
                                    <c:otherwise><span class="badge bg-secondary">${c.status}</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td class="small text-muted">
                                <span title="Updated: ${c.updatedAt}">${c.createdAt.toString().substring(0, 10)}</span>
                            </td>
                            <c:if test="${sessionScope.userRole == 'Admin'}">
                                <td class="text-end">
                                    <form method="get" action="${pageContext.request.contextPath}/tickets" class="d-flex justify-content-end gap-2 align-items-center mb-0">
                                        <input type="hidden" name="action" value="updateStatus" />
                                        <input type="hidden" name="id" value="${c.id}" />
                                        <select class="form-select form-control-custom form-select-sm py-1" name="status" style="width: 130px;">
                                            <option value="Open" ${c.status == 'Open' ? 'selected' : ''}>Open</option>
                                            <option value="In Progress" ${c.status == 'In Progress' ? 'selected' : ''}>In Progress</option>
                                            <option value="Closed" ${c.status == 'Closed' ? 'selected' : ''}>Closed</option>
                                        </select>
                                        <button type="submit" class="btn btn-primary-custom btn-sm py-1 px-2" title="Update Status">
                                            <i class="bi bi-check2"></i>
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

<script>
    function filterComplaints() {
        var input = document.getElementById('searchInput').value.toLowerCase();
        var statusFilter = document.getElementById('statusFilter').value;
        var table = document.getElementById('complaintsTable');
        if (!table) return;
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
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.1/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>
