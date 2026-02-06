<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Add Employee</title>
        <link rel="stylesheet" href="css/styles.css">
    </head>

    <body>

        <div class="nav-bar">
            <a href="index.jsp" class="nav-link">Dashboard</a>
            <a href="ViewEmployeeServlet" class="nav-link">Employees</a>
            <a href="addEmployee.jsp" class="nav-link active">Add New</a>
        </div>

        <div class="container" style="max-width: 500px;">
            <div class="card">
                <h2 style="text-align:center; margin-bottom: 20px;">Add New Employee</h2>

                <form action="AddEmployeeServlet" method="post">
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="name" placeholder="e.g. John Doe" required>
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <input type="email" name="email" placeholder="john@example.com" required>
                    </div>

                    <div class="form-group">
                        <label>Department</label>
                        <input type="text" name="department" placeholder="e.g. Engineering" required>
                    </div>

                    <div class="form-group">
                        <label>Salary</label>
                        <input type="number" name="salary" step="0.01" placeholder="50000.00" required>
                    </div>

                    <input type="submit" value="Save Employee" class="btn btn-success btn-block"
                        style="margin-top: 20px;">
                </form>
            </div>
        </div>

    </body>

    </html>