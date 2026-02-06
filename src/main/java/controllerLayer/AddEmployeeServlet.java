package controllerLayer;

import daoLayer.EmployeeDAO;
import modelLayer.Employee;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
@WebServlet("/AddEmployeeServlet")

public class AddEmployeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Employee emp = new Employee();
        emp.setName(req.getParameter("name"));
        emp.setEmail(req.getParameter("email"));
        emp.setDepartment(req.getParameter("department"));
        emp.setSalary(Double.parseDouble(req.getParameter("salary")));

        EmployeeDAO dao = new EmployeeDAO();
        boolean status = dao.addEmployee(emp);

        resp.sendRedirect(status ? "success.jsp" : "error.jsp");
    }
}
