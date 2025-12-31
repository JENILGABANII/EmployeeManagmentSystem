<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page import="com.emp.Employee" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Dashboard - User Panel</title>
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
            overflow: hidden;  /* Hide overflow for img */
            position: relative;  /* For fallback positioning */
        }
        .profile-avatar img {  /* Style for uploaded image */
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 50%;
        }
        .profile-avatar i {  /* Fallback icon style */
            font-size: 2.5rem;  /* Slightly larger for better fit */
            z-index: 1;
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
        .profile-card {
            background: var(--bg-secondary);
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
            border: 1px solid var(--border-light);
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: var(--shadow-sm);
        }
        .profile-avatar-img {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            object-fit: cover;
            background: rgba(205, 133, 63, 0.1);
            border: 2px solid var(--accent-warm);
        }
        .profile-info h5 {
            margin: 0;
            color: var(--text-primary);
        }
        .profile-info p {
            margin: 0;
            color: var(--text-secondary);
            font-size: 0.875rem;
        }
        .info-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            margin-top: 16px;
        }
        .info-card {
            background: var(--bg-secondary);
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            border: 1px solid var(--border-light);
            box-shadow: var(--shadow-sm);
            position: relative;
        }
        .info-card .icon {
            font-size: 2rem;
            color: var(--accent-warm);
            margin-bottom: 8px;
            display: block;
        }
        .info-card .title {
            font-size: 0.875rem;
            color: var(--text-secondary);
            margin-bottom: 4px;
        }
        .info-card .value {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--text-primary);
        }
        .info-card .status-icon {
            position: absolute;
            top: 12px;
            right: 12px;
            font-size: 1.5rem;
            color: var(--accent-green);
        }
        @media (max-width: 992px) {
            .sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-light); }
            .main-content { margin-left: 0; padding: 16px; }
            .info-cards { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <%
        Employee currentEmployee = (Employee) session.getAttribute("employee");
        if (currentEmployee == null || !"EMPLOYEE".equals(currentEmployee.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        pageContext.setAttribute("employee", currentEmployee);
    %>

    <!-- Sidebar Navigation -->
    <nav class="sidebar">
        <div class="sidebar-header">
            <div class="profile-avatar">
                <c:choose>
                    <c:when test="${not empty employee.profilePic && employee.profilePic != 'default-avatar.jpg'}">
                        <img src="${pageContext.request.contextPath}/uploads/${employee.profilePic}" alt="Profile Avatar" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                        <i class="fas fa-user" style="display: none;"></i>
                    </c:when>
                    <c:otherwise>
                        <i class="fas fa-user"></i>
                    </c:otherwise>
                </c:choose>
            </div>
            <h5 class="mb-1">${employee.name}</h5>
            <p class="mb-0 small opacity-75">${employee.department} Dept.</p>
        </div>
        <div class="sidebar-nav">
            <a class="nav-link active" href="userPanel.jsp"><i class="fas fa-home"></i>Dashboard</a>
            <a class="nav-link" href="#"><i class="fas fa-building"></i> Enterprise</a>
            <a class="nav-link" href="profile.jsp"><i class="fas fa-user"></i> Profile</a>
            <a class="nav-link" href="attendance.jsp"><i class="fas fa-clock"></i> Attendance</a>
            <a class="nav-link" href="leaves.jsp"><i class="fas fa-calendar-check"></i> Leaves</a>
            <a class="nav-link" href="account.jsp"><i class="fas fa-shield-alt"></i> Account & Security</a>
        </div>
    </nav>

    <!-- Main Content Area -->
    <main class="main-content">
        <!-- Top Bar -->
        <header class="navbar-top">
            <div>
                <h1 class="mb-0">Heally Your Finnily Web Application</h1>
                <small class="text-secondary">Daily Overview</small>
            </div>
            <div class="nav-actions">
                <span>ID: ${employee.id}</span>
                <button class="btn-logout" onclick="window.location.href='${pageContext.request.contextPath}/logout';">
                    <i class="fas fa-power-off me-1"></i> Logout
                </button>
            </div>
        </header>

        <!-- Profile Card -->
        <section class="profile-card">
            <c:choose>
                <c:when test="${not empty employee.profilePic && employee.profilePic != 'default-avatar.jpg'}">
                    <img src="${pageContext.request.contextPath}/uploads/${employee.profilePic}" alt="Avatar" class="profile-avatar-img" onerror="this.src='https://via.placeholder.com/60x60/8b4513/fff?text=${fn:substring(employee.name,0,1)}';">
                </c:when>
                <c:otherwise>
                    <img src="https://via.placeholder.com/60x60/8b4513/fff?text=${fn:substring(employee.name,0,1)}" alt="Avatar" class="profile-avatar-img">
                </c:otherwise>
            </c:choose>
            <div class="profile-info">
                <h5>${employee.name}</h5>
                <p>${employee.department} Dept.</p>
            </div>
        </section>

        <!-- Info Cards -->
        <div class="info-cards">
            <div class="info-card">
                <i class="fas fa-id-badge icon"></i>
                <div class="title">Employee ID</div>
                <div class="value">${employee.id}</div>
            </div>
            <div class="info-card">
                <i class="fas fa-building icon"></i>
                <div class="title">Department</div>
                <div class="value">${employee.department}</div>
            </div>
            <div class="info-card">
                <i class="fas fa-briefcase icon"></i>
                <div class="title">Work Status</div>
                <div class="value">Active</div>
                <i class="fas fa-check-circle status-icon"></i>
            </div>
            <div class="info-card">
                <i class="fas fa-clock icon"></i>
                <div class="title">Average Daily Hours</div>
                <div class="value">8.5 hrs</div>
                <i class="fas fa-clock status-icon" style="font-size: 1.2rem;"></i>
            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eNMT3cJRb8t8" crossorigin="anonymous"></script>
</body>
</html>