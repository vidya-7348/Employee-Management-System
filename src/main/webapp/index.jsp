
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management System</title>
<link rel="stylesheet" href="css/common.css">
<link rel="stylesheet" href="css/dashboard.css">

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
</head>

<body>

	<!-- Top Navbar -->
	<header class="topbar">

		<div class="logo">
			<h2>EMS</h2>
			<p>Employee Management System</p>
		</div>

		<div class="admin-profile">
			<p>Welcome, Admin</p>
		</div>

	</header>


	<!-- Dashboard Container -->
	<div class="dashboard">

		<!-- Sidebar -->
		<aside class="sidebar">

			<h2>EMS</h2>

			<nav>
				<a href="index.jsp">Dashboard</a> <a href="addEmployee.jsp">Add
					Employee</a> <a href="viewAllEmployees">View All Employees</a> <a
					href="viewEmployeeById.jsp">View Employee By ID</a> <a
					href="updateEmployee.jsp">Update Employee</a> <a
					href="deleteEmployee.jsp">Delete Employee</a> <a
					href="searchEmployee.jsp">Search Employee</a>
			</nav>

		</aside>


		<!-- Main Content -->
		<main class="main-content">

			<!-- Welcome Section -->
			<section class="welcome-section">

				<h1>Welcome, Admin!</h1>

				<p>Manage your employee information efficiently using the
					Employee Management System.</p>

			</section>


			<!-- Employee Operations Section -->
			<section class="operations-section">

				<h2>Employee Operations</h2>

				<div class="operations-container">

					<div class="card">
						<i class="fa-solid fa-user-plus"></i>
                        <h3>Add Employee</h3>
						<p>Register a new employee.</p>
						<a href="addEmployee.jsp">Add Now</a>
					</div>

					<div class="card">
					    <i class="fa-solid fa-users"></i>
						<h3>View All Employees</h3>
						<p>View all employee records.</p>
						<a href="viewAllEmployees">View All</a>
					</div>

					<div class="card">
					    <i class="fa-solid fa-magnifying-glass"></i>
						<h3>View Employee By ID</h3>
						<p>Find employee details using ID.</p>
						<a href="viewEmployeeById.jsp">Search</a>
					</div>

					<div class="card">
					    <i class="fa-solid fa-user-pen"></i>
						<h3>Update Employee</h3>
						<p>Modify employee information.</p>
						<a href="updateEmployee.jsp">Update</a>
					</div>

					<div class="card">
					    <i class="fa-solid fa-trash"></i>
						<h3>Delete Employee</h3>
						<p>Remove an employee record.</p>
						<a href="deleteEmployee.jsp">Delete</a>
					</div>

					<div class="card">
					    <i class="fa-solid fa-magnifying-glass"></i>
						<h3>Search Employee</h3>
						<p>Search employees by name.</p>
						<a href="searchEmployee.jsp">Search</a>
					</div>

				</div>

			</section>

		</main>

	</div>


	<!-- Footer -->
	<footer>
		<p>Employee Management System | Admin Panel</p>
		<p>© 2026 All Rights Reserved</p>
	</footer>

</body>
</html>
