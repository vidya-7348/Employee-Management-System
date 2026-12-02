package com.ems.test;

import com.ems.dao.EmployeeDAO;

public class DeleteEmployeeTest {

	public static void main(String[] args) {
		EmployeeDAO dao=new EmployeeDAO();
		boolean res=dao.deleteEmployee(1);
		if(res) {
			System.out.println("deleted");
		}
		else {
			System.out.println("no employee to delete with this id");
		}

	}

}
