<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page import="com.emp.Employee" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile - Heally Your Finnily Web Application</title>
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
            border-radius: 50%;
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
        .form-floating .form-control {
            border-radius: 12px;
            border: 1px solid var(--border-light);
            padding: 16px 12px;
            background: rgba(255,255,255,0.8);
            color: var(--text-primary);
        }
        .form-floating .form-control:focus {
            border-color: var(--accent-warm);
            box-shadow: 0 0 0 0.2rem rgba(205, 133, 63, 0.25);
        }
        .form-floating > label {
            padding: 16px 12px;
            color: var(--text-secondary);
        }
        .form-control-plaintext {
            background: rgba(255,255,255,0.8);
            border: 1px solid var(--border-light);
            border-radius: 12px;
            padding: 12px;
            color: var(--text-primary);
        }
        .btn-custom-primary {
            background: linear-gradient(135deg, var(--accent-warm), var(--accent-orange));
            border: none;
            border-radius: 12px;
            padding: 12px 28px;
            font-weight: 600;
            color: #8b4513;
            transition: all 0.3s ease;
            box-shadow: var(--shadow-sm);
        }
        .btn-custom-primary:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
            color: #8b4513;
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
        .profile-avatar-large {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: rgba(205, 133, 63, 0.1);
            border: 3px solid var(--accent-warm);
            margin: 0 auto 24px;
            overflow: hidden;
            position: relative;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .profile-avatar-large img {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            border-radius: 50%;
        }
        .profile-avatar-large i {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            font-size: 3rem;
            color: var(--accent-warm);
        }
        .profile-details-grid {
            display: grid;
            gap: 24px;
        }
        .detail-group {
            background: rgba(255,255,255,0.8);
            border-radius: 12px;
            padding: 20px;
            border: 1px solid var(--border-light);
        }
        .detail-label {
            font-weight: 600;
            color: var(--text-secondary);
            margin-bottom: 8px;
            font-size: 0.875rem;
        }
        .detail-value {
            color: var(--text-primary);
            font-size: 1rem;
        }
        @media (max-width: 992px) {
            .sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-light); }
            .main-content { margin-left: 0; padding: 16px; }
        }
    </style>
</head>
<body onload="refreshProfileImages()">
    <%
        Employee currentEmployee = (Employee) session.getAttribute("employee");
        if (currentEmployee == null || !"EMPLOYEE".equals(currentEmployee.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        pageContext.setAttribute("employee", currentEmployee);

        // Cache-busting timestamp - new every time page loads to force fresh image fetch from server (no cache)
        long timestamp = System.currentTimeMillis();
        pageContext.setAttribute("timestamp", timestamp);

        // Handle profile messages
        String message = (String) session.getAttribute("profileMessage");
        Boolean isSuccess = (Boolean) session.getAttribute("profileSuccess");
        if (message != null) {
            session.removeAttribute("profileMessage");
            session.removeAttribute("profileSuccess");
        }
        pageContext.setAttribute("message", message);
        pageContext.setAttribute("isSuccess", isSuccess);
    %>

    <!-- Sidebar Navigation -->
    <nav class="sidebar">
        <div class="sidebar-header">
            <div class="profile-avatar">
                <c:choose>
                    <c:when test="${not empty employee.profilePic && employee.profilePic != 'default-avatar.jpg'}">
                        <img id="sidebarImg" src="${pageContext.request.contextPath}/uploads/${employee.profilePic}?v=${timestamp}" alt="Profile Picture" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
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
            <a class="nav-link" href="${pageContext.request.contextPath}/userPanel"><i class="fas fa-home"></i>Dashboard</a>
            <a class="nav-link" href="#"><i class="fas fa-building"></i> Enterprise</a>
            <a class="nav-link active" href="${pageContext.request.contextPath}/profile.jsp"><i class="fas fa-user"></i> Profile</a>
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
                <small class="text-secondary">Profile</small>
            </div>
            <div class="nav-actions">
                <span>ID: ${employee.id}</span>
                <button class="btn-logout" onclick="window.location.href='${pageContext.request.contextPath}/logout';">
                    <i class="fas fa-power-off me-1"></i> Logout
                </button>
            </div>
        </header>

        <!-- Profile Section -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-user me-2" style="color: var(--accent-warm);"></i>Personal Details</h3>
                <button class="btn btn-custom-primary" onclick="toggleProfileEdit()">Edit Info</button>
            </div>

            <!-- Display Message if Present -->
            <c:if test="${not empty message}">
                <div class="alert ${isSuccess ? 'alert-success' : 'alert-danger'} alert-dismissible fade show" role="alert">
                    ${message}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <!-- Profile Avatar and Basic Info -->
            <div class="text-center mb-4">
                <div class="profile-avatar-large">
                    <c:choose>
                        <c:when test="${not empty employee.profilePic && employee.profilePic != 'default-avatar.jpg'}">
                            <img id="profileImg" src="${pageContext.request.contextPath}/uploads/${employee.profilePic}?v=${timestamp}" alt="Avatar" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                            <i class="fas fa-user" style="display: none;"></i>
                        </c:when>
                        <c:otherwise>
                            <i class="fas fa-user"></i>
                        </c:otherwise>
                    </c:choose>
                </div>
                <h4 class="mt-3 mb-1">${employee.name}</h4>
                <p class="text-secondary mb-0">${employee.department} Department</p>
            </div>

            <div id="profileView">
                <div class="profile-details-grid">
                    <div class="detail-group">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="detail-label">Full Name</div>
                                <div class="detail-value">${employee.name}</div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-label">Email</div>
                                <div class="detail-value">${employee.email}</div>
                            </div>
                        </div>
                    </div>
                    <div class="detail-group">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="detail-label">Department</div>
                                <div class="detail-value">${employee.department}</div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-label">Role</div>
                                <div class="detail-value">
                                    <span class="badge bg-info text-dark">${employee.role}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="detail-group">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="detail-label">Phone Number</div>
                                <div class="detail-value">${empty employee.phone ? 'Not provided' : employee.phone}</div>
                            </div>
                            <div class="col-md-6">
                                <div class="detail-label">Address</div>
                                <div class="detail-value">${empty employee.address ? 'Not provided' : employee.address}</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Edit Form (No image upload) -->
            <form id="profileEditForm" action="${pageContext.request.contextPath}/updateProfile" method="post" style="display: none;" class="row g-3">
                <div class="col-md-6">
                    <div class="form-floating">
                        <input type="text" class="form-control" id="editName" name="name" value="${employee.name}" required>
                        <label for="editName">Full Name</label>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-floating">
                        <input type="email" class="form-control" id="editEmail" name="email" value="${employee.email}" readonly>
                        <label for="editEmail">Email (Not Editable)</label>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-floating">
                        <input type="text" class="form-control" id="editPhone" name="phone" placeholder="Phone Number" value="${empty employee.phone ? '' : employee.phone}">
                        <label for="editPhone">Phone Number</label>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-floating">
                        <input type="text" class="form-control" id="editAddress" name="address" placeholder="Address" value="${empty employee.address ? '' : employee.address}">
                        <label for="editAddress">Address</label>
                    </div>
                </div>
                <div class="col-12">
                    <div class="d-flex gap-2 justify-content-end">
                        <button type="button" class="btn btn-custom-secondary" onclick="toggleProfileEdit()">Cancel</button>
                        <button type="submit" class="btn btn-custom-primary">Save Changes</button>
                    </div>
                </div>
            </form>
        </section>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        // Employee ID for JS
        var employeeId = ${employee.id};

        // Toggle edit form
        function toggleProfileEdit() {
            const view = document.getElementById('profileView');
            const form = document.getElementById('profileEditForm');
            if (form.style.display === 'none' || form.style.display === '') {
                form.style.display = 'block';
                view.style.display = 'none';
            } else {
                form.style.display = 'none';
                view.style.display = 'block';
            }
        }

        // Force refresh images with new timestamp on page load and after updates - this busts cache to show updated image instantly
        function refreshProfileImages() {
            const timestamp = new Date().getTime();
            const sidebarImg = document.getElementById('sidebarImg');
            const profileImg = document.getElementById('profileImg');
            if (sidebarImg) {
                sidebarImg.src = sidebarImg.src.replace(/\?.*$/, '') + '?v=' + timestamp;
            }
            if (profileImg) {
                profileImg.src = profileImg.src.replace(/\?.*$/, '') + '?v=' + timestamp;
            }
        }

        // Call on page load to ensure fresh image from server
        window.onload = function() {
            refreshProfileImages();
        };

        // If you have AJAX upload in userPanel, call this after success to update instantly
        // refreshProfileImages();
    </script>
</body>
</html>