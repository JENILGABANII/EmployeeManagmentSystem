<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Employee Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg-primary: #0f0f23;
            --bg-secondary: #1a1a2e;
            --text-primary: #ffffff;
            --text-secondary: #a0a0a0;
            --accent-blue: #3b82f6;
            --accent-green: #10b981;
            --accent-red: #ef4444;
            --border-light: #2a2a3a;
            --shadow-sm: 0 1px 3px 0 rgba(0, 0, 0, 0.3), 0 1px 2px 0 rgba(0, 0, 0, 0.2);
            --shadow-md: 0 4px 6px -1px rgba(0, 0, 0, 0.3), 0 2px 4px -1px rgba(0, 0, 0, 0.2);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.4), 0 4px 6px -2px rgba(0, 0, 0, 0.25);
        }
        * {
            font-family: 'Inter', sans-serif;
        }
        body {
            background: linear-gradient(135deg, var(--bg-primary) 0%, #16213e 100%);
            color: var(--text-primary);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .register-container {
            background: var(--bg-secondary);
            border-radius: 20px;
            padding: 40px;
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-light);
            max-width: 450px;
            width: 100%;
            backdrop-filter: blur(10px);
        }
        .register-title {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 32px;
            color: var(--text-primary);
            text-align: center;
        }
        .form-floating {
            margin-bottom: 20px;
        }
        .form-floating .form-control {
            background: rgba(255,255,255,0.05);
            border: 1px solid var(--border-light);
            color: var(--text-primary);
            border-radius: 12px;
            padding: 16px 12px;
            height: 60px;
        }
        .form-floating .form-control:focus {
            border-color: var(--accent-blue);
            box-shadow: 0 0 0 0.2rem rgba(59, 130, 246, 0.25);
            background: rgba(255,255,255,0.08);
        }
        .form-floating > label {
            color: var(--text-secondary);
            padding: 16px 12px;
        }
        .form-floating > .form-control:focus ~ label,
        .form-floating > .form-control:not(:placeholder-shown) ~ label {
            color: var(--accent-blue);
        }
        .btn-register {
            background: linear-gradient(135deg, var(--accent-blue), var(--accent-green));
            border: none;
            border-radius: 12px;
            padding: 14px 32px;
            font-weight: 600;
            color: white;
            width: 100%;
            transition: all 0.3s ease;
            box-shadow: var(--shadow-sm);
            margin-bottom: 16px;
        }
        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-md);
            color: white;
        }
        .btn-login {
            background: transparent;
            border: 1px solid var(--border-light);
            border-radius: 12px;
            padding: 14px 32px;
            font-weight: 500;
            color: var(--text-primary);
            width: 100%;
            transition: all 0.3s ease;
            text-decoration: none;
            display: block;
            text-align: center;
        }
        .btn-login:hover {
            background: var(--accent-blue);
            color: white;
            border-color: var(--accent-blue);
        }
        .error-message {
            background: rgba(239, 68, 68, 0.2);
            border: 1px solid var(--accent-red);
            border-radius: 8px;
            padding: 12px;
            color: var(--accent-red);
            font-size: 0.9rem;
            margin-top: 16px;
            display: none;
            text-align: center;
        }
        .server-error {
            background: rgba(239, 68, 68, 0.2);
            border: 1px solid var(--accent-red);
            border-radius: 8px;
            padding: 12px;
            color: var(--accent-red);
            font-size: 0.9rem;
            margin-bottom: 16px;
            text-align: center;
        }
        .eye-icon {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: var(--text-secondary);
            z-index: 10;
        }
        .password-wrapper {
            position: relative;
        }
        @media (max-width: 576px) {
            .register-container {
                padding: 24px;
                margin: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="register-container">
        <h2 class="register-title">
            <i class="fas fa-user-plus me-2"></i> Create Account
        </h2>
        <!-- Display server-side errors -->
        <c:if test="${not empty error}">
            <div class="server-error">${error}</div>
        </c:if>
        <form id="registerForm" method="POST" action="${pageContext.request.contextPath}/registerServlet">
            <div class="form-floating">
                <input type="text" class="form-control" id="name" name="name" placeholder="Full Name" required>
                <label for="name">Full Name</label>
            </div>
            <div class="form-floating">
                <input type="email" class="form-control" id="email" name="email" placeholder="Email" required>
                <label for="email">Email</label>
            </div>
            <div class="password-wrapper form-floating">
                <input type="password" class="form-control" id="password" name="password" placeholder="Password" required>
                <label for="password">Password</label>
                <i class="fas fa-eye eye-icon" onclick="togglePassword()"></i>
            </div>
            <div class="form-floating">
                <input type="text" class="form-control" id="department" name="department" placeholder="Department" required>
                <label for="department">Department</label>
            </div>
            <div class="form-floating">
                <input type="tel" class="form-control" id="phone" name="phone" placeholder="Phone Number" required>
                <label for="phone">Phone Number</label>
            </div>
            <div class="form-floating">
                <textarea class="form-control" id="address" name="address" placeholder="Address" style="height: 100px;" required></textarea>
                <label for="address">Address</label>
            </div>
            <button type="submit" class="btn btn-register">
                <i class="fas fa-check me-2"></i> Register
            </button>
            <div id="errorMessage" class="error-message">
                All fields are required.
            </div>
        </form>
        <a href="${pageContext.request.contextPath}/login" class="btn-login">
            <i class="fas fa-arrow-left me-2"></i> Already have an account? Login
        </a>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
    <script>
        // Toggle password visibility
        function togglePassword() {
            const passwordField = document.getElementById('password');
            const eyeIcon = document.querySelector('.eye-icon');
            if (passwordField.type === 'password') {
                passwordField.type = 'text';
                eyeIcon.classList.remove('fa-eye');
                eyeIcon.classList.add('fa-eye-slash');
            } else {
                passwordField.type = 'password';
                eyeIcon.classList.remove('fa-eye-slash');
                eyeIcon.classList.add('fa-eye');
            }
        }

        // Form validation on submit (Added 'name' to fields array)
        document.getElementById('registerForm').addEventListener('submit', function(event) {
            const fields = ['name', 'email', 'password', 'department', 'phone', 'address']; // Fixed: Added 'name'
            const errorMessage = document.getElementById('errorMessage');
            let allFilled = true;

            fields.forEach(function(fieldId) {
                const field = document.getElementById(fieldId);
                if (!field.value.trim()) {
                    allFilled = false;
                    field.classList.add('is-invalid');
                } else {
                    field.classList.remove('is-invalid');
                }
            });

            if (!allFilled) {
                event.preventDefault();
                errorMessage.style.display = 'block';
                errorMessage.textContent = 'All fields are required.';
                document.querySelector('.register-container').scrollIntoView({ behavior: 'smooth' });
            } else {
                errorMessage.style.display = 'none';
                const submitBtn = document.querySelector('.btn-register');
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i> Registering...';
                submitBtn.disabled = true;
            }
        });

        // Clear error on input
        document.querySelectorAll('input, textarea').forEach(function(field) {
            field.addEventListener('input', function() {
                this.classList.remove('is-invalid');
                document.getElementById('errorMessage').style.display = 'none';
            });
        });

        // Basic email validation
        document.getElementById('email').addEventListener('blur', function() {
            const email = this.value;
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (email && !emailRegex.test(email)) {
                this.classList.add('is-invalid');
                document.getElementById('errorMessage').style.display = 'block';
                document.getElementById('errorMessage').textContent = 'Please enter a valid email address.';
            }
        });

        // Basic phone validation (assuming 10 digits)
        document.getElementById('phone').addEventListener('blur', function() {
            const phone = this.value.replace(/\D/g, '');
            if (phone && phone.length !== 10) {
                this.classList.add('is-invalid');
                document.getElementById('errorMessage').style.display = 'block';
                document.getElementById('errorMessage').textContent = 'Phone number must be 10 digits.';
            }
        });
    </script>
</body>
</html>