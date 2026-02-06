<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Success</title>
        <link rel="stylesheet" href="css/styles.css">
    </head>

    <body>

        <div class="nav-bar">
            <a href="index.jsp" class="nav-link">Dashboard</a>
            <a href="ViewEmployeeServlet" class="nav-link">Employees</a>
        </div>

        <div class="container" style="max-width: 600px; text-align: center; margin-top: 100px;">
            <div class="card">
                <h1 style="color: var(--success-color); font-size: 50px; margin: 0;">✔</h1>
                <h2>Operation Successful!</h2>
                <p>The employee data has been processed correctly.</p>
                <br>
                <a href="ViewEmployeeServlet" class="btn btn-primary">View Employees</a>
                <a href="index.jsp" class="btn" style="color: #666;">Go Home</a>
            </div>
        </div>
    </body>

    </html>