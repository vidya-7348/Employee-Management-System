
package com.ems.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.ems.entity.Employee;
import com.ems.util.DBConnection;

public class EmployeeDAO {
    //insert data
	public boolean addEmployee(Employee employee) {

		Connection con = null;
		PreparedStatement ps = null;

		try {
			con = DBConnection.getConnection();

			if (con == null) {
				return false;
			}

			String query = "INSERT INTO employees (name, email, phone, department, salary, hire_date) VALUES (?, ?, ?, ?, ?, ?)";

			ps = con.prepareStatement(query);

			ps.setString(1, employee.getName());
			ps.setString(2, employee.getEmail());
			ps.setString(3, employee.getPhone());
			ps.setString(4, employee.getDepartment());
			ps.setDouble(5, employee.getSalary());
			ps.setDate(6, employee.getHireDate());

			int rowsAffected = ps.executeUpdate();

			return rowsAffected > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;

		} finally {

			try {
				if (ps != null) {
					ps.close();
				}

				if (con != null) {
					con.close();
				}

			} catch (SQLException e) {
				e.printStackTrace();
			}
		}
	}

	//View data 
	public List<Employee> viewAllEmployees() {

		List<Employee> list = new ArrayList<>();

		Connection con = null;
		Statement ps = null;
		ResultSet rs = null;

		try {
			con = DBConnection.getConnection();

			if (con == null) {
				return list;
			}

			ps = con.createStatement();

			rs = ps.executeQuery("SELECT * FROM employees");

			while (rs.next()) {

				int eid = rs.getInt(1);
				String ename = rs.getString(2);
				String email = rs.getString(3);
				String phone = rs.getString(4);
				String department = rs.getString(5);
				double salary = rs.getDouble(6);
				java.sql.Date hireDate = rs.getDate(7);

				Employee employee = new Employee(eid, ename, email, phone, department, salary, hireDate);

				list.add(employee);
			}

		} catch (SQLException e) {
			e.printStackTrace();

		} finally {

			try {
				if (rs != null) {
					rs.close();
				}

				if (ps != null) {
					ps.close();
				}

				if (con != null) {
					con.close();
				}

			} catch (SQLException e) {
				e.printStackTrace();
			}
		}

		return list;
	}
	
	//get employee by id
	public Employee getEmployeeById(int id) {
		Connection con=null;
		PreparedStatement ps=null;
		ResultSet rs=null;
		Employee employee =null;
		
		try {
			con=DBConnection.getConnection();
			if(con==null) {
				return employee;
			}
			ps=con.prepareStatement("select * from employees where id=?");
			ps.setInt(1,id);
			rs=ps.executeQuery();
			if(rs.next()) {
				int eid=rs.getInt(1);
				String ename=rs.getString(2);
				String email=rs.getString(3);
				String phone=rs.getString(4);
				String department = rs.getString(5);
				double salary = rs.getDouble(6);
				java.sql.Date hireDate = rs.getDate(7);

				employee = new Employee(eid, ename, email, phone, department, salary, hireDate);

			}
		} catch (SQLException e) {
			
			e.printStackTrace();
			
		}finally {
			
				try {
					if(rs!=null) {
					rs.close();
					}
					if(ps!=null) {
						ps.close();
					}
					if(con!=null) {
						con.close();
					}
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
			
		}
		return employee;
	}
	
	//update employee
	
	public boolean updateEmployee(Employee employee) {
		Connection con=null;
		PreparedStatement ps=null;
		try {
			con=DBConnection.getConnection();
			if(con==null) {
				return false;
			}
			ps=con.prepareStatement("update employees set name=?,email=?,phone=?,department=?,salary=? where id=?");
			ps.setString(1, employee.getName());
			ps.setString(2, employee.getEmail());
			ps.setString(3, employee.getPhone());
			ps.setString(4, employee.getDepartment());
			ps.setDouble(5, employee.getSalary());
			ps.setInt(6, employee.getId());
			int rowsAffected=ps.executeUpdate();
			return rowsAffected>0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}finally {
			try {
				
				if(ps!=null) {
					ps.close();
				}
				if(con!=null) {
					con.close();
				}
			} catch (SQLException e) {
				
				e.printStackTrace();
			}
		}
		
	}
	//delete employee 
	public boolean deleteEmployee(int id) {
		Connection con=null;
		PreparedStatement ps=null;
		try {
			con=DBConnection.getConnection();
			if(con == null) {
			    return false;
			}
			ps=con.prepareStatement("delete from employees where id=? ");
			ps.setInt(1,id);
			int rowsAffected=ps.executeUpdate();
			return rowsAffected>0;
		}catch (SQLException e) {
			e.printStackTrace();
			return false;
		}finally {
			try {
				
				if(ps!=null) {
					ps.close();
				}
				if(con!=null) {
					con.close();
				}
			} catch (SQLException e) {
				
				e.printStackTrace();
			}
		}
		
	}
	//search user
	public List<Employee> searchEmployee(String keyword){
		Connection con=null;
		PreparedStatement ps=null;
		List<Employee> list = new ArrayList<>();
		ResultSet rs=null;
		try {
			con=DBConnection.getConnection();
			if(con == null) {
				return list;
			}
			ps=con.prepareStatement("select * from employees where name like ?");
			ps.setString(1, "%" + keyword + "%");
			rs=ps.executeQuery();
			while(rs.next()) {
				int eid=rs.getInt(1);
				String ename=rs.getString(2);
				String email=rs.getString(3);
				String phone=rs.getString(4);
				String department = rs.getString(5);
				double salary = rs.getDouble(6);
				java.sql.Date hireDate = rs.getDate(7);

				Employee employee = new Employee(eid, ename, email, phone, department, salary, hireDate);
				list.add(employee);
			}
		}catch (SQLException e) {
			e.printStackTrace();
			
		}finally {
			try {
				
				if(ps!=null) {
					ps.close();
				}
				if(con!=null) {
					con.close();
				}
				if(rs!=null) {
					rs.close();
				}
				
			} catch (SQLException e) {
				
				e.printStackTrace();
			}
		}
		return list;
	}
	
}
			
	
		

