package com.ems.controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ems.dao.EmployeeDAO;
import com.ems.entity.Employee;

@WebServlet("/viewEmployeeById")
public class ViewEmployeeByIdServlet extends HttpServlet{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException {
		res.setCharacterEncoding("UTF-8");
		res.setContentType("text/html");
		
		EmployeeDAO dao=new EmployeeDAO();
		int id=Integer.parseInt(req.getParameter("id"));
		Employee emp=dao.getEmployeeById(id);
		 if (emp != null) {
	            req.setAttribute("employee", emp);
	        } else {
	            req.setAttribute("message", "Employee not found");
	        }

	        RequestDispatcher rd =
	                req.getRequestDispatcher("viewEmployeeByIdResult.jsp");

	        rd.forward(req, res);
	}

}
