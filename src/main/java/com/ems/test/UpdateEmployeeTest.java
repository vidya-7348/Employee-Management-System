package com.ems.test;

import com.ems.dao.EmployeeDAO;
import com.ems.entity.Employee;

public class UpdateEmployeeTest {

	public static void main(String[] args) {
		EmployeeDAO dao=new EmployeeDAO();
		Employee employee=new Employee(2,"vinay","vinay@gmail.com","1234567890","Sales",40000, java.sql.Date.valueOf("2026-11-26"));
		boolean res=dao.updateEmployee(employee);
		if(res) {
			System.out.println("updated");
		}
		else {
			System.out.println("employee does not exist with this id");
		}

	}

}
