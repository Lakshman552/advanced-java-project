
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.model.Student" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    List<Student> students =
        (List<Student>) request.getAttribute("students");

    if (students == null) {
        response.sendRedirect("ViewStudentsServlet");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Students</title>

<style>
body {
    margin: 0;
    padding: 35px;
    font-family: Arial, sans-serif;
    background: #f1f5f9;
}

.container {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 3px 12px #ddd;
}

h2 {
    color: #172554;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 25px;
}

th, td {
    padding: 14px;
    text-align: left;
    border-bottom: 1px solid #ddd;
}

th {
    background: #172554;
    color: white;
}

tr:hover {
    background: #f1f5f9;
}

.back {
    display: inline-block;
    margin-top: 25px;
    padding: 12px 20px;
    background: #2563eb;
    color: white;
    text-decoration: none;
    border-radius: 6px;
}

.empty {
    text-align: center;
    color: gray;
    padding: 25px;
}
</style>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/app-ui.css">
      
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/white-space-ui.css">
      
</head>

<body>

<div class="container">

    <h2>Manage Students</h2>
    <% if ("success".equals(request.getParameter("deleted"))) { %>
    <p style="color:green;">
        Student deleted successfully!
    </p>
<% } %>

<% if ("failed".equals(request.getParameter("deleted"))) { %>
    <p style="color:red;">
        Student deletion failed!
    </p>
<% } %>
    
<input
    type="text"
    id="studentSearch"
    placeholder="Search by name, email, mobile or department..."
    onkeyup="searchStudents()"
    style="width:100%; padding:13px; margin:15px 0;
           border:1px solid #ccc; border-radius:7px;
           font-size:16px;">
    

    <p>Total Students: <%= students.size() %></p>

    <table id="studentsTable">

        <tr>
            <th>Student ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Mobile</th>
            <th>Department</th>
            <th>Action</th>
        </tr>

        <% if (students.isEmpty()) { %>

            <tr>
                <td colspan="6" class="empty">
                    No students registered yet.
                </td>
            </tr>

        <% } else { %>

            <% for (Student s : students) { %>

                <tr>
                    <td><%= s.getId() %></td>
                    <td><%= s.getName() %></td>
                    <td><%= s.getEmail() %></td>
                    <td><%= s.getMobile() %></td>
                    <td><%= s.getDepartment() %></td>
                    <td>

    <a href="StudentEditServlet?id=<%= s.getId() %>"
       style="background:#2563eb;color:white;
       padding:8px 15px;text-decoration:none;
       border-radius:5px;">
       Edit
    </a>

    <form action="DeleteStudentServlet"
          method="post"
          style="display:inline;"
          onsubmit="return confirm('Delete this student?');">

        <input type="hidden"
               name="id"
               value="<%= s.getId() %>">

        <button type="submit"
                style="background:#dc2626;color:white;
                       padding:8px 15px;border:0;
                       border-radius:5px;">
            Delete
        </button>

    </form>

</td>
                </tr>

            <% } %>

        <% } %>

    </table>

    <a href="admin-dashboard.jsp" class="back">
        Back to Dashboard
    </a>

</div>

<script>
function searchStudents() {

    let input = document.getElementById("studentSearch");
    let filter = input.value.toLowerCase();

    let table = document.getElementById("studentsTable");
    let rows = table.getElementsByTagName("tr");

    for (let i = 1; i < rows.length; i++) {

        let rowText = rows[i].innerText.toLowerCase();

        if (rowText.includes(filter)) {
            rows[i].style.display = "";
        } else {
            rows[i].style.display = "none";
        }
    }
}
</script>


</body>
</html>
