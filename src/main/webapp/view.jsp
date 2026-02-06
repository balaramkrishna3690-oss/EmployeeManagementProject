<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="modelLayer.Employee" %>
<%@ page import="java.net.URLEncoder" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Employees</title>
    <link rel="stylesheet" href="css/styles.css">
</head>

<body>

<div class="nav-bar">
    <a href="index.jsp" class="nav-link">Dashboard</a>
    <a href="ViewEmployeeServlet" class="nav-link active">Employees</a>
    <a href="addEmployee.jsp" class="nav-link">Add New</a>
</div>

<div class="container">

    <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:20px;">
        <h2>Employee List</h2>
    </div>

    <div style="overflow-x:auto;">
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Department</th>
                    <th>Salary</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>
                <%
                    List<Employee> list = (List<Employee>) request.getAttribute("empList");

                    if (list != null && !list.isEmpty()) {
                        for (Employee e : list) {

                            String nameEnc = URLEncoder.encode(e.getName(), "UTF-8");
                            String emailEnc = URLEncoder.encode(e.getEmail(), "UTF-8");
                            String deptEnc = URLEncoder.encode(e.getDepartment(), "UTF-8");
                %>

                <tr>
                    <td><%= e.getId() %></td>
                    <td><%= e.getName() %></td>
                    <td><%= e.getEmail() %></td>
                    <td><%= e.getDepartment() %></td>
                    <td>$<%= String.format("%.2f", e.getSalary()) %></td>

                    <td>
                        <!-- ✅ FIXED EDIT BUTTON (SINGLE LINE HREF) -->
                        <a href="editEmployee.jsp?id=<%=e.getId()%>&name=<%=nameEnc%>&email=<%=emailEnc%>&department=<%=deptEnc%>&salary=<%=e.getSalary()%>"
                           class="btn btn-warning"
                           style="padding:5px 10px;">
                            Edit
                        </a>

                        <!-- DELETE BUTTON -->
                        <a href="DeleteEmployeeServlet?id=<%=e.getId()%>"
                           class="btn btn-danger"
                           style="padding:5px 10px;"
                           onclick="return confirm('Are you sure you want to delete <%= e.getName() %>?')">
                            Delete
                        </a>
                    </td>
                </tr>

                <%
                        }
                    } else {
                %>

                <tr>
                    <td colspan="6" style="text-align:center; padding:30px; color:#777;">
                        No employees found.
                        <a href="addEmployee.jsp">Add one now</a>.
                    </td>
                </tr>

                <%
                    }
                %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
