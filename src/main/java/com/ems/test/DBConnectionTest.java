package com.ems.test;

import java.sql.Connection;
import java.sql.SQLException;

import com.ems.util.DBConnection;

public class DBConnectionTest {

	public static void main(String[] args) {
		Connection con=DBConnection.getConnection();
		if(con!=null) {
			System.out.println("Database Connected Successfully");
			try {
				con.close();
			} catch (SQLException e) {
				
				e.printStackTrace();
			}
		}
		else {
			System.out.println("Database not Connected Successfully");
		}

	}

}
