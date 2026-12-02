
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>

<link rel="stylesheet" href="css/common.css">
<link rel="stylesheet" href="css/updateEmployee.css">

<link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">
</head>

<body>

    <header class="topbar">
        <div class="logo">
            <h2>EMS</h2>
            <p>Employee Management System</p>
        </div>

        <div class="admin-profile">
            <p>Welcome, Admin</p>
        </div>
    </header>

    <main class="update-page">

        <div class="update-container">

            <div class="page-heading">
                <i class="fa-solid fa-user-pen"></i>
                <h1>Update Employee</h1>
                <p>Enter the employee ID to update their details</p>
            </div>

            <form action="updateEmployee" method="get">

                <div class="form-group">
                    <label for="id">Employee ID:</label>

                    <input type="number" id="id" name="id"
                        placeholder="Enter employee ID"
                        min="1" required>
                </div>

                <button type="submit" class="search-btn">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    Find Employee
                </button>

            </form>

            <div class="back-link">
                <a href="index.jsp">
                    <i class="fa-solid fa-arrow-left"></i>
                    Back to Dashboard
                </a>
            </div>

        </div>

    </main>

    <footer>
        <p>Employee Management System | Admin Panel</p>
        <p>© 2026 All Rights Reserved</p>
    </footer>

</body>
</html>
