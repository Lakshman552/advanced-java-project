
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>CourseHub - Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    margin: 0;
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #14265d, #3157d5, #7048df);
}

.login-card {
    width: 420px;
    max-width: 92%;
    background: white;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 15px 45px rgba(0,0,0,0.25);
}

.brand {
    text-align: center;
    color: #3157d5;
    font-size: 28px;
    font-weight: bold;
}

.subtitle {
    text-align: center;
    color: #777;
    margin-bottom: 25px;
}

.role-btn {
    width: 50%;
    padding: 12px;
    border: 1px solid #3157d5;
    background: white;
    color: #3157d5;
    font-weight: bold;
}

.role-btn.active {
    background: #3157d5;
    color: white;
}

.role-buttons {
    display: flex;
    margin-bottom: 25px;
}

.role-btn:first-child {
    border-radius: 8px 0 0 8px;
}

.role-btn:last-child {
    border-radius: 0 8px 8px 0;
}

.form-control {
    padding: 12px;
    margin-bottom: 18px;
}

.login-btn {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 8px;
    background: #3157d5;
    color: white;
    font-weight: bold;
}

.login-btn:hover {
    background: #203fae;
}

.register-link {
    text-align: center;
    margin-top: 20px;
}

.error {
    color: red;
    text-align: center;
}
</style>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<div class="login-card">

    <div class="brand">CourseHub</div>
    <p class="subtitle">Welcome! Login to continue</p>

    <% if (request.getAttribute("message") != null) { %>
        <p class="error"><%= request.getAttribute("message") %></p>
    <% } %>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <p class="error">Invalid username or password!</p>
    <% } %>

    <div class="role-buttons">
        <button type="button" id="studentBtn"
                class="role-btn active"
                onclick="changeRole('student')">
            Student
        </button>

        <button type="button" id="adminBtn"
                class="role-btn"
                onclick="changeRole('admin')">
            Admin
        </button>
    </div>

    <h5 class="text-center mb-4" id="loginTitle">
        Student Login
    </h5>

    <form id="loginForm" action="LoginServlet" method="post">

        <div id="studentFields">
            <label>Email Address</label>
            <input type="email" name="email"
                   class="form-control"
                   placeholder="Enter student email" required>

            <label>Password</label>
            <input type="password" name="password"
                   class="form-control"
                   placeholder="Enter password" required>
        </div>

        <div id="adminFields" style="display:none;">
            <label>Admin Username</label>
            <input type="text" name="username"
                   class="form-control"
                   placeholder="Enter admin username" disabled>

            <label>Password</label>
            <input type="password" name="password"
                   class="form-control"
                   placeholder="Enter admin password" disabled>
        </div>

        <button type="submit" class="login-btn">
            Login
        </button>

    </form>

    <div class="register-link" id="registerSection">
        New Student?
        <a href="register.jsp">Register Here</a>
    </div>

    <p class="text-center mt-3">
        <a href="index.jsp">Back to Home</a>
    </p>

</div>

<script>
function changeRole(role) {

    const studentFields = document.getElementById("studentFields");
    const adminFields = document.getElementById("adminFields");
    const form = document.getElementById("loginForm");

    const studentBtn = document.getElementById("studentBtn");
    const adminBtn = document.getElementById("adminBtn");

    const registerSection = document.getElementById("registerSection");
    const title = document.getElementById("loginTitle");

    if (role === "student") {

        form.action = "LoginServlet";

        studentFields.style.display = "block";
        adminFields.style.display = "none";

        studentFields.querySelectorAll("input").forEach(input => {
            input.disabled = false;
        });

        adminFields.querySelectorAll("input").forEach(input => {
            input.disabled = true;
        });

        studentBtn.classList.add("active");
        adminBtn.classList.remove("active");

        registerSection.style.display = "block";
        title.innerText = "Student Login";

    } else {

        form.action = "AdminLoginServlet";

        studentFields.style.display = "none";
        adminFields.style.display = "block";

        studentFields.querySelectorAll("input").forEach(input => {
            input.disabled = true;
        });

        adminFields.querySelectorAll("input").forEach(input => {
            input.disabled = false;
        });

        adminBtn.classList.add("active");
        studentBtn.classList.remove("active");

        registerSection.style.display = "none";
        title.innerText = "Admin Login";
    }
}
</script>

</body>
</html>
