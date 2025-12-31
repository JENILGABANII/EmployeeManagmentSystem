<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
          rel="stylesheet"
          integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
          crossorigin="anonymous">
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center">Employee Login</h2>

    <%-- Display error message if present --%>
    <% if(request.getAttribute("error") != null) { %>
        <div class="alert alert-danger w-50 mx-auto">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>
    <form action="${pageContext.request.contextPath}/login" method="post" class="w-50 mx-auto">
        <div class="mb-3">
            <label for="email" class="form-label">Email</label>
            <input type="text" name="email" class="form-control" id="email" required>
        </div>
        <div class="mb-3">
            <label for="password" class="form-label">Password</label>
            <input type="password" name="password" class="form-control" id="password" required>
        </div>
        <button type="submit" class="btn btn-primary" >Login</button>
        <a href="register.jsp" class="btn btn-link">Register</a>
    </form>
</div>
</body>
</html>