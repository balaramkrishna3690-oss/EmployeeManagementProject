package controllerLayer;

import daoLayer.EmployeeDAO;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
@WebServlet("/DeleteEmployeeServlet")

public class DeleteEmployeeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        EmployeeDAO dao = new EmployeeDAO();
        dao.deleteEmployee(id);
        resp.sendRedirect("ViewEmployeeServlet");
    }
}
