package com.ems.test;

import com.ems.dao.EmployeeDAO;
import com.ems.entity.Employee;

public class GetEmployeeByIdTest {

	public static void main(String[] args) {
		EmployeeDAO dao=new EmployeeDAO();
		Employee info=dao.getEmployeeById(1);
		if(info!=null) {
			System.out.println(info.getId());
			System.out.println(info.getName());
			System.out.println(info.getEmail());
			System.out.println(info.getPhone());
			System.out.println(info.getSalary());
			System.out.println(info.getDepartment());
			System.out.println(info.getHireDate());
		}
		else {
			System.out.println("Employee not found");
		}
	}

}
