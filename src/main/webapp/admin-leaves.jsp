<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page import="com.emp.Employee" %>
<%@ page import="com.Dbconnection.Dbconnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.util.HashMap" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel - Leave Approvals</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-primary: #f8f4f0;
            --bg-secondary: #fff8f0;
            --text-primary: #8b4513;
            --text-secondary: #a0522d;
            --accent-warm: #cd853f;
            --accent-green: #228b22;
            --accent-orange: #d2691e;
            --accent-red: #b22222;
            --border-light: #f5deb3;
            --shadow-sm: 0 1px 3px 0 rgba(139, 69, 19, 0.1), 0 1px 2px 0 rgba(139, 69, 19, 0.05);
            --shadow-md: 0 4px 6px -1px rgba(139, 69, 19, 0.1), 0 2px 4px -1px rgba(139, 69, 19, 0.05);
            --shadow-lg: 0 10px 15px -3px rgba(139, 69, 19, 0.1), 0 4px 6px -2px rgba(139, 69, 19, 0.05);
        }
        * {
            font-family: 'Inter', sans-serif;
        }
        body {
            background: var(--bg-primary);
            color: var(--text-primary);
            line-height: 1.6;
            min-height: 100vh;
            margin: 0;
            padding: 0;
        }
        .sidebar {
            background: var(--bg-secondary);
            height: 100vh;
            position: fixed;
            width: 260px;
            padding: 0;
            left: 0;
            top: 0;
            box-shadow: var(--shadow-md);
            z-index: 1000;
            overflow-y: auto;
            border-right: 1px solid var(--border-light);
        }
        .sidebar-header {
            padding: 24px;
            text-align: center;
            border-bottom: 1px solid var(--border-light);
            background: linear-gradient(135deg, var(--accent-warm) 0%, #deb887 100%);
            color: #8b4513;
        }
        .profile-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: rgba(205, 133, 63, 0.1);
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--accent-warm);
            font-size: 2rem;
            margin: 0 auto 12px;
            backdrop-filter: blur(10px);
            border: 2px solid rgba(205, 133, 63, 0.2);
            overflow: hidden;
            position: relative;
        }
        .profile-avatar img {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        .profile-avatar i {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: 2rem;
            color: var(--accent-warm);
        }
        .sidebar-nav {
            padding: 20px 0;
        }
        .sidebar .nav-link {
            color: var(--text-secondary);
            padding: 12px 24px;
            border-radius: 0 16px 16px 0;
            margin: 0 8px 4px;
            transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1);
            font-weight: 500;
            display: flex;
            align-items: center;
        }
        .sidebar .nav-link i {
            width: 20px;
            margin-right: 12px;
            font-size: 1.1rem;
            color: var(--accent-warm);
        }
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            background: linear-gradient(135deg, var(--accent-warm), #deb887);
            color: #8b4513;
            transform: translateX(4px);
            box-shadow: var(--shadow-sm);
        }
        .main-content {
            margin-left: 260px;
            padding: 32px;
            transition: margin-left 0.3s ease;
            background: var(--bg-primary);
            min-height: 100vh;
        }
        .navbar-top {
            background: var(--bg-secondary);
            box-shadow: var(--shadow-sm);
            padding: 16px 32px;
            border-radius: 12px;
            margin-bottom: 32px;
            border: 1px solid var(--border-light);
            backdrop-filter: blur(10px);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar-top h1 {
            font-size: 1.5rem;
            font-weight: 600;
            margin: 0;
            color: var(--text-primary);
        }
        .navbar-top .nav-actions {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .navbar-top .nav-actions span {
            font-size: 0.875rem;
            color: var(--text-secondary);
        }
        .navbar-top .btn-logout {
            background: none;
            border: 1px solid var(--border-light);
            color: var(--text-secondary);
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 0.875rem;
        }
        .navbar-top .btn-logout:hover {
            background: var(--accent-warm);
            color: #8b4513;
            border-color: var(--accent-warm);
        }
        .section-card {
            background: var(--bg-secondary);
            border-radius: 20px;
            padding: 32px;
            margin-bottom: 32px;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border-light);
            backdrop-filter: blur(10px);
        }
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 1px solid var(--border-light);
        }
        .section-header h3 {
            margin: 0;
            color: var(--text-primary);
        }
        .table-leave {
            margin-top: 24px;
        }
        .table-leave th {
            background: rgba(205, 133, 63, 0.1);
            color: var(--text-primary);
            border: none;
        }
        .table-leave td {
            border-color: var(--border-light);
            color: var(--text-secondary);
        }
        .badge-pending { background: #fff3cd; color: #856404; }
        .badge-approved { background: #d1edff; color: #0c5460; }
        .badge-rejected { background: #f8d7da; color: #721c24; }
        .action-buttons {
            white-space: nowrap;
        }
        .action-buttons .btn {
            padding: 0.25rem 0.5rem;
            font-size: 0.75rem;
            border-radius: 0.375rem;
            min-width: 2.5rem;
            height: 1.75rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.25rem;
            margin-right: 0.25rem;
        }
        .btn-approve {
            background-color: #28a745;
            border-color: #28a745;
            color: white;
        }
        .btn-approve:hover {
            background-color: #218838;
            border-color: #1e7e34;
            color: white;
        }
        .btn-reject {
            background-color: #dc3545;
            border-color: #dc3545;
            color: white;
        }
        .btn-reject:hover {
            background-color: #c82333;
            border-color: #bd2130;
            color: white;
        }
        .btn-custom-secondary {
            border: 1px solid var(--border-light);
            border-radius: 12px;
            padding: 12px 28px;
            font-weight: 500;
            color: var(--text-primary);
            background: rgba(255,255,255,0.8);
            transition: all 0.3s ease;
        }
        .btn-custom-secondary:hover {
            background: var(--accent-warm);
            color: #8b4513;
            border-color: var(--accent-warm);
        }
        @media (max-width: 992px) {
            .sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-light); }
            .main-content { margin-left: 0; padding: 16px; }
        }
    </style>
</head>
<body>
    <%
        Employee adminEmployee = (Employee) session.getAttribute("adminEmployee");
        if (adminEmployee == null) {
            // Fallback to employee if adminEmployee not set
            adminEmployee = (Employee) session.getAttribute("employee");
            if (adminEmployee == null || !"ADMIN".equalsIgnoreCase(adminEmployee.getRole())) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
        }
        pageContext.setAttribute("adminEmployee", adminEmployee);

        // Debug: Log session state (remove in production)
        System.out.println("Admin Leaves Access: User ID=" + adminEmployee.getId() + ", Role=" + adminEmployee.getRole());

        // Handle admin messages
        String adminMessage = (String) session.getAttribute("adminMessage");
        Boolean adminSuccess = (Boolean) session.getAttribute("adminSuccess");
        if (adminMessage != null) {
            session.removeAttribute("adminMessage");
            session.removeAttribute("adminSuccess");
        }
        pageContext.setAttribute("adminMessage", adminMessage);
        pageContext.setAttribute("adminSuccess", adminSuccess);

        // Fetch pending leaves for admin
        List<Map<String, Object>> pendingLeaves = new ArrayList<>();
        Connection connLeave = null;
        PreparedStatement pstmtLeave = null;
        ResultSet rsLeave = null;
        try {
            connLeave = Dbconnection.getconnection();
            String sqlLeave = "SELECT la.id, la.leave_type, la.from_date, la.to_date, la.duration, la.reason, la.applied_date, e.name as employee_name, e.email as employee_email, e.department as employee_dept FROM leave_applications la JOIN employees e ON la.employee_id = e.id WHERE la.status = 'Pending' ORDER BY la.applied_date DESC";
            pstmtLeave = connLeave.prepareStatement(sqlLeave);
            rsLeave = pstmtLeave.executeQuery();

            while (rsLeave.next()) {
                Map<String, Object> leave = new HashMap<>();
                leave.put("id", rsLeave.getInt("id"));
                leave.put("type", rsLeave.getString("leave_type"));
                leave.put("fromDate", rsLeave.getDate("from_date"));
                leave.put("toDate", rsLeave.getDate("to_date"));
                leave.put("duration", rsLeave.getInt("duration"));
                leave.put("reason", rsLeave.getString("reason"));
                leave.put("appliedDate", rsLeave.getTimestamp("applied_date"));
                leave.put("employeeName", rsLeave.getString("employee_name"));
                leave.put("employeeEmail", rsLeave.getString("employee_email"));
                leave.put("employeeDept", rsLeave.getString("employee_dept"));
                pendingLeaves.add(leave);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            if (rsLeave != null) try { rsLeave.close(); } catch (SQLException ignore) {}
            if (pstmtLeave != null) try { pstmtLeave.close(); } catch (SQLException ignore) {}
            if (connLeave != null) try { connLeave.close(); } catch (SQLException ignore) {}
        }
        pageContext.setAttribute("pendingLeaves", pendingLeaves);
    %>

    <!-- Sidebar Navigation (Admin Version) -->
    <nav class="sidebar">
        <div class="sidebar-header">
            <div class="profile-avatar">
                <img src="${pageContext.request.contextPath}/uploads/${adminEmployee.profilePic}" alt="Admin Profile" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                <i class="fas fa-user" style="display: none;"></i>
            </div>
            <h5 class="mb-1">${adminEmployee.name}</h5>
            <p class="mb-0 small opacity-75">Admin</p>
        </div>
        <div class="sidebar-nav">
         <a class="nav-link" href="${pageContext.request.contextPath}/adminDashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/adminPanel"><i class="fas fa-users"></i> Manage Employees</a>
            <a class="nav-link active" href="${pageContext.request.contextPath}/admin-leaves"><i class="fas fa-calendar-check"></i> Leave Approvals</a>
            <a class="nav-link" href="adminAttendance.jsp"><i class="fas fa-clock"></i> Attendance</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="fas fa-power-off"></i> Logout</a>
        </div>
    </nav>

    <!-- Main Content Area -->
    <main class="main-content">
        <!-- Top Bar -->
        <header class="navbar-top">
            <div>
                <h1 class="mb-0">Heally Your Finnily Web Application</h1>
                <small class="text-secondary">Admin Panel - Leave Approvals</small>
            </div>
            <div class="nav-actions">
                <span>ID: ${adminEmployee.id}</span>
                <button class="btn-logout" onclick="window.location.href='${pageContext.request.contextPath}/logout';">
                    <i class="fas fa-power-off me-1"></i> Logout
                </button>
            </div>
        </header>

        <!-- Display Admin Message if Present -->
        <c:if test="${not empty adminMessage}">
            <div class="alert ${adminSuccess ? 'alert-success' : 'alert-danger'} alert-dismissible fade show" role="alert">
                ${adminMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <!-- Leave Approvals Section -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-calendar-check me-2" style="color: var(--accent-warm);"></i>Pending Leave Applications</h3>
            </div>

            <div class="table-responsive">
                <table class="table table-leave table-hover">
                    <thead>
                        <tr>
                            <th>Employee</th>
                            <th>Leave Type</th>
                            <th>From Date</th>
                            <th>To Date</th>
                            <th>Duration (Days)</th>
                            <th>Reason</th>
                            <th>Applied Date</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="leave" items="${pendingLeaves}">
                            <tr>
                                <td>
                                    <strong>${leave.employeeName}</strong><br>
                                    <small class="text-muted">${leave.employeeEmail} | ${leave.employeeDept}</small>
                                </td>
                                <td>${leave.type}</td>
                                <td>${leave.fromDate}</td>
                                <td>${leave.toDate}</td>
                                <td>${leave.duration}</td>
                                <td>${fn:substring(leave.reason, 0, 50)}${fn:length(leave.reason) > 50 ? '...' : ''}</td>
                                <td>${leave.appliedDate}</td>
                                <td class="action-buttons">
                                    <form action="${pageContext.request.contextPath}/approveLeave" method="post" style="display: inline;">
                                        <input type="hidden" name="leaveId" value="${leave.id}">
                                        <button type="submit" class="btn btn-approve">
                                            <i class="fas fa-check"></i> Approve
                                        </button>
                                    </form>
                                    <form action="${pageContext.request.contextPath}/rejectLeave" method="post" style="display: inline;">
                                        <input type="hidden" name="leaveId" value="${leave.id}">
                                        <button type="submit" class="btn btn-reject" onclick="return confirm('Reject this leave?')">
                                            <i class="fas fa-times"></i> Reject
                                        </button>
                                    </form>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty pendingLeaves}">
                            <tr>
                                <td colspan="8" class="text-center text-muted">No pending leave applications.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </section>

        <!-- Navigation Buttons -->
        <div class="d-flex justify-content-center gap-2 mb-4">
            <a href="${pageContext.request.contextPath}/adminPanel" class="btn btn-custom-secondary">Back to Manage Employees</a>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-custom-secondary">Logout</a>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>