<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <meta charset="UTF-8">
        <title>Error</title>
        <link rel="stylesheet" href="css/styles.css">
    </head>

    <body>

        <div class="nav-bar">
            <a href="index.jsp" class="nav-link">Dashboard</a>
        </div>

        <div class="container" style="max-width: 600px; text-align: center; margin-top: 100px;">
            <div class="card" style="border-top: 4px solid var(--danger-color);">
                <h1 style="color: var(--danger-color); font-size: 50px; margin: 0;">✖</h1>
                <h2>Something went wrong!</h2>
                <p>There was an issue processing your request. Please try again.</p>
                <br>
                <a href="index.jsp" class="btn btn-primary">Go Home</a>
            </div>
        </div>
    </body>

    </html>