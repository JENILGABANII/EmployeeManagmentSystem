<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="com.emp.Employee" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%@ page import="com.Dbconnection.Dbconnection" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Attendance - Heally Your Finnily Web Application</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-primary: #f1f5f9;
            --bg-secondary: #ffffff;
            --text-primary: #0f172a;
            --text-secondary: #475569;
            --accent-blue: #3b82f6;
            --accent-green: #10b981;
            --accent-red: #ef4444;
            --accent-orange: #f59e0b;
            --border-light: #e2e8f0;
            --shadow-sm: 0 1px 2px 0 rgba(0, 0, 0, 0.05);
            --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-lg: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
        }
        * { font-family: 'Inter', sans-serif; }
        body { background: var(--bg-primary); color: var(--text-primary); line-height: 1.6; min-height: 100vh; margin: 0; padding: 0; }
        .sidebar { background: var(--bg-secondary); height: 100vh; position: fixed; width: 260px; padding: 0; left: 0; top: 0; box-shadow: var(--shadow-md); z-index: 1000; overflow-y: auto; border-right: 1px solid var(--border-light); }
        .sidebar-nav { padding: 1rem 0; }
        .sidebar .nav-link { color: var(--text-secondary); padding: 0.75rem 1.5rem; border-radius: 0 1rem 1rem 0; margin: 0 0.5rem 0.25rem 0.5rem; transition: all 0.2s ease; font-weight: 500; display: flex; align-items: center; text-decoration: none; }
        .sidebar .nav-link i { width: 20px; margin-right: 12px; font-size: 1.1rem; color: var(--accent-blue); }
        .sidebar .nav-link:hover, .sidebar .nav-link.active { background: var(--accent-blue); color: white; margin-left: 0; }
        .main-content { margin-left: 260px; padding: 2rem; transition: margin-left 0.3s ease; background: var(--bg-primary); min-height: 100vh; }
        .navbar-top { background: var(--bg-secondary); box-shadow: var(--shadow-sm); padding: 1rem 2rem; border-radius: 1rem; margin-bottom: 2rem; border: 1px solid var(--border-light); display: flex; justify-content: space-between; align-items: center; }
        .navbar-top h1 { font-size: 1.25rem; font-weight: 600; margin: 0; color: var(--text-primary); }
        .navbar-top .nav-actions { display: flex; align-items: center; gap: 1rem; }
        .navbar-top .nav-actions span { font-size: 0.875rem; color: var(--text-secondary); }
        .navbar-top .btn-logout { background: none; border: 1px solid var(--border-light); color: var(--text-secondary); padding: 0.5rem 1rem; border-radius: 0.5rem; font-size: 0.875rem; text-decoration: none; display: inline-flex; align-items: center; }
        .navbar-top .btn-logout:hover { background: var(--accent-blue); color: white; border-color: var(--accent-blue); text-decoration: none; }
        .section-card { background: var(--bg-secondary); border-radius: 1.5rem; padding: 2rem; margin-bottom: 2rem; box-shadow: var(--shadow-md); border: 1px solid var(--border-light); }
        .section-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 1.5rem; padding-bottom: 1rem; border-bottom: 1px solid var(--border-light); }
        .section-header h3 { margin: 0; color: var(--text-primary); }
        .search-form { display: flex; gap: 0.5rem; align-items: center; }
        .search-form input { border-radius: 0.75rem; border: 1px solid var(--border-light); padding: 0.5rem 1rem; background: rgba(255,255,255,0.8); color: var(--text-primary); flex: 1; }
        .search-form input:focus { border-color: var(--accent-blue); box-shadow: 0 0 0 0.25rem rgba(59, 130, 246, 0.25); }
        .btn-custom-secondary { border: 1px solid var(--border-light); border-radius: 0.75rem; padding: 0.75rem 1.75rem; font-weight: 500; color: var(--text-primary); background: rgba(255,255,255,0.8); transition: all 0.3s ease; text-decoration: none; display: inline-block; }
        .btn-custom-secondary:hover { background: var(--accent-blue); color: white; border-color: var(--accent-blue); text-decoration: none; }
        .btn-refresh { background: var(--accent-blue); color: white; border: none; border-radius: 0.75rem; padding: 0.5rem 1rem; font-weight: 500; margin-right: 0.5rem; }
        .btn-refresh:hover { background: #2563eb; color: white; }
        .table-attendance th { background: rgba(59, 130, 246, 0.1); color: var(--text-primary); border: none; }
        .table-attendance td { border-color: var(--border-light); color: var(--text-secondary); vertical-align: middle; }
        .badge-present { background: #d1fae5; color: #065f46; }
        .badge-absent { background: #fee2e2; color: #991b1b; }
        .badge-half { background: #fef3c7; color: #92400e; }
        .badge-off { background: #f1f5f9; color: #475569; }
        .off-day { background-color: #f8f9fa; opacity: 0.7; }
        .auto-refresh-indicator { font-size: 0.875rem; color: var(--accent-green); }
        .logo-circle { width: 32px; height: 32px; border-radius: 50%; background: var(--accent-blue); color: white; display: flex; align-items: center; justify-content: center; font-size: 0.875rem; font-weight: 600; margin-right: 0.5rem; }
        .stats-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 1rem; margin-bottom: 2rem; }
        .stat-card { background: var(--bg-secondary); border-radius: 1rem; padding: 1.5rem; text-align: center; box-shadow: var(--shadow-sm); border: 1px solid var(--border-light); }
        .stat-icon { font-size: 2rem; margin-bottom: 0.5rem; }
        .stat-number { font-size: 2rem; font-weight: 700; color: var(--text-primary); }
        .stat-label { color: var(--text-secondary); font-size: 0.875rem; }
        .stat-present .stat-icon { color: var(--accent-green); }
        .stat-absent .stat-icon { color: var(--accent-red); }
        .stat-half .stat-icon { color: var(--accent-orange); }
        .stat-off .stat-icon { color: var(--text-secondary); }
        @media (max-width: 992px) { .sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-light); } .main-content { margin-left: 0; padding: 1rem; } }
    </style>
</head>
<body>
    <%
        HttpSession sess = request.getSession(false);
        if (sess == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        Employee user = (Employee) sess.getAttribute("employee");
        if (user == null || !"ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        pageContext.setAttribute("user", user);

        List<Map<String, Object>> history = fetchAttendanceHistory(true);
        pageContext.setAttribute("history", history);

        // Calculate stats
        int presentCount = 0, absentCount = 0, halfCount = 0, offCount = 0;
        for (Map<String, Object> record : history) {
            String status = (String) record.get("status");
            if ("Present".equals(status)) presentCount++;
            else if ("Absent".equals(status)) absentCount++;
            else if ("Half Day".equals(status)) halfCount++;
            else if (status != null && status.contains("Off")) offCount++;
        }
        pageContext.setAttribute("presentCount", presentCount);
        pageContext.setAttribute("absentCount", absentCount);
        pageContext.setAttribute("halfCount", halfCount);
        pageContext.setAttribute("offCount", offCount);
        pageContext.setAttribute("totalRecords", history.size());
    %>

    <%!
    private List<Map<String, Object>> fetchAttendanceHistory(boolean isAdmin) {
        List<Map<String, Object>> history = new ArrayList<>();
        String sql = "SELECT a.*, e.name as emp_name, e.email FROM attendance a JOIN employees e ON a.employee_id = e.id WHERE e.role = 'EMPLOYEE' ORDER BY a.attendance_date DESC, a.created_at DESC LIMIT 50";

        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql);
             ResultSet rs = pstmt.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("id", rs.getInt("id"));
                row.put("empId", rs.getInt("employee_id"));
                row.put("empName", rs.getString("emp_name"));
                row.put("email", rs.getString("email"));
                row.put("date", rs.getDate("attendance_date"));
                row.put("status", rs.getString("status"));
                row.put("notes", rs.getString("notes"));
                row.put("createdAt", rs.getTimestamp("created_at"));
                history.add(row);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return history;
    }
    %>

    <!-- Sidebar Navigation (Admin-specific) -->
    <nav class="sidebar">
        <div class="sidebar-nav">
            <a class="nav-link" href="${pageContext.request.contextPath}/adminDashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/adminPanel"><i class="fas fa-users"></i> Manage Employees</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/admin-leaves"><i class="fas fa-calendar-check"></i> Leave Approvals</a>
            <a class="nav-link active" href="${pageContext.request.contextPath}/adminAttendance"><i class="fas fa-clock"></i> Attendance</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="fas fa-power-off"></i> Logout</a>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="main-content">
        <header class="navbar-top">
            <div>
                <div class="d-flex align-items-center mb-2">
                    <div class="logo-circle">H</div>
                    <h1 class="mb-0">Heally Your Finnily Web Application</h1>
                </div>
                <small class="text-secondary">Admin Attendance Management</small>
            </div>
            <div class="nav-actions">
                <span>ID: ${user.id} | Role: ADMIN | Total Records: ${totalRecords}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn-logout">
                    <i class="fas fa-power-off me-1"></i> Logout
                </a>
            </div>
        </header>

        <!-- Attendance Summary Stats -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-chart-bar me-2" style="color: var(--accent-blue);"></i>Attendance Summary</h3>
            </div>
            <div class="stats-grid">
                <div class="stat-card stat-present">
                    <i class="fas fa-check-circle stat-icon"></i>
                    <div class="stat-number">${presentCount}</div>
                    <div class="stat-label">Present</div>
                </div>
                <div class="stat-card stat-absent">
                    <i class="fas fa-times-circle stat-icon"></i>
                    <div class="stat-number">${absentCount}</div>
                    <div class="stat-label">Absent</div>
                </div>
                <div class="stat-card stat-half">
                    <i class="fas fa-clock stat-icon"></i>
                    <div class="stat-number">${halfCount}</div>
                    <div class="stat-label">Half Day</div>
                </div>
                <div class="stat-card stat-off">
                    <i class="fas fa-calendar-alt stat-icon"></i>
                    <div class="stat-number">${offCount}</div>
                    <div class="stat-label">Off/Leave</div>
                </div>
            </div>
        </section>

        <!-- Attendance List Section -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-history me-2" style="color: var(--accent-blue);"></i>All Employees Attendance History</h3>
                <div class="search-form">
                    <input type="text" id="searchInput" class="form-control" placeholder="Search by name, email, or status..." style="width: 250px;">
                    <button id="refreshBtn" class="btn btn-refresh" onclick="location.reload();">Refresh</button>
                    <span class="auto-refresh-indicator">Page refreshes on reload</span>
                </div>
            </div>

            <div class="table-responsive">
                <table class="table table-attendance table-hover" id="attendanceTable">
                    <thead>
                        <tr>
                            <th><input type="checkbox" id="selectAll"></th>
                            <th>Record ID</th>
                            <th>Employee ID</th>
                            <th>Employee Name</th>
                            <th>Email</th>
                            <th>Date</th>
                            <th>Status</th>
                            <th>Notes</th>
                            <th>Marked On</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty history}">
                                <tr>
                                    <td colspan="9" class="text-center text-muted">No attendance records found.</td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="record" items="${history}">
                                    <tr class="${fn:contains(record.status, 'Off') ? 'off-day' : ''}">
                                        <td><input type="checkbox" class="row-checkbox"></td>
                                        <td>${record.id}</td>
                                        <td>${record.empId}</td>
                                        <td>${record.empName}</td>
                                        <td>${record.email}</td>
                                        <td><fmt:formatDate value="${record.date}" pattern="dd-MM-yyyy"/></td>
                                        <td><span class="badge badge-${record.status == 'Present' ? 'present' : record.status == 'Absent' ? 'absent' : record.status == 'Half Day' ? 'half' : 'off'}">${record.status}</span></td>
                                        <td>${record.notes != null ? record.notes : '(No Notes)'}</td>
                                        <td><fmt:formatDate value="${record.createdAt}" pattern="dd-MM-yyyy HH:mm:ss"/></td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
                <small class="text-muted">Note: Updates when page is refreshed. Total Records: ${totalRecords}</small>
            </div>
        </section>

        <!-- Navigation -->
        <div class="d-flex justify-content-center gap-2 mb-4">
            <a href="${pageContext.request.contextPath}/adminPanel" class="btn btn-custom-secondary">Back to Admin Panel</a>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-custom-secondary">Logout</a>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        // Select all checkboxes
        document.getElementById('selectAll').addEventListener('change', function(e) {
            document.querySelectorAll('.row-checkbox').forEach(function(cb) { cb.checked = e.target.checked; });
        });

        // Client-side search filter (basic, on page load)
        document.getElementById('searchInput').addEventListener('input', function(e) {
            const searchTerm = e.target.value.toLowerCase();
            const rows = document.querySelectorAll('tbody tr');
            let visibleCount = 0;
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                if (text.includes(searchTerm)) {
                    row.style.display = '';
                    visibleCount++;
                } else {
                    row.style.display = 'none';
                }
            });
            // Update total records display if needed
            const totalSpan = document.querySelector('.text-muted span:last-child');
            if (totalSpan) totalSpan.textContent = visibleCount;
        });
    </script>
</body>
</html>