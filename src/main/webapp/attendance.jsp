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
    <title>Attendance - Heally Your Finnily Web Application</title>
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
        * { font-family: 'Inter', sans-serif; }
        body { background: var(--bg-primary); color: var(--text-primary); line-height: 1.6; min-height: 100vh; margin: 0; padding: 0; }
        .sidebar { background: var(--bg-secondary); height: 100vh; position: fixed; width: 260px; padding: 0; left: 0; top: 0; box-shadow: var(--shadow-md); z-index: 1000; overflow-y: auto; border-right: 1px solid var(--border-light); }
        .sidebar-header { padding: 24px; text-align: center; border-bottom: 1px solid var(--border-light); background: linear-gradient(135deg, var(--accent-warm) 0%, #deb887 100%); color: #8b4513; }
        .profile-avatar { width: 80px; height: 80px; border-radius: 50%; background: rgba(205, 133, 63, 0.1); display: flex; align-items: center; justify-content: center; color: var(--accent-warm); font-size: 2rem; margin: 0 auto 12px; backdrop-filter: blur(10px); border: 2px solid rgba(205, 133, 63, 0.2); overflow: hidden; position: relative; }
        .profile-avatar img { position: absolute; top: 0; left: 0; width: 100%; height: 100%; object-fit: cover; }
        .profile-avatar i { position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); font-size: 2rem; color: var(--accent-warm); }
        .sidebar-nav { padding: 20px 0; }
        .sidebar .nav-link { color: var(--text-secondary); padding: 12px 24px; border-radius: 0 16px 16px 0; margin: 0 8px 4px; transition: all 0.2s cubic-bezier(0.4, 0, 0.2, 1); font-weight: 500; display: flex; align-items: center; }
        .sidebar .nav-link i { width: 20px; margin-right: 12px; font-size: 1.1rem; color: var(--accent-warm); }
        .sidebar .nav-link:hover, .sidebar .nav-link.active { background: linear-gradient(135deg, var(--accent-warm), #deb887); color: #8b4513; transform: translateX(4px); box-shadow: var(--shadow-sm); }
        .main-content { margin-left: 260px; padding: 32px; transition: margin-left 0.3s ease; background: var(--bg-primary); min-height: 100vh; }
        .navbar-top { background: var(--bg-secondary); box-shadow: var(--shadow-sm); padding: 16px 32px; border-radius: 12px; margin-bottom: 32px; border: 1px solid var(--border-light); backdrop-filter: blur(10px); display: flex; justify-content: space-between; align-items: center; }
        .navbar-top h1 { font-size: 1.5rem; font-weight: 600; margin: 0; color: var(--text-primary); }
        .navbar-top .nav-actions { display: flex; align-items: center; gap: 16px; }
        .navbar-top .nav-actions span { font-size: 0.875rem; color: var(--text-secondary); }
        .navbar-top .btn-logout { background: none; border: 1px solid var(--border-light); color: var(--text-secondary); padding: 8px 16px; border-radius: 8px; font-size: 0.875rem; }
        .navbar-top .btn-logout:hover { background: var(--accent-warm); color: #8b4513; border-color: var(--accent-warm); }
        .section-card { background: var(--bg-secondary); border-radius: 20px; padding: 32px; margin-bottom: 32px; box-shadow: var(--shadow-md); border: 1px solid var(--border-light); backdrop-filter: blur(10px); }
        .section-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 24px; padding-bottom: 16px; border-bottom: 1px solid var(--border-light); }
        .section-header h3 { margin: 0; color: var(--text-primary); }
        .form-floating .form-control { border-radius: 12px; border: 1px solid var(--border-light); padding: 16px 12px; background: rgba(255,255,255,0.8); color: var(--text-primary); }
        .form-floating .form-control:focus { border-color: var(--accent-warm); box-shadow: 0 0 0 0.2rem rgba(205, 133, 63, 0.25); }
        .form-floating > label { padding: 16px 12px; color: var(--text-secondary); }
        .btn-custom-primary { background: linear-gradient(135deg, var(--accent-warm), var(--accent-orange)); border: none; border-radius: 12px; padding: 12px 28px; font-weight: 600; color: #8b4513; transition: all 0.3s ease; box-shadow: var(--shadow-sm); }
        .btn-custom-primary:hover { transform: translateY(-2px); box-shadow: var(--shadow-md); color: #8b4513; }
        .btn-custom-secondary { border: 1px solid var(--border-light); border-radius: 12px; padding: 12px 28px; font-weight: 500; color: var(--text-primary); background: rgba(255,255,255,0.8); transition: all 0.3s ease; }
        .btn-custom-secondary:hover { background: var(--accent-warm); color: #8b4513; border-color: var(--accent-warm); }
        .table-attendance th { background: rgba(205, 133, 63, 0.1); color: var(--text-primary); border: none; }
        .table-attendance td { border-color: var(--border-light); color: var(--text-secondary); }
        .badge-present { background: #d4edda; color: #155724; }
        .badge-absent { background: #f8d7da; color: #721c24; }
        .badge-half { background: #fff3cd; color: #856404; }
        .badge-off { background: #e2e3e5; color: #383d41; }
        .off-day { background-color: #f8f9fa; opacity: 0.7; }
        @media (max-width: 992px) { .sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-light); } .main-content { margin-left: 0; padding: 16px; } }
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
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        boolean isAdmin = "ADMIN".equals(user.getRole());
        pageContext.setAttribute("user", user);
        pageContext.setAttribute("isAdmin", isAdmin);

        // Compute current date for form
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String currentDate = sdf.format(new Date());
        pageContext.setAttribute("currentDate", currentDate);

        // Null-safe attribute fetching with fallbacks
        Boolean markedTodayAttr = (Boolean) request.getAttribute("markedToday");
        String today = sdf.format(new Date());
        boolean markedToday = isAdmin ? false : (markedTodayAttr != null ? markedTodayAttr.booleanValue() : isAttendanceMarked(user.getId(), today));
        String offDayMessage = (String) request.getAttribute("offDayMessage");
        if (offDayMessage == null) {
            if (isOffDay(today)) {
                offDayMessage = "Today is an off day (2nd/4th Saturday or Sunday). No attendance marking required.";
            }
        }
        pageContext.setAttribute("offDayMessage", offDayMessage);
        pageContext.setAttribute("markedToday", markedToday);

        List<Map<String, Object>> history = (List<Map<String, Object>>) request.getAttribute("history");
        if (history == null) {
            history = fetchAttendanceHistory(user.getId(), isAdmin);
        }
        pageContext.setAttribute("history", history);

        List<Employee> allEmployees = (List<Employee>) request.getAttribute("allEmployees");
        if (allEmployees == null && isAdmin) {
            allEmployees = fetchAllEmployees();
        }
        pageContext.setAttribute("allEmployees", allEmployees);

        // Messages from session
        String successMessage = (String) sess.getAttribute("successMessage");
        String errorMessage = (String) sess.getAttribute("errorMessage");
        if (successMessage != null) { sess.removeAttribute("successMessage"); }
        if (errorMessage != null) { sess.removeAttribute("errorMessage"); }
        pageContext.setAttribute("successMessage", successMessage);
        pageContext.setAttribute("errorMessage", errorMessage);
    %>

    <%!
    private boolean isOffDay(String dateStr) {
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date date = sdf.parse(dateStr);
            java.util.Calendar cal = java.util.Calendar.getInstance();
            cal.setTime(date);
            int dayOfWeek = cal.get(java.util.Calendar.DAY_OF_WEEK);
            int weekOfMonth = ((cal.get(java.util.Calendar.DAY_OF_MONTH) - 1) / 7) + 1;
            if (dayOfWeek == java.util.Calendar.SUNDAY) return true;
            if (dayOfWeek == java.util.Calendar.SATURDAY && (weekOfMonth == 2 || weekOfMonth == 4)) return true;
        } catch (Exception e) {}
        return false;
    }

    private boolean isAttendanceMarked(int employeeId, String dateStr) {
        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement("SELECT id FROM attendance WHERE employee_id = ? AND attendance_date = ?")) {
            pstmt.setInt(1, employeeId);
            pstmt.setString(2, dateStr);
            return pstmt.executeQuery().next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private boolean saveAttendance(int employeeId, String dateStr, String status, String notes) {
        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement("INSERT INTO attendance (employee_id, attendance_date, status, notes) VALUES (?, ?, ?, ?)")) {
            pstmt.setInt(1, employeeId);
            pstmt.setString(2, dateStr);
            pstmt.setString(3, status);
            pstmt.setString(4, notes != null ? notes.trim() : null);
            return pstmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private List<Map<String, Object>> fetchAttendanceHistory(int employeeId, boolean isAdmin) {
        List<Map<String, Object>> history = new ArrayList<>();
        String baseSql = "SELECT a.*, e.name as emp_name, e.email FROM attendance a JOIN employees e ON a.employee_id = e.id %s ORDER BY a.attendance_date DESC LIMIT 50";
        String whereClause = isAdmin ? "WHERE e.role = 'EMPLOYEE'" : "WHERE a.employee_id = ?";
        String sql = String.format(baseSql, whereClause);

        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            if (!isAdmin) {
                pstmt.setInt(1, employeeId);
            }
            ResultSet rs = pstmt.executeQuery();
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

    private List<Employee> fetchAllEmployees() {
        List<Employee> employees = new ArrayList<>();
        try (Connection conn = Dbconnection.getconnection();
             PreparedStatement pstmt = conn.prepareStatement("SELECT id, name, email, department FROM employees WHERE role = 'EMPLOYEE' ORDER BY name")) {
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                Employee emp = new Employee();
                emp.setId(rs.getInt("id"));
                emp.setName(rs.getString("name"));
                emp.setEmail(rs.getString("email"));
                emp.setDepartment(rs.getString("department"));
                employees.add(emp);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return employees;
    }
    %>

    <!-- Sidebar Navigation -->
    <nav class="sidebar">
        <div class="sidebar-header">
            <div class="profile-avatar">
                <img src="${pageContext.request.contextPath}/uploads/${user.profilePic}" alt="Profile" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                <i class="fas fa-user" style="display: none;"></i>
            </div>
            <h5 class="mb-1">${user.name}</h5>
            <p class="mb-0 small opacity-75">${user.role}</p>
        </div>
        <div class="sidebar-nav">
            <a class="nav-link ${!isAdmin ? 'active' : ''}" href="userPanel.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <c:if test="${!isAdmin}">
            <a class="nav-link" href="#"><i class="fas fa-building"></i> Enterprise</a>
            <a class="nav-link" href="profile.jsp"><i class="fas fa-user"></i> Profile</a>
                <a class="nav-link active" href="${pageContext.request.contextPath}/attendance"><i class="fas fa-clock"></i> Attendance</a>
               <a class="nav-link" href="leaves.jsp"><i class="fas fa-calendar-check"></i> Leaves</a>
               <a class="nav-link" href="account.jsp"><i class="fas fa-shield-alt"></i> Account & Security</a>
            </c:if>
            <c:if test="${isAdmin}">
                <a class="nav-link" href="${pageContext.request.contextPath}/adminPanel"><i class="fas fa-users"></i> Manage Employees</a>
                <a class="nav-link active" href="${pageContext.request.contextPath}/attendance"><i class="fas fa-clock"></i> Attendance List</a>
                <a class="nav-link" href="${pageContext.request.contextPath}/admin-leaves"><i class="fas fa-calendar-check"></i> Leave Approvals</a>
            </c:if>
            <a class="nav-link" href="${pageContext.request.contextPath}/logout"><i class="fas fa-power-off"></i> Logout</a>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="main-content">
        <header class="navbar-top">
            <div>
                <h1 class="mb-0">Heally Your Finnily Web Application</h1>
                <small class="text-secondary">Attendance Management</small>
            </div>
            <div class="nav-actions">
                <span>ID: ${user.id} | Role: ${user.role}</span>
                <button class="btn-logout" onclick="window.location.href='${pageContext.request.contextPath}/logout';">
                    <i class="fas fa-power-off me-1"></i> Logout
                </button>
            </div>
        </header>

        <!-- Messages -->
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                ${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                ${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <!-- Employee Form (Only for Employee Role) -->
        <c:if test="${!isAdmin}">
            <section class="section-card">
                <div class="section-header">
                    <h3><i class="fas fa-clock me-2" style="color: var(--accent-warm);"></i>Mark Attendance</h3>
                </div>
                <c:if test="${not empty offDayMessage}">
                    <div class="alert alert-info">${offDayMessage}</div>
                </c:if>
                <c:if test="${markedToday}">
                    <div class="alert alert-warning">Attendance already marked for today.</div>
                </c:if>
                <c:if test="${empty offDayMessage && !markedToday}">
                    <form action="${pageContext.request.contextPath}/attendance" method="post" class="row g-3 mb-4">
                        <div class="col-md-3">
                            <div class="form-floating">
                                <input type="date" class="form-control" id="attendance_date" name="attendance_date" value="${currentDate}" required>
                                <label for="attendance_date">Date</label>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="form-floating">
                                <select class="form-select" id="status" name="status" required>
                                    <option value="">Select Status</option>
                                    <option value="Present">Present</option>
                                    <option value="Absent">Absent</option>
                                    <option value="Half Day">Half Day</option>
                                    <option value="Off">Paid Leave/Off</option>
                                </select>
                                <label for="status">Status</label>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-floating">
                                <input type="text" class="form-control" id="notes" name="notes" placeholder="Notes">
                                <label for="notes">Notes (Optional)</label>
                            </div>
                        </div>
                        <div class="col-md-2">
                            <button type="submit" class="btn btn-custom-primary w-100">Submit</button>
                        </div>
                    </form>
                </c:if>
            </section>
        </c:if>

        <!-- History/Admin List Section -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-history me-2" style="color: var(--accent-warm);"></i>${isAdmin ? 'All Employees Attendance' : 'Your Attendance History'}</h3>
                <c:if test="${isAdmin && not empty allEmployees}">
                    <select id="empFilter" class="form-select" style="width: auto;">
                        <option value="">All Employees</option>
                        <c:forEach var="emp" items="${allEmployees}">
                            <option value="${emp.id}">${emp.name}</option>
                        </c:forEach>
                    </select>
                </c:if>
            </div>

            <div class="table-responsive">
                <table class="table table-attendance table-hover">
                    <thead>
                        <tr>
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
                        <c:forEach var="record" items="${history}">
                            <tr class="${fn:contains(record.status, 'Off') ? 'off-day' : ''}">
                                <td>${record.empId}</td>
                                <td>${record.empName}</td>
                                <td>${record.email}</td>
                                <td><fmt:formatDate value="${record.date}" pattern="dd-MM-yyyy"/></td>
                                <td><span class="badge badge-${record.status == 'Present' ? 'present' : record.status == 'Absent' ? 'absent' : record.status == 'Half Day' ? 'half' : 'off'}">${record.status}</span></td>
                                <td>${record.notes}</td>
                                <td><fmt:formatDate value="${record.createdAt}" pattern="dd-MM-yyyy HH:mm:ss"/></td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty history}">
                            <tr>
                                <td colspan="7" class="text-center text-muted">No records found.</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </section>

        <!-- Navigation -->
        <div class="d-flex justify-content-center gap-2 mb-4">
            <a href="${pageContext.request.contextPath}/${isAdmin ? 'adminPanel' : 'employeeDashboard'}" class="btn btn-custom-secondary">Back to Dashboard</a>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-custom-secondary">Logout</a>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        // Admin filter (simple client-side for demo; enhance with AJAX if needed)
        document.getElementById('empFilter')?.addEventListener('change', function() {
            let selectedEmp = this.value;
            let rows = document.querySelectorAll('tbody tr');
            rows.forEach(row => {
                let empId = row.cells[0].textContent.trim();
                row.style.display = selectedEmp ? (empId === selectedEmp ? '' : 'none') : '';
            });
        });
    </script>
</body>
</html>