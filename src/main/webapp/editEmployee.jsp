<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Employee</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>

<div class="nav-bar">
    <a href="index.jsp" class="nav-link">Dashboard</a>
    <a href="ViewEmployeeServlet" class="nav-link">Employees</a>
    <a href="addEmployee.jsp" class="nav-link">Add New</a>
</div>

<div class="container" style="max-width:500px;">
    <div class="card">
        <h2 style="text-align:center; margin-bottom:20px;">Edit Employee</h2>

        <%
            String id = request.getParameter("id");
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String department = request.getParameter("department");
            String salary = request.getParameter("salary");
        %>

        <form action="UpdateEmployeeServlet" method="post">

            <input type="hidden" name="id" value="<%= id %>">

            <div class="form-group">
                <label>Full Name</label>
                <input type="text" name="name" value="<%= name %>" required>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <input type="email" name="email" value="<%= email %>" required>
            </div>

            <div class="form-group">
                <label>Department</label>
                <input type="text" name="department" value="<%= department %>" required>
            </div>

            <div class="form-group">
                <label>Salary</label>
                <input type="number" name="salary" step="0.01"
                       value="<%= salary %>" required>
            </div>

            <div style="display:flex; gap:10px; margin-top:20px;">
                <a href="ViewEmployeeServlet" class="btn btn-primary"
                   style="flex:1; background-color:#95a5a6;">Cancel</a>
                <input type="submit" value="Update Employee"
                       class="btn btn-warning" style="flex:1;">
            </div>

        </form>
    </div>
</div>

</body>
</html>
