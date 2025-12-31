<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="com.emp.Employee" %>
<%@ page import="com.Dbconnection.Dbconnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - Sparkera Gems</title>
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
        .sidebar-nav {
            padding: 1rem 0;
        }
        .sidebar .nav-link {
            color: var(--text-secondary);
            padding: 0.75rem 1.5rem;
            border-radius: 0 1rem 1rem 0;
            margin: 0 0.5rem 0.25rem 0.5rem;
            transition: all 0.2s ease;
            font-weight: 500;
            display: flex;
            align-items: center;
            text-decoration: none;
        }
        .sidebar .nav-link i {
            width: 20px;
            margin-right: 12px;
            font-size: 1.1rem;
            color: var(--accent-blue);
        }
        .sidebar .nav-link:hover, .sidebar .nav-link.active {
            background: var(--accent-blue);
            color: white;
            margin-left: 0;
        }
        .main-content {
            margin-left: 260px;
            padding: 2rem;
            transition: margin-left 0.3s ease;
            background: var(--bg-primary);
            min-height: 100vh;
        }
        .title-bar {
            background: linear-gradient(135deg, var(--accent-blue), #1d4ed8);
            color: white;
            padding: 0.75rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: var(--shadow-md);
            border-radius: 0 0 1rem 1rem;
            margin-bottom: 2rem;
        }
        .title-bar .logo {
            font-size: 1.25rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }
        .title-bar .logo i {
            font-size: 1.5rem;
        }
        .title-bar .title {
            font-size: 1rem;
            font-weight: 500;
            opacity: 0.9;
            margin-left: 0.25rem;
        }
        .title-bar .actions {
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        .title-bar .action-btn {
            background: none;
            border: none;
            color: white;
            padding: 0.5rem;
            border-radius: 0.5rem;
            cursor: pointer;
            transition: background 0.2s ease;
            font-size: 1rem;
        }
        .title-bar .action-btn:hover {
            background: rgba(255, 255, 255, 0.1);
        }
        .navbar-top {
            background: var(--bg-secondary);
            box-shadow: var(--shadow-sm);
            padding: 1rem 2rem;
            border-radius: 1rem;
            margin-bottom: 2rem;
            border: 1px solid var(--border-light);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar-top h1 {
            font-size: 1.25rem;
            font-weight: 600;
            margin: 0;
            color: var(--text-primary);
        }
        .navbar-top .nav-actions {
            display: flex;
            align-items: center;
            gap: 1rem;
        }
        .navbar-top .nav-actions span {
            font-size: 0.875rem;
            color: var(--text-secondary);
        }
        .navbar-top .btn-logout {
            background: none;
            border: 1px solid var(--border-light);
            color: var(--text-secondary);
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            font-size: 0.875rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
        }
        .navbar-top .btn-logout:hover {
            background: var(--accent-blue);
            color: white;
            border-color: var(--accent-blue);
            text-decoration: none;
        }
        .section-card {
            background: var(--bg-secondary);
            border-radius: 1.5rem;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: var(--shadow-md);
            border: 1px solid var(--border-light);
        }
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--border-light);
        }
        .section-header h3 {
            margin: 0;
            color: var(--text-primary);
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }
        .stat-card {
            background: var(--bg-secondary);
            border-radius: 1rem;
            padding: 1.5rem;
            box-shadow: var(--shadow-sm);
            border: 1px solid var(--border-light);
            transition: transform 0.2s ease;
            text-align: center;
        }
        .stat-card:hover {
            transform: translateY(-2px);
        }
        .stat-card .stat-icon {
            width: 3rem;
            height: 3rem;
            border-radius: 0.75rem;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 1rem;
            font-size: 1.25rem;
            color: white;
        }
        .stat-card .stat-value {
            font-size: 2rem;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 0.25rem;
        }
        .stat-card .stat-label {
            color: var(--text-secondary);
            font-size: 0.875rem;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }
        .recent-activity {
            background: var(--bg-secondary);
            border-radius: 1rem;
            padding: 1.5rem;
            box-shadow: var(--shadow-sm);
            border: 1px solid var(--border-light);
        }
        .activity-item {
            display: flex;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px solid var(--border-light);
        }
        .activity-item:last-child {
            border-bottom: none;
        }
        .activity-item .activity-icon {
            width: 2rem;
            height: 2rem;
            border-radius: 0.5rem;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 1rem;
            color: white;
            font-size: 0.875rem;
        }
        .activity-item .activity-content {
            flex: 1;
        }
        .activity-item .activity-title {
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 0.25rem;
        }
        .activity-item .activity-time {
            color: var(--text-secondary);
            font-size: 0.75rem;
        }
        .logo-circle {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: var(--accent-blue);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.875rem;
            font-weight: 600;
            margin-right: 0.5rem;
        }
        @media (max-width: 992px) {
            .sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-light); }
            .main-content { margin-left: 0; padding: 1rem; }
            .title-bar { border-radius: 0; margin-bottom: 1rem; }
        }
    </style>
</head>
<body>
    <%
        Employee adminEmployee = (Employee) session.getAttribute("adminEmployee");
        if (adminEmployee == null) {
            adminEmployee = (Employee) session.getAttribute("employee");
            if (adminEmployee == null || !"ADMIN".equalsIgnoreCase(adminEmployee.getRole())) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
        }
        pageContext.setAttribute("adminEmployee", adminEmployee);

        // Fetch dashboard stats from database
        int totalEmployees = 0;
        int totalLeaves = 0;
        int pendingLeaves = 0;
        int todayAttendance = 0;
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = Dbconnection.getconnection();
            // Total Employees (excluding admins)
            pstmt = conn.prepareStatement("SELECT COUNT(*) FROM employees WHERE role = 'EMPLOYEE'");
            rs = pstmt.executeQuery();
            if (rs.next()) {
                totalEmployees = rs.getInt(1);
            }

            // Total Leaves
            pstmt = conn.prepareStatement("SELECT COUNT(*) FROM leave_applications");
            rs = pstmt.executeQuery();
            if (rs.next()) {
                totalLeaves = rs.getInt(1);
            }

            // Pending Leaves
            pstmt = conn.prepareStatement("SELECT COUNT(*) FROM leave_applications WHERE status = 'Pending'");
            rs = pstmt.executeQuery();
            if (rs.next()) {
                pendingLeaves = rs.getInt(1);
            }

            // Today's Attendance
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            String today = sdf.format(new java.util.Date());
            pstmt = conn.prepareStatement("SELECT COUNT(*) FROM attendance WHERE attendance_date = ?");
            pstmt.setString(1, today);
            rs = pstmt.executeQuery();
            if (rs.next()) {
                todayAttendance = rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
            if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
        }
        pageContext.setAttribute("totalEmployees", totalEmployees);
        pageContext.setAttribute("totalLeaves", totalLeaves);
        pageContext.setAttribute("pendingLeaves", pendingLeaves);
        pageContext.setAttribute("todayAttendance", todayAttendance);
    %>

    <!-- Sidebar Navigation (Admin Version) -->
    <nav class="sidebar">
        <div class="sidebar-nav">
            <a class="nav-link active" href="${pageContext.request.contextPath}/adminDashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/adminPanel"><i class="fas fa-users"></i> Manage Employees</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/admin-leaves"><i class="fas fa-calendar-check"></i> Leave Approvals</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/adminAttendance"><i class="fas fa-clock"></i> Attendance</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="fas fa-power-off"></i> Logout</a>
        </div>
    </nav>

    <!-- Title Bar -->
    <div class="title-bar">
        <div class="logo">
            <i class="fas fa-gem"></i>
            <span>Sparkera Gems</span>
        </div>
        <span class="title">| Dashboard</span>
        <div class="actions">
            <button class="action-btn" title="Search"><i class="fas fa-search"></i></button>
            <button class="action-btn" title="Notifications"><i class="fas fa-bell"></i></button>
            <button class="action-btn" title="Profile"><i class="fas fa-user-circle"></i></button>
            <button class="action-btn" title="Logout" onclick="window.location.href='${pageContext.request.contextPath}/logout';"><i class="fas fa-power-off"></i></button>
        </div>
    </div>

    <!-- Main Content Area -->
    <main class="main-content">
        <!-- Top Bar -->
        <header class="navbar-top">

        </header>

        <!-- Dashboard Stats -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-chart-line me-2" style="color: var(--accent-blue);"></i>Overview</h3>
            </div>
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon" style="background: var(--accent-blue);">
                        <i class="fas fa-users"></i>
                    </div>
                    <div class="stat-value">${totalEmployees}</div>
                    <div class="stat-label">Total Employees</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon" style="background: var(--accent-green);">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <div class="stat-value">${totalLeaves}</div>
                    <div class="stat-label">Total Leaves</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon" style="background: var(--accent-red);">
                        <i class="fas fa-exclamation-triangle"></i>
                    </div>
                    <div class="stat-value">${pendingLeaves}</div>
                    <div class="stat-label">Pending Leaves</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon" style="background: var(--accent-orange);">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div class="stat-value">${todayAttendance}</div>
                    <div class="stat-label">Today's Attendance</div>
                </div>
            </div>
        </section>

        <!-- Recent Activity -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-list me-2" style="color: var(--accent-blue);"></i>Recent Activity</h3>
            </div>
            <div class="recent-activity">
                <!-- Sample activities; replace with real data from DB in production -->
                <div class="activity-item">
                    <div class="activity-icon" style="background: var(--accent-green);">
                        <i class="fas fa-user-plus"></i>
                    </div>
                    <div class="activity-content">
                        <div class="activity-title">New Employee Added</div>
                        <div class="activity-time">2 hours ago</div>
                    </div>
                </div>
                <div class="activity-item">
                    <div class="activity-icon" style="background: var(--accent-blue);">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <div class="activity-content">
                        <div class="activity-title">Leave Approved</div>
                        <div class="activity-time">1 day ago</div>
                    </div>
                </div>
                <div class="activity-item">
                    <div class="activity-icon" style="background: var(--accent-orange);">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div class="activity-content">
                        <div class="activity-title">Attendance Marked</div>
                        <div class="activity-time">3 days ago</div>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-Yvp