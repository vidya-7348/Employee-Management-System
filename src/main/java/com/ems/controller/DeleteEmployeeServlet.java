
package com.ems.controller;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.ems.dao.EmployeeDAO;

@WebServlet("/deleteEmployee")
public class DeleteEmployeeServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        res.setContentType("text/html");
        res.setCharacterEncoding("UTF-8");

        int id = Integer.parseInt(req.getParameter("id"));

        EmployeeDAO dao = new EmployeeDAO();

        boolean result = dao.deleteEmployee(id);

        if (result) {
            req.setAttribute("deleteMessage",
                    "Employee deleted successfully!");
        } else {
            req.setAttribute("deleteMessage",
                    "No employee found with this ID!");
        }

        RequestDispatcher rd =
                req.getRequestDispatcher("deleteEmployee.jsp");

        rd.forward(req, res);
    }
}
