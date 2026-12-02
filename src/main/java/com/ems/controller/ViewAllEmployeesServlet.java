package com.ems.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ems.dao.EmployeeDAO;
import com.ems.entity.Employee;

@WebServlet("/viewAllEmployees")
public class ViewAllEmployeesServlet extends HttpServlet{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		res.setCharacterEncoding("UTF-8");
		res.setContentType("text/html");
		PrintWriter out=res.getWriter();
		
		EmployeeDAO dao=new EmployeeDAO();
		List<Employee> employee=dao.viewAllEmployees();
		
		//New approach: Servlet sends data to JSP, and JSP handles presentation.
		// Store employee list in request
        req.setAttribute("employees", employee);

        // Forward request to JSP
        RequestDispatcher rd=req.getRequestDispatcher("viewAllEmployees.jsp");
        rd.forward(req, res);
        
        
//		if(!employees.isEmpty()) {                    Old Approach:  Servlet directly generates HTML using PrintWriter
//			for(Employee emp:employees) {
//				out.print("employee id:"+emp.getId()+"<br>");
//				out.print("employee name:"+emp.getName()+"<br>");
//				out.print("employee email:"+emp.getEmail()+"<br>");
//				out.print("employee phone:"+emp.getPhone()+"<br>");
//				out.print("employee department:"+emp.getDepartment()+"<br>");
//				out.print("employee salary:"+emp.getSalary()+"<br>");
//				out.print("employee hired date:"+emp.getHireDate());
//				out.print("<hr>");
//			}
//		}
//		else {
//			out.print("No employees found");
//		}
	}
}
