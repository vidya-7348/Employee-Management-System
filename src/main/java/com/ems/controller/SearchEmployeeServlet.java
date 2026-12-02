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

@WebServlet("/searchEmployee")
public class SearchEmployeeServlet extends HttpServlet{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException{
		res.setContentType("text/html");
		res.setCharacterEncoding("UTF-8");
		String keyword=(req.getParameter("keyword"));
		EmployeeDAO dao=new EmployeeDAO();
		List<Employee> list=dao.searchEmployee(keyword);
		// Store employee list in request
        req.setAttribute("employees", list);

        // Forward request to JSP
        RequestDispatcher rd=req.getRequestDispatcher("searchEmployeeResult.jsp");
        rd.forward(req, res);
		
    }
}
