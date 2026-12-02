package com.ems.test;

import java.util.List;

import com.ems.dao.EmployeeDAO;
import com.ems.entity.Employee;

public class ViewAllEmployeesTest {

	public static void main(String[] args) {
		EmployeeDAO edao=new EmployeeDAO();
		List<Employee> l=edao.viewAllEmployees();
		for(Employee info:l) {
			System.out.println(info.getId());
			System.out.println(info.getName());
			System.out.println(info.getEmail());
			System.out.println(info.getPhone());
			System.out.println(info.getSalary());
			System.out.println(info.getDepartment());
			System.out.println(info.getHireDate());
		}

	}

}
