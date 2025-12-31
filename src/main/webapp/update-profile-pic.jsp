<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.emp.Employee" %>
<%
    Employee currentEmployee = (Employee) session.getAttribute("employee");
    if (currentEmployee == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
    String uploadMessage = (String) session.getAttribute("uploadMessage");
    Boolean uploadSuccess = (Boolean) session.getAttribute("uploadSuccess");
    if (uploadMessage != null) {
        session.removeAttribute("uploadMessage");
        session.removeAttribute("uploadSuccess");
    }
    String currentPic = (currentEmployee.getProfilePic() != null && !currentEmployee.getProfilePic().equals("default-avatar.jpg"))
        ? request.getContextPath() + "/uploads/" + currentEmployee.getProfilePic()
        : "https://via.placeholder.com/120x120/6366f1/ffffff?text=UP";  // Enhanced fallback: Use initial letter if possible
    if (currentPic.contains("placeholder") && currentEmployee.getName() != null) {
        currentPic = "https://via.placeholder.com/120x120/6366f1/ffffff?text=" + currentEmployee.getName().substring(0,1).toUpperCase();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Profile Picture - Employee Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #6366f1;
            --secondary-color: #8b5cf6;
            --success-color: #10b981;
            --danger-color: #ef4444;
            --warning-color: #f59e0b;
            --bg-light: #f8fafc;
            --bg-white: #ffffff;
            --text-dark: #1e293b;
            --text-muted: #64748b;
            --border-color: #e2e8f0;
            --shadow-sm: 0 1px 2px 0 rgb(0 0 0 / 0.05);
            --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
            --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1);
            --radius: 12px;
        }
        * { font-family: 'Inter', sans-serif; }
        body {
            background: linear-gradient(135deg, var(--bg-light) 0%, #e2e8f0 100%);
            min-height: 100vh;
            margin: 0;
            padding: 20px 0;
            color: var(--text-dark);
        }
        .container { max-width: 500px; margin: 0 auto; background: var(--bg-white); border-radius: var(--radius); box-shadow: var(--shadow-lg); overflow: hidden; }
        .header {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            color: white; padding: 40px 30px; text-align: center;
        }
        .header h1 { font-size: 1.75rem; font-weight: 700; margin: 0 0 10px 0; }
        .header p { font-size: 0.95rem; opacity: 0.9; margin: 0; }
        .content { padding: 40px 30px; }
        .profile-preview { text-align: center; margin-bottom: 30px; }
        .profile-img {
            width: 120px; height: 120px; border-radius: 50%; object-fit: cover;
            border: 4px solid var(--bg-light); box-shadow: var(--shadow-md); margin-bottom: 15px;
            transition: transform 0.3s ease;
        }
        .profile-img:hover { transform: scale(1.05); }
        .upload-area {
            border: 2px dashed var(--border-color); border-radius: var(--radius); padding: 40px 20px;
            text-align: center; transition: all 0.3s ease; background: var(--bg-light); cursor: pointer;
            position: relative; overflow: hidden;
        }
        .upload-area.dragover {
            border-color: var(--success-color); background: rgba(16, 185, 129, 0.05);
        }
        .upload-area i { font-size: 3rem; color: var(--text-muted); margin-bottom: 15px; transition: color 0.3s ease; }
        .upload-area:hover i, .upload-area.dragover i { color: var(--primary-color); }
        .upload-area .upload-text { font-weight: 500; color: var(--text-dark); margin-bottom: 5px; }
        .upload-area .upload-subtext { color: var(--text-muted); font-size: 0.9rem; }
        .file-input {
            position: absolute; top: 0; left: 0; width: 100%; height: 100%; opacity: 0; cursor: pointer;
            z-index: 2;
        }
        .btn-upload {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
            border: none; color: white; padding: 12px 30px; border-radius: 8px; font-weight: 600;
            transition: all 0.3s ease; box-shadow: var(--shadow-sm); width: 100%;
        }
        .btn-upload:hover { transform: translateY(-2px); box-shadow: var(--shadow-md); }
        .btn-upload:disabled { opacity: 0.7; cursor: not-allowed; transform: none; }
        .spinner { display: none; margin-right: 8px; }
        .message {
            padding: 12px 16px; border-radius: 8px; margin-bottom: 20px; font-weight: 500;
            display: flex; align-items: center;
        }
        .message.success { background: #d1fae5; color: #065f46; border: 1px solid #a7f3d0; }
        .message.error { background: #fee2e2; color: #991b1b; border: 1px solid #fecaca; }
        .btn-back {
            background: var(--bg-light); color: var(--text-dark); border: 1px solid var(--border-color);
            padding: 10px 20px; border-radius: 8px; text-decoration: none; font-weight: 500;
            transition: all 0.3s ease; display: inline-block; margin-top: 20px;
        }
        .btn-back:hover { background: var(--border-color); color: var(--text-dark); }
        @media (max-width: 576px) {
            .container { margin: 10px; }
            .content { padding: 30px 20px; }
            .header { padding: 30px 20px; }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <i class="fas fa-user-circle fa-3x mb-3 d-block"></i>
            <h1>Update Profile Picture</h1>
            <p>Choose a professional photo to represent yourself in the system</p>
        </div>
        <div class="content">
            <% if (uploadMessage != null && !uploadMessage.isEmpty()) { %>
                <div class="message <%= uploadSuccess != null && uploadSuccess ? "success" : "error" %>">
                    <i class="fas <%= uploadSuccess != null && uploadSuccess ? "fa-check-circle" : "fa-exclamation-triangle" %> me-2"></i>
                    <%= uploadMessage %>
                </div>
            <% } %>
            <div class="profile-preview">
                <img src="<%= currentPic %>" alt="Current Profile Picture" class="profile-img" id="previewImg" onerror="this.src='https://via.placeholder.com/120x120/6366f1/ffffff?text=ERR'">  <!-- New: onerror fallback -->
                <p class="text-muted small mt-2">Current Profile Picture</p>
            </div>
            <form id="uploadForm" action="${pageContext.request.contextPath}/updateProfilePic" method="post" enctype="multipart/form-data">
                <div class="upload-area" id="uploadArea">
                    <i class="fas fa-cloud-upload-alt"></i>
                    <div class="upload-text">Drop your image here or click to browse</div>
                    <div class="upload-subtext">Supports JPG, PNG, GIF. Max size: 5MB.</div>
                    <input type="file" id="profilePic" name="profilePic" class="file-input" accept="image/jpeg,image/jpg,image/png,image/gif" required>
                </div>
                <div class="text-center mt-3">
                    <button type="submit" class="btn-upload" id="submitBtn">
                        <i class="fas fa-spinner fa-spin spinner"></i>
                        <i class="fas fa-save me-2" id="saveIcon"></i>Update Profile Picture
                    </button>
                </div>
            </form>
            <div class="text-center">
                <a href="account.jsp" class="btn-back">
                    <i class="fas fa-arrow-left me-2"></i>Back to Account Settings
                </a>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eNMT3cJRb8t8" crossorigin="anonymous"></script>
    <script>
        console.log("Current profile pic in session: <%= currentEmployee.getProfilePic() %>");  // Debug: Check on load
        // ... (JS unchanged from previous)
        const uploadArea = document.getElementById('uploadArea');
        const fileInput = document.getElementById('profilePic');
        const previewImg = document.getElementById('previewImg');
        const submitBtn = document.getElementById('submitBtn');
        const spinner = document.querySelector('.spinner');
        const saveIcon = document.getElementById('saveIcon');
        const form = document.getElementById('uploadForm');

        // Click to open file dialog
        uploadArea.addEventListener('click', function(e) {
            console.log('Upload area clicked - triggering file input');
            fileInput.click();
        });

        // File selection and preview
        fileInput.addEventListener('change', function(event) {
            console.log('File selected:', event.target.files[0]);
            const file = event.target.files[0];
            if (file) {
                // Validate size (5MB)
                if (file.size > 5 * 1024 * 1024) {
                    alert('File too large! Max 5MB.');
                    fileInput.value = '';  // Reset
                    return;
                }
                // Preview
                const reader = new FileReader();
                reader.onload = function(e) {
                    console.log('Preview loaded successfully');
                    previewImg.src = e.target.result;
                    previewImg.style.borderColor = 'var(--success-color)';
                };
                reader.onerror = function() {
                    console.error('Preview failed to load');
                    alert('Failed to preview image. Please try another file.');
                };
                reader.readAsDataURL(file);
            }
        });

        // Drag & Drop Support (unchanged)
        ['dragenter', 'dragover', 'dragleave', 'drop'].forEach(eventName => {
            uploadArea.addEventListener(eventName, preventDefaults, false);
        });

        function preventDefaults(e) {
            e.preventDefault();
            e.stopPropagation();
        }

        ['dragenter', 'dragover'].forEach(eventName => {
            uploadArea.addEventListener(eventName, highlight, false);
        });

        ['dragleave', 'drop'].forEach(eventName => {
            uploadArea.addEventListener(eventName, unhighlight, false);
        });

        function highlight(e) {
            uploadArea.classList.add('dragover');
        }

        function unhighlight(e) {
            uploadArea.classList.remove('dragover');
        }

        uploadArea.addEventListener('drop', handleDrop, false);

        function handleDrop(e) {
            const dt = e.dataTransfer;
            const files = dt.files;
            console.log('Files dropped:', files);
            if (files.length > 0) {
                fileInput.files = files;
                // Trigger change event for preview
                const changeEvent = new Event('change', { bubbles: true });
                fileInput.dispatchEvent(changeEvent);
            }
        }

        // Submit with loading
        form.addEventListener('submit', function() {
            console.log('Form submitting...');
            submitBtn.disabled = true;
            spinner.style.display = 'inline-block';
            saveIcon.style.display = 'none';
        });
    </script>
</body>
</html>