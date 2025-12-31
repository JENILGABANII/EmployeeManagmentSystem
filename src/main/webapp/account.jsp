<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.EmployeeDao" %>
<%@ page import="java.sql.Timestamp" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.emp.Employee" %>
<%
    Employee currentEmployee = (Employee) session.getAttribute("employee");
    if (currentEmployee == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }

    // Fetch last login time with error handling
    Timestamp lastLoginTimeStamp = null;
    try {
        lastLoginTimeStamp = EmployeeDao.getLastLoginTime(currentEmployee.getEmail());
    } catch (Exception e) {
        System.err.println("JSP Error fetching last login: " + e.getMessage());
        // Fallback to "Never" if error
    }
    String lastLoginTime = (lastLoginTimeStamp != null)
        ? new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(lastLoginTimeStamp)
        : "Never";
    pageContext.setAttribute("lastLoginTime", lastLoginTime);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Account Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h1 {
            text-align: center;
            color: #333;
        }
        .section {
            margin-bottom: 30px;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .section h2 {
            margin-top: 0;
            color: #333;
        }
        .info {
            font-size: 14px;
            color: #666;
            margin: 10px 0;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        label {
            margin-top: 10px;
            font-weight: bold;
        }
        input[type="text"], input[type="email"], input[type="password"], input[type="file"] {
            padding: 10px;
            margin-top: 5px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        button {
            margin-top: 20px;
            padding: 10px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #0056b3;
        }
        .reset-password {
            background-color: #ffc107;
            color: #212529;
        }
        .reset-password:hover {
            background-color: #e0a800;
        }
        .logout-all {
            background-color: #dc3545;
        }
        .logout-all:hover {
            background-color: #c82333;
        }
        .profile-pic {
            text-align: center;
            margin-bottom: 10px;
        }
        .profile-pic img {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            border: 2px solid #ddd;
        }
        .message {
            padding: 10px;
            margin: 10px 0;
            border-radius: 4px;
        }
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        .forgot-link {
            display: inline-block;
            margin-top: 10px;
            padding: 10px 20px;
            background-color: #ffc107;
            color: #212529;
            text-decoration: none;
            border-radius: 4px;
            font-weight: bold;
        }
        .forgot-link:hover {
            background-color: #e0a800;
            color: #212529;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Account Settings</h1>

        <!-- Profile Picture Section -->
        <div class="section">
            <h2>Profile Picture</h2>
            <div class="profile-pic">
                <img src="default-avatar.jpg" alt="Profile Picture" id="profileImg">
            </div>
            <form action="update-profile-pic.jsp" method="post" enctype="multipart/form-data">


                <button type="submit">Update Profile Picture</button>
            </form>
        </div>

        <!-- Last Login Time Section -->
        <div class="section">
            <h2>Last Login Time</h2>
            <div class="info">
                Last logged in: <strong>${lastLoginTime}</strong>
            </div>
        </div>

        <!-- Forgot Password Section -->
        <div class="section">
            <h2>Forgot Password</h2>
            <p>If you need to reset your password, enter your email on the next page to receive a reset link.</p>
            <a href="forgot-password.jsp" class="forgot-link">Go to Forgot Password</a>
        </div>

        <!-- Log Out from All Devices Section -->
        <div class="section">
            <h2>Security</h2>
            <form method="post" onclick="window.location.href='${pageContext.request.contextPath}/logout';" onsubmit="return confirm('Are you sure you want to log out from all devices?');">
                <button type="submit" class="logout-all">Log Out from All Devices</button>
            </form>
        </div>

    <script>
        // Simple preview for profile picture
        document.getElementById('profilePic').addEventListener('change', function(event) {
            const file = event.target.files[0];
            if (file) {
                const reader = new FileReader();
                reader.onload = function(e) {
                    document.getElementById('profileImg').src = e.target.result;
                };
                reader.readAsDataURL(file);
            }
        });
    </script>
</body>
</html>