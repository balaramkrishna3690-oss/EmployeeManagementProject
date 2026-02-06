<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Management System</title>
    <link rel="stylesheet" href="css/styles.css">
</head>

<body>

<!-- NAVBAR -->
<div class="nav-bar">
    <a href="index.jsp" class="nav-link active">Dashboard</a>
    <a href="ViewEmployeeServlet" class="nav-link">Employees</a>
    <a href="addEmployee.jsp" class="nav-link">Add New</a>
</div>

<!-- MAIN CONTENT -->
<div class="container dashboard">

    <h1>Employee Management System</h1>
    <p class="subtitle">
        Manage employees efficiently – add, view, update, and delete records.
    </p>

    <div class="card-grid">

        <div class="card action-card">
            <h3>Add Employee</h3>
            <p>Add a new employee to the system with full details.</p>
            <a href="addEmployee.jsp" class="btn btn-primary">Add Employee</a>
        </div>

        <div class="card action-card">
            <h3>View Employees</h3>
            <p>View, edit, or delete existing employees.</p>
            <a href="ViewEmployeeServlet" class="btn btn-warning">View Employees</a>
        </div>

    </div>
</div>

</body>
</html>
