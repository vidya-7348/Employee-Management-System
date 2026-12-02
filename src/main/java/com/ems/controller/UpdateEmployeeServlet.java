
package com.ems.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ems.dao.EmployeeDAO;
import com.ems.entity.Employee;

@WebServlet("/updateEmployee")
public class UpdateEmployeeServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setCharacterEncoding("UTF-8");
        res.setContentType("text/html");

        EmployeeDAO dao = new EmployeeDAO();

        int id = Integer.parseInt(req.getParameter("id"));

        Employee emp = dao.getEmployeeById(id);

        if (emp != null) {
            req.setAttribute("employee", emp);
        } else {
            req.setAttribute("notFoundMessage", "Employee not found");
        }

        RequestDispatcher rd =
                req.getRequestDispatcher("updateEmployeeForm.jsp");

        rd.forward(req, res);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setCharacterEncoding("UTF-8");
        res.setContentType("text/html");

        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String department = req.getParameter("department");

        double salary = Double.parseDouble(req.getParameter("salary"));

        java.sql.Date hireDate =
                java.sql.Date.valueOf(req.getParameter("hireDate"));

        Employee emp = new Employee(id, name, email, phone,
                department, salary, hireDate);

        EmployeeDAO dao = new EmployeeDAO();

        boolean result = dao.updateEmployee(emp);

        if (result) {
            req.setAttribute("updateMessage",
                    "Employee updated successfully!");
        } else {
            req.setAttribute("updateMessage",
                    "Failed to update employee!");
        }

        req.setAttribute("employee", emp);

        RequestDispatcher rd =
                req.getRequestDispatcher("updateEmployeeForm.jsp");

        rd.forward(req, res);
    }
}
