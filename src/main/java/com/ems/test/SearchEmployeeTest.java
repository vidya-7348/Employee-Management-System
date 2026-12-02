package com.ems.test;

import java.util.List;

import com.ems.dao.EmployeeDAO;
import com.ems.entity.Employee;

public class SearchEmployeeTest {

	public static void main(String[] args) {
		EmployeeDAO dao=new EmployeeDAO();
		List<Employee> l=dao.searchEmployee("ka");
		if(!l.isEmpty()) {
			for(Employee emp:l) {
				System.out.println(emp.getId());
				System.out.println(emp.getName());
				System.out.println(emp.getEmail());
				System.out.println(emp.getPhone());
				System.out.println(emp.getSalary());
				System.out.println(emp.getDepartment());
				System.out.println(emp.getHireDate());
			}
		}
		else {
			System.out.println("Employee does not exist");
		}

	}

}
