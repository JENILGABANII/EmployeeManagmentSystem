<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ page import="com.emp.Employee" %>
<%@ page import="com.Dbconnection.Dbconnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="java.time.LocalDate" %>
<%@ page import="java.time.temporal.ChronoUnit" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Leaves - Heally Your Finnily Web Application</title>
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
        .badge-leave {
            font-size: 0.75rem;
            padding: 0.5em 0.75em;
        }
        .badge-pending { background: #fff3cd; color: #856404; }
        .badge-approved { background: #d1edff; color: #0c5460; }
        .badge-rejected { background: #f8d7da; color: #721c24; }
        /* Professional Action Buttons */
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
        }
        .btn-edit {
            background-color: #0d6efd;
            border-color: #0d6efd;
            color: white;
        }
        .btn-edit:hover {
            background-color: #0b5ed7;
            border-color: #0a58ca;
            color: white;
        }
        .btn-delete {
            background-color: #dc3545;
            border-color: #dc3545;
            color: white;
            margin-left: 0.25rem;
        }
        .btn-delete:hover {
            background-color: #bb2d3b;
            border-color: #b02a37;
            color: white;
        }
        .modal-header { border-bottom: 1px solid var(--border-light); }
        .modal-footer { border-top: 1px solid var(--border-light); }
        @media (max-width: 992px) {
            .sidebar { width: 100%; height: auto; position: relative; border-right: none; border-bottom: 1px solid var(--border-light); }
            .main-content { margin-left: 0; padding: 16px; }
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

        // Handle leave messages
        String message = (String) session.getAttribute("leaveMessage");
        Boolean isSuccess = (Boolean) session.getAttribute("leaveSuccess");
        if (message != null) {
            session.removeAttribute("leaveMessage");
            session.removeAttribute("leaveSuccess");
        }
        pageContext.setAttribute("message", message);
        pageContext.setAttribute("isSuccess", isSuccess);

        // Fetch leaves from database for the current employee
        List<Map<String, Object>> leaves = new ArrayList<>();
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        try {
            conn = Dbconnection.getconnection();
            String sql = "SELECT id, leave_type, from_date, to_date, duration, reason, status, applied_date FROM leave_applications WHERE employee_id = ? ORDER BY applied_date DESC";
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, currentEmployee.getId());
            rs = pstmt.executeQuery();

            while (rs.next()) {
                Map<String, Object> leave = new HashMap<>();
                leave.put("id", rs.getInt("id"));
                leave.put("type", rs.getString("leave_type"));
                leave.put("fromDate", rs.getDate("from_date"));
                leave.put("toDate", rs.getDate("to_date"));
                leave.put("duration", rs.getInt("duration"));
                leave.put("reason", rs.getString("reason"));
                leave.put("status", rs.getString("status"));
                leave.put("appliedDate", rs.getTimestamp("applied_date"));
                leaves.add(leave);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            // Set error message if needed
            session.setAttribute("leaveMessage", "Error fetching leave history: " + e.getMessage());
            session.setAttribute("leaveSuccess", false);
        } finally {
            if (rs != null) try { rs.close(); } catch (SQLException ignore) {}
            if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
        }
        pageContext.setAttribute("leaves", leaves);
    %>

    <!-- Sidebar Navigation -->
    <nav class="sidebar">
        <div class="sidebar-header">
            <div class="profile-avatar">
                <img src="${pageContext.request.contextPath}/uploads/${employee.profilePic}" alt="Profile Picture" onerror="this.style.display='none'; this.nextElementSibling.style.display='flex';">
                <i class="fas fa-user" style="display: none;"></i>
            </div>
            <h5 class="mb-1">${employee.name}</h5>
            <p class="mb-0 small opacity-75">${employee.department} Dept.</p>
        </div>
        <div class="sidebar-nav">
            <a class="nav-link" href="${pageContext.request.contextPath}/userPanel"><i class="fas fa-home"></i> Dashboard</a>
            <a class="nav-link" href="#"><i class="fas fa-building"></i> Enterprise</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/profile.jsp"><i class="fas fa-user"></i> Profile</a>
            <a class="nav-link" href="attendance.jsp"><i class="fas fa-clock"></i> Attendance</a>
            <a class="nav-link active" href="${pageContext.request.contextPath}/leaves.jsp"><i class="fas fa-calendar-check"></i> Leaves</a>
            <a class="nav-link" href="account.jsp"><i class="fas fa-shield-alt"></i> Account & Security</a>
        </div>
    </nav>

    <!-- Main Content Area -->
    <main class="main-content">
        <!-- Top Bar -->
        <header class="navbar-top">
            <div>
                <h1 class="mb-0">Heally Your Finnily Web Application</h1>
                <small class="text-secondary">Leaves Management</small>
            </div>
            <div class="nav-actions">
                <span>ID: ${employee.id}</span>
                <button class="btn-logout" onclick="window.location.href='${pageContext.request.contextPath}/logout';">
                    <i class="fas fa-power-off me-1"></i> Logout
                </button>
            </div>
        </header>

        <!-- Apply Leave Section -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-plus-circle me-2" style="color: var(--accent-warm);"></i>Apply for Leave</h3>
            </div>

            <!-- Display Message if Present -->
            <c:if test="${not empty message}">
                <div class="alert ${isSuccess ? 'alert-success' : 'alert-danger'} alert-dismissible fade show" role="alert">
                    ${message}
                    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                </div>
            </c:if>

            <!-- Apply Leave Form -->
            <form action="${pageContext.request.contextPath}/applyLeave" method="post" class="row g-3">
                <div class="col-md-6">
                    <label for="leaveType" class="form-label">Leave Type</label>
                    <select class="form-select" id="leaveType" name="leaveType" required>
                        <option value="">Select Leave Type</option>
                        <option value="Sick Leave">Sick Leave</option>
                        <option value="Casual Leave">Casual Leave</option>
                        <option value="Annual Leave">Annual Leave</option>
                        <option value="Maternity Leave">Maternity Leave</option>
                        <option value="Paternity Leave">Paternity Leave</option>
                        <option value="Unpaid Leave">Unpaid Leave</option>
                        <option value="Compensatory Off (Comp Off)">Compensatory Off (Comp Off)</option>
                        <option value="Work From Home (WFH)">Work From Home (WFH)</option>
                        <option value="Half Day Leave">Half Day Leave</option>
                        <option value="Bereavement Leave">Bereavement Leave</option>
                        <option value="Marriage Leave">Marriage Leave</option>
                        <option value="Study / Exam Leave">Study / Exam Leave</option>
                        <option value="Public Holiday Leave">Public Holiday Leave</option>
                        <option value="Earned Leave (EL)">Earned Leave (EL)</option>
                        <option value="On Duty / Official Work">On Duty / Official Work</option>
                        <option value="Sabbatical Leave">Sabbatical Leave</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <label for="fromDate" class="form-label">From Date</label>
                    <input type="date" class="form-control" id="fromDate" name="fromDate" required>
                </div>
                <div class="col-md-3">
                    <label for="toDate" class="form-label">To Date</label>
                    <input type="date" class="form-control" id="toDate" name="toDate" required>
                </div>
                <div class="col-12">
                    <label for="reason" class="form-label">Reason</label>
                    <textarea class="form-control" id="reason" name="reason" rows="4" placeholder="Enter reason for leave..." required></textarea>
                </div>
                <div class="col-12">
                    <div class="d-flex gap-2 justify-content-end">
                        <button type="reset" class="btn btn-custom-secondary">Reset</button>
                        <button type="submit" class="btn btn-custom-primary">Apply Leave</button>
                    </div>
                </div>
            </form>
        </section>

        <!-- Leave History Section -->
        <section class="section-card">
            <div class="section-header">
                <h3><i class="fas fa-list me-2" style="color: var(--accent-warm);"></i>Leave History</h3>
            </div>
            <div class="table-responsive">
                <table class="table table-leave table-hover">
                    <thead>
                        <tr>
                            <th>Leave Type</th>
                            <th>From Date</th>
                            <th>To Date</th>
                            <th>Duration (Days)</th>
                            <th>Reason</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="leave" items="${leaves}">
                            <tr>
                                <td>${leave.type}</td>
                                <td>${leave.fromDate}</td>
                                <td>${leave.toDate}</td>
                                <td>${leave.duration}</td>
                                <td>${fn:substring(leave.reason, 0, 50)}${fn:length(leave.reason) > 50 ? '...' : ''}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${leave.status == 'Pending'}">
                                            <span class="badge badge-leave badge-pending">${leave.status}</span>
                                        </c:when>
                                        <c:when test="${leave.status == 'Approved'}">
                                            <span class="badge badge-leave badge-approved">${leave.status}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-leave badge-rejected">${leave.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="action-buttons">
                                    <c:if test="${leave.status == 'Pending'}">
                                        <button class="btn btn-edit" onclick="editLeave(${leave.id}, '${leave.type}', '${leave.fromDate}', '${leave.toDate}', '${fn:escapeXml(leave.reason)}')" title="Edit">
                                            <i class="fas fa-edit"></i>
                                        </button>
                                        <button class="btn btn-delete" onclick="deleteLeave(${leave.id})" title="Delete">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </c:if>
                                    <c:if test="${leave.status != 'Pending'}">
                                        <span class="text-muted small">No actions available</span>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty leaves}">
                            <tr>
                                <td colspan="7" class="text-center text-muted">No leaves applied yet. Apply for your first leave above!</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </section>
    </main>

    <!-- Edit Leave Modal -->
    <div class="modal fade" id="editLeaveModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Edit Leave Application</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="${pageContext.request.contextPath}/updateLeave" method="post">
                    <div class="modal-body">
                        <input type="hidden" id="editLeaveId" name="leaveId">
                        <div class="mb-3">
                            <label for="editLeaveType" class="form-label">Leave Type</label>
                            <select class="form-select" id="editLeaveType" name="leaveType" required>
                                <option value="">Select Leave Type</option>
                                <option value="Sick Leave">Sick Leave</option>
                                <option value="Casual Leave">Casual Leave</option>
                                <option value="Annual Leave">Annual Leave</option>
                                <option value="Maternity Leave">Maternity Leave</option>
                                <option value="Paternity Leave">Paternity Leave</option>
                                <option value="Unpaid Leave">Unpaid Leave</option>
                                <option value="Compensatory Off (Comp Off)">Compensatory Off (Comp Off)</option>
                                <option value="Work From Home (WFH)">Work From Home (WFH)</option>
                                <option value="Half Day Leave">Half Day Leave</option>
                                <option value="Bereavement Leave">Bereavement Leave</option>
                                <option value="Marriage Leave">Marriage Leave</option>
                                <option value="Study / Exam Leave">Study / Exam Leave</option>
                                <option value="Public Holiday Leave">Public Holiday Leave</option>
                                <option value="Earned Leave (EL)">Earned Leave (EL)</option>
                                <option value="On Duty / Official Work">On Duty / Official Work</option>
                                <option value="Sabbatical Leave">Sabbatical Leave</option>
                            </select>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="editFromDate" class="form-label">From Date</label>
                                <input type="date" class="form-control" id="editFromDate" name="fromDate" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="editToDate" class="form-label">To Date</label>
                                <input type="date" class="form-control" id="editToDate" name="toDate" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label for="editReason" class="form-label">Reason</label>
                            <textarea class="form-control" id="editReason" name="reason" rows="4" required></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary">Update Leave</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div class="modal fade" id="deleteLeaveModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Confirm Delete</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    Are you sure you want to delete this leave application? This action cannot be undone.
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <form id="deleteForm" action="${pageContext.request.contextPath}/deleteLeave" method="post" style="display: inline;">
                        <input type="hidden" id="deleteLeaveId" name="leaveId">
                        <button type="submit" class="btn btn-danger">Delete</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        // Edit Leave Function
        function editLeave(id, type, fromDate, toDate, reason) {
            document.getElementById('editLeaveId').value = id;
            document.getElementById('editLeaveType').value = type;
            document.getElementById('editFromDate').value = fromDate;
            document.getElementById('editToDate').value = toDate;
            document.getElementById('editReason').value = reason;
            new bootstrap.Modal(document.getElementById('editLeaveModal')).show();
        }

        // Delete Leave Function
        function deleteLeave(id) {
            document.getElementById('deleteLeaveId').value = id;
            new bootstrap.Modal(document.getElementById('deleteLeaveModal')).show();
        }

        // Date validation for edit modal
        document.getElementById('editToDate').addEventListener('change', function() {
            const fromDate = document.getElementById('editFromDate').value;
            const toDate = this.value;
            if (fromDate && toDate && new Date(toDate) < new Date(fromDate)) {
                alert('To Date must be greater than or equal to From Date.');
                this.value = '';
            }
        });

        // Auto-fill To Date in edit modal
        document.getElementById('editFromDate').addEventListener('change', function() {
            if (!document.getElementById('editToDate').value) {
                document.getElementById('editToDate').value = this.value;
            }
        });
    </script>
</body>
</html>