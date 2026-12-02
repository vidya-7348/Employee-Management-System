
package com.ems.test;

import com.ems.dao.EmployeeDAO;
import com.ems.entity.Employee;

public class AddEmployeeTest {

    public static void main(String[] args) {

        Employee employee = new Employee(
            0, "Rahul Sharma", "rahul@gmail.com",
            "9876543210", "IT", 35000.00,
            java.sql.Date.valueOf("2026-11-26")
        );

        EmployeeDAO dao = new EmployeeDAO();

        boolean result = dao.addEmployee(employee);

        if (result) {
            System.out.println("Employee Added Successfully");
        } else {
            System.out.println("Employee Insertion Failed");
        }
    }
}
