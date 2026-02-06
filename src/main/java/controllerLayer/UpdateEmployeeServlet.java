package controllerLayer;

import daoLayer.EmployeeDAO;
import modelLayer.Employee; 
import javax.servlet.*; 
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
@WebServlet("/UpdateEmployeeServlet")
public class UpdateEmployeeServlet extends HttpServlet {
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		Employee emp = new Employee(); 
		emp.setId(Integer.parseInt(req.getParameter("id")));
		emp.setName(req.getParameter("name"));
		emp.setEmail(req.getParameter("email"));
		emp.setDepartment(req.getParameter("department"));
		emp.setSalary(Double.parseDouble(req.getParameter("salary")));
		EmployeeDAO dao = new EmployeeDAO();
		boolean status = dao.updateEmployee(emp);
		if (status) 
		{ resp.sendRedirect("ViewEmployeeServlet");
		} else { resp.sendRedirect("error.jsp");
		}}}