
package com.ems.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.ems.dao.EmployeeDAO;
import com.ems.entity.Employee;

@WebServlet("/addEmployee")
public class AddEmployeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setCharacterEncoding("UTF-8");

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String department = req.getParameter("department");

        double salary = Double.parseDouble(req.getParameter("salary"));
        java.sql.Date hireDate =
                java.sql.Date.valueOf(req.getParameter("hireDate"));

        Employee emp = new Employee(0, name, email, phone,
                department, salary, hireDate);

        EmployeeDAO dao = new EmployeeDAO();

        boolean result = dao.addEmployee(emp);

        HttpSession session = req.getSession();

        if (result) {
            session.setAttribute("message",
                    "Employee added successfully!");
        } else {
            session.setAttribute("message",
                    "Employee already Exists!");
        }

        res.sendRedirect("addEmployee.jsp");
    }
}
