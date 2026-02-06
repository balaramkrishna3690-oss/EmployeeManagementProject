package controllerLayer;

import daoLayer.EmployeeDAO;
import modelLayer.Employee;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;
@WebServlet("/ViewEmployeeServlet")

public class ViewEmployeeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        EmployeeDAO dao = new EmployeeDAO();
        List<Employee> list = dao.getAllEmployees();

        // 🔴 THIS NAME MUST MATCH JSP
        request.setAttribute("empList", list);

        RequestDispatcher rd = request.getRequestDispatcher("view.jsp");
        rd.forward(request, response);
    }
}
