<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="com.emp.Employee" %>
<%@ page import="com.Dbconnection.Dbconnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Panel - Heally Your Family Web Application</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-primary: #f8f9fa;
            --bg-secondary: #ffffff;
            --text-primary: #212529;
            --text-secondary: #6c757d;
            --accent-blue: #007bff;
            --border-light: #dee2e6;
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
            overflow-x: hidden;
        }
        .sidebar {
            background: var(--bg-secondary);
            height: 100vh;
            position: fixed;
            width: 280px;
            padding: 0;
            left: 0;
            top: 0;
            border-right: 1px solid var(--border-light);
            z-index: 1000;
            overflow-y: auto;
        }
        .profile-section {
            padding: 2rem 1.5rem;
            border-bottom: 1px solid var(--border-light);
            text-align: center;
            background: var(--accent-blue);
            color: white;
        }
        .profile-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: #ffffff;
            margin: 0 auto 1rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            color: var(--accent-blue);
        }
        .profile-name {
            font-size: 1.25rem;
            font-weight: 600;
            margin-bottom: 0.25rem;
        }
        .profile-dept {
            font-size: 0.875rem;
            opacity: 0.9;
        }
        .sidebar-nav {
            padding: 1rem 0;
        }
        .sidebar .nav-link {
            color: var(--text-secondary);
            padding: 1rem 1.5rem;
            margin: 0 0.5rem 0.25rem 0.5rem;
            font-weight: 500;
            display: flex;
            align-items: center;
            text-decoration: none;
            position: relative;
            background: none;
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
        .sidebar .nav-link:hover i, .sidebar .nav-link.active i {
            color: white;
        }
        .main-content {
            margin-left: 280px;
            padding: 2rem;
            background: var(--bg-primary);
            min-height: 100vh;
        }
        .navbar-top {
            background: var(--bg-secondary);
            padding: 1.5rem 2rem;
            border-radius: 0.5rem;
            margin-bottom: 2rem;
            border: 1px solid var(--border-light);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar-top h1 {
            font-size: 1.5rem;
            font-weight: 700;
            margin: 0;
            color: var(--text-primary);
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }
        .navbar-top .logo-circle {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: var(--accent-blue);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1rem;
            font-weight: 600;
        }
        .navbar-top .nav-actions {
            display: flex;
            align-items: center;
            gap: 1.5rem;
        }
        .navbar-top .nav-actions span {
            font-size: 0.875rem;
            color: var(--text-secondary);
            font-weight: 500;
        }
        .navbar-top .btn-logout {
            background: var(--accent-blue);
            border: none;
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 0.5rem;
            font-size: 0.875rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }
        .navbar-top .btn-logout:hover {
            background: #0056b3;
            color: white;
            text-decoration: none;
        }
        .section-card {
            background: var(--bg-secondary);
            border-radius: 0.5rem;
            padding: 2.5rem;
            margin-bottom: 2rem;
            border: 1px solid var(--border-light);
        }
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid var(--border-light);
        }
        .section-header h3 {
            margin: 0;
            color: var(--text-primary);
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }
        .search-form {
            display: flex;
            gap: 0.75rem;
            align-items: center;
            background: var(--bg-secondary);
            padding: 0.75rem 1rem;
            border-radius: 0.5rem;
            border: 1px solid var(--border-light);
        }
        .search-form input {
            border: none;
            padding: 0.5rem;
            background: none;
            color: var(--text-primary);
            flex: 1;
        }
        .search-form input::placeholder {
            color: var(--text-secondary);
        }
        .search-form input:focus {
            outline: none;
        }
        .search-form button {
            background: var(--accent-blue);
            border: none;
            padding: 0.5rem;
            border-radius: 0.5rem;
            color: white;
        }
        .search-form button:hover {
            background: #0056b3;
        }
        .form-floating .form-control, .form-floating .form-select {
            border-radius: 0.5rem;
            border: 1px solid var(--border-light);
            padding: 1rem;
            background: var(--bg-secondary);
            color: var(--text-primary);
        }
        .form-floating .form-control:focus, .form-floating .form-select:focus {
            border-color: var(--accent-blue);
            box-shadow: 0 0 0 0.25rem rgba(0, 123, 255, 0.25);
        }
        .form-floating > label {
            padding: 1rem;
            color: var(--text-secondary);
        }
        .btn-custom-primary {
            background: var(--accent-blue);
            border: none;
            border-radius: 0.5rem;
            padding: 0.75rem 2rem;
            font-weight: 600;
            color: white;
            text-decoration: none;
            display: inline-block;
        }
        .btn-custom-primary:hover {
            background: #0056b3;
            color: white;
            text-decoration: none;
        }
        .table-employee {
            margin-top: 1.5rem;
            border-radius: 0.5rem;
            overflow: hidden;
        }
        .table-employee thead th {
            background: var(--accent-blue);
            color: white;
            border: none;
            padding: 1rem;
            font-weight: 600;
        }
        .table-employee tbody td {
            border-color: var(--border-light);
            color: var(--text-primary);
            padding: 1rem;
            vertical-align: middle;
        }
        .table-employee tbody tr:hover {
            background: rgba(0, 123, 255, 0.1);
        }
        .badge-role {
            font-size: 0.75rem;
            padding: 0.5em 1em;
            border-radius: 0.5rem;
            font-weight: 500;
        }
        .badge-employee { background: #e7f3ff; color: #004085; }
        .badge-admin { background: #d1ecf1; color: #0c5460; }
        .action-buttons {
            white-space: nowrap;
        }
        .action-buttons .btn {
            padding: 0.5rem 1rem;
            font-size: 0.875rem;
            border-radius: 0.5rem;
            min-width: auto;
            height: auto;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            margin-right: 0.5rem;
            text-decoration: none;
        }
        .btn-edit {
            background: var(--accent-blue);
            border: none;
            color: white;
        }
        .btn-edit:hover {
            background: #0056b3;
            color: white;
            text-decoration: none;
        }
        .btn-delete {
            background: #dc3545;
            border: none;
            color: white;
        }
        .btn-delete:hover {
            background: #c82333;
            color: white;
            text-decoration: none;
        }
        .alert {
            border-radius: 0.5rem;
            border: none;
        }
        @media (max-width: 992px) {
            .sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-light); }
            .main-content { margin-left: 0; padding: 1rem; }
            .profile-section { padding: 1.5rem; }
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
        System.out.println("Admin Panel Access: User ID=" + adminEmployee.getId() + ", Role=" + adminEmployee.getRole());

        // Handle admin messages
        String adminMessage = (String) session.getAttribute("adminMessage");
        Boolean adminSuccess = (Boolean) session.getAttribute("adminSuccess");
        if (adminMessage != null) {
            session.removeAttribute("adminMessage");
            session.removeAttribute("adminSuccess");
        }
        pageContext.setAttribute("adminMessage", adminMessage);
        pageContext.setAttribute("adminSuccess", adminSuccess);

        // Fetch employees (ONLY EMPLOYEES, exclude ADMIN) with optional search
        List<Employee> employees = new ArrayList<>();
        Connection connEmp = null;
        PreparedStatement pstmtEmp = null;
        ResultSet rsEmp = null;
        String search = request.getParameter("search");
        try {
            connEmp = Dbconnection.getconnection();
            String sqlEmp;
            if (search != null && !search.trim().isEmpty()) {
                sqlEmp = "SELECT id, name, email, department, role FROM employees WHERE role = 'EMPLOYEE' AND (name LIKE ? OR email LIKE ?) ORDER BY id ASC";
                pstmtEmp = connEmp.prepareStatement(sqlEmp);
                pstmtEmp.setString(1, "%" + search.trim() + "%");
                pstmtEmp.setString(2, "%" + search.trim() + "%");
            } else {
                sqlEmp = "SELECT id, name, email, department, role FROM employees WHERE role = 'EMPLOYEE' ORDER BY id ASC";
                pstmtEmp = connEmp.prepareStatement(sqlEmp);
            }
            rsEmp = pstmtEmp.executeQuery();
            while (rsEmp.next()) {
                Employee emp = new Employee();
                emp.setId(rsEmp.getInt("id"));
                emp.setName(rsEmp.getString("name"));
                emp.setEmail(rsEmp.getString("email"));
                emp.setDepartment(rsEmp.getString("department"));
                emp.setRole(rsEmp.getString("role"));
                employees.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            if (rsEmp != null) try { rsEmp.close(); } catch (SQLException ignore) {}
            if (pstmtEmp != null) try { pstmtEmp.close(); } catch (SQLException ignore) {}
            if (connEmp != null) try { connEmp.close(); } catch (SQLException ignore) {}
        }
        pageContext.setAttribute("employees", employees);
        pageContext.setAttribute("searchTerm", search);

        // Handle add employee from POST
        String error = "";
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String department = request.getParameter("department");
            String role = request.getParameter("role");

            if (name != null && !name.trim().isEmpty() && email != null && !email.trim().isEmpty() && password != null && !password.trim().isEmpty() && department != null && !department.trim().isEmpty() && role != null && !role.trim().isEmpty()) {
                try {
                    Connection connAdd = Dbconnection.getconnection();
                    String sqlAdd = "INSERT INTO employees (name, email, password, department, role) VALUES (?, ?, ?, ?, ?)";
                    PreparedStatement pstmtAdd = connAdd.prepareStatement(sqlAdd);
                    pstmtAdd.setString(1, name.trim());
                    pstmtAdd.setString(2, email.trim());
                    pstmtAdd.setString(3, password);  // Hash in production
                    pstmtAdd.setString(4, department.trim());
                    pstmtAdd.setString(5, role.trim());

                    int rows = pstmtAdd.executeUpdate();
                    if (rows > 0) {
                        session.setAttribute("adminMessage", "Employee added successfully!");
                        session.setAttribute("adminSuccess", true);
                    } else {
                        error = "Failed to add employee.";
                    }
                    pstmtAdd.close();
                    connAdd.close();
                } catch (SQLException e) {
                    error = "Database error: " + e.getMessage();
                    e.printStackTrace();
                }
            } else {
                error = "All fields are required.";
            }
        }
        pageContext.setAttribute("error", error);
    %>

    <!-- Sidebar Navigation (Admin Version) -->
    <nav class="sidebar">
        <!-- Profile Section -->
        <div class="profile-section">
            <div class="profile-avatar">
                <i class="fas fa-user"></i>
            </div>
            <div class="profile-name">${adminEmployee.name}</div>
            <div class="profile-dept">Admin - ${adminEmployee.department}</div>
        </div>
        <div class="sidebar-nav">
            <a class="nav-link" href="${pageContext.request.contextPath}/adminDashboard"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <a class="nav-link active" href="${pageContext.request.contextPath}/adminPanel"><i class="fas fa-users"></i> Manage Employees</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/admin-leaves"><i class="fas fa-calendar-check"></i> Leave Approvals</a>
            <a class="nav-link" href="adminAttendance.jsp"><i class="fas fa-clock"></i> Attendance</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="fas fa-power-off"></i> Logout</a>
        </div>
    </nav>

    <!-- Main Content Area -->
    <main class="main-content">
        <!-- Top Bar -->
        <header class="navbar-top">
            <div>
                <div class="d-flex align-items-center mb-2">
                    <div class="logo-circle">H</div>
                    <h1 class="mb-0">Heally Your Family</h1>
                </div>
                <small class="text-secondary">Admin Panel - Manage Employees</small>
            </div>
            <div class="nav-actions">
                <span>ID: ${adminEmployee.id}</span>
                <a href="${pageContext.request.contextPath}/logout" class="btn-logout">
                    <i class="fas fa-power-off"></i> Logout
                </a>
            </div>
        </header>

        <!-- Display Admin Message if Present -->
        <c:if test="${not empty adminMessage}">
            <div class="alert ${adminSuccess ? 'alert-success' : 'alert-danger'} alert-dismissible fade show" role="alert">
                ${adminMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <!-- Employee Management Section -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-users" style="color: var(--accent-blue);"></i> Manage Employees</h3>
                <form method="get" action="${pageContext.request.contextPath}/adminPanel" class="search-form">
                    <input type="text" name="search" placeholder="Search by name or email..." value="${searchTerm}">
                    <button type="submit"><i class="fas fa-search"></i></button>
                </form>
            </div>

            <!-- Add Employee Form -->
            <c:if test="${not empty error}">
                <div class="alert alert-danger">${error}</div>
            </c:if>
            <form action="${pageContext.request.contextPath}/adminPanel" method="post" class="row g-3 mb-4">
                <div class="col-md-6">
                    <div class="form-floating">
                        <input type="text" class="form-control" id="name" name="name" placeholder="Name" required>
                        <label for="name">Name</label>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-floating">
                        <input type="email" class="form-control" id="email" name="email" placeholder="Email" required>
                        <label for="email">Email</label>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-floating">
                        <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                        <label for="password">Password</label>
                    </div>
                </div>
                <div class="col-md-6">
                    <div class="form-floating">
                        <input type="text" class="form-control" id="department" name="department" placeholder="Department" required>
                        <label for="department">Department</label>
                    </div>
                </div>
                <div class="col-md-12">
                    <div class="form-floating">
                        <select class="form-select" id="role" name="role" required>
                            <option value="">Select Role</option>
                            <option value="EMPLOYEE">Employee</option>
                            <option value="ADMIN">Admin</option>
                        </select>
                        <label for="role">Role</label>
                    </div>
                </div>
                <div class="col-12">
                    <button type="submit" class="btn btn-custom-primary">Add Employee</button>
                </div>
            </form>

            <!-- Employee List Table -->
            <div class="table-responsive">
                <table class="table table-employee">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Department</th>
                            <th>Role</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="employee" items="${employees}">
                            <tr>
                                <td>${employee.id}</td>
                                <td>${employee.name}</td>
                                <td>${employee.email}</td>
                                <td>${employee.department}</td>
                                <td>
                                    <span class="badge badge-role ${employee.role == 'ADMIN' ? 'badge-admin' : 'badge-employee'}">${employee.role}</span>
                                </td>
                                <td class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/updateEmployee?id=${employee.id}" class="btn btn-edit">
                                        <i class="fas fa-edit"></i> Edit
                                    </a>
                                    <a href="${pageContext.request.contextPath}/deleteEmployee?id=${employee.id}" class="btn btn-delete" onclick="return confirm('Are you sure you want to delete this employee?')">
                                        <i class="fas fa-trash"></i> Delete
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty employees}">
                            <tr>
                                <td colspan="6" class="text-center text-muted py-4">No employees found.<c:if test="${not empty searchTerm}"> Try adjusting your search.</c:if></td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </section>

        <!-- Navigation Buttons -->
        <div class="d-flex justify-content-center gap-2 mb-4">
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-custom-primary">Back to Home</a>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-custom-primary">Logout</a>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>