<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reset Password</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .container {
            max-width: 400px;
            background: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 20px;
        }
        form {
            display: flex;
            flex-direction: column;
        }
        label {
            margin-top: 10px;
            font-weight: bold;
        }
        input[type="password"] {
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
        .link-expired {
            text-align: center;
            color: #dc3545;
            font-size: 14px;
        }
        a {
            color: #007bff;
            text-decoration: none;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Reset Password</h1>
        <%
            String token = request.getParameter("token");
            String error = request.getParameter("error");
        %>
        <% if (token == null || token.isEmpty() || "invalid".equals(error)) { %>
            <div class="message error">❌ Invalid or expired token. Please request a new reset link.</div>
            <p class="link-expired"><a href="account.jsp">Back to Account Settings</a></p>
        <% } else { %>
            <p>Enter your new password. This link will expire soon.</p>
            <% if (error != null && !error.isEmpty()) { %>
                <% if ("weak".equals(error)) { %>
                    <div class="message error">❌ Password must be at least 8 characters and must match confirmation.</div>
                <% } else if ("update".equals(error)) { %>
                    <div class="message error">❌ Failed to update password. Please try again.</div>
                <% } else if ("db".equals(error)) { %>
                    <div class="message error">❌ Database error. Please try again.</div>
                <% } else if ("server".equals(error)) { %>
                    <div class="message error">❌ Server error. Please try again.</div>
                <% } %>
            <% } %>
            <form action="${pageContext.request.contextPath}/reset-password" method="post">
                <input type="hidden" name="token" value="<%= token %>">
                <label for="password">New Password:</label>
                <input type="password" id="password" name="password" required minlength="8">
                <label for="confirmPassword">Confirm New Password:</label>
                <input type="password" id="confirmPassword" name="confirmPassword" required minlength="8">
                <button type="submit">Reset Password</button>
            </form>
            <script>
                // Basic password match validation
                const form = document.querySelector('form');
                form.addEventListener('submit', function(e) {
                    const newPass = document.getElementById('password').value;
                    const confirmPass = document.getElementById('confirmPassword').value;
                    if (newPass !== confirmPass) {
                        e.preventDefault();
                        alert('Passwords do not match!');
                    }
                });
            </script>
        <% } %>
    </div>
</body>
</html>