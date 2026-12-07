
<!DOCTYPE html>
<html>
<head>
    <title>Student Registration</title>

    <style>
        body {
            font-family: Arial;
            background: #eef2f7;
            text-align: center;
        }

        .container {
            width: 350px;
            margin: 50px auto;
            background: white;
            padding: 25px;
            border-radius: 10px;
        }

        input, select {
            width: 90%;
            padding: 10px;
            margin: 10px;
        }

        button {
            background: #2563eb;
            color: white;
            padding: 12px 25px;
            border: none;
            cursor: pointer;
        }
    </style>
    <link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<div class="container">

    <h2>Student Registration</h2>

    <p style="color:red">${message}</p>

    <form action="RegisterStudent" method="post">

        <input type="text" name="name"
               placeholder="Enter Name" required>

        <input type="email" name="email"
               placeholder="Enter Email" required>

        <input type="password" name="password"
               placeholder="Enter Password" required>

        <input type="text" name="mobile"
               placeholder="Enter Mobile Number" required>

        <select name="department" required>
            <option value="">Select Department</option>
            <option value="CSE">CSE</option>
            <option value="ECE">ECE</option>
            <option value="EEE">EEE</option>
            <option value="IT">IT</option>
        </select>

        <br>

        <button type="submit">Register</button>

    </form>

    <p>Already registered?
       <a href="login.jsp">Login Here</a>
    </p>

</div>


</body>
</html>
