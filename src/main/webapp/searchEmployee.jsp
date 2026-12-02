
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Employee</title>

<link rel="stylesheet" href="css/common.css">
<link rel="stylesheet" href="css/searchEmployee.css">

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

    <main class="search-page">

        <div class="search-container">

            <div class="page-heading">
                <i class="fa-solid fa-magnifying-glass"></i>
                <h1>Search Employee</h1>
                <p>Find employees by entering their name</p>
            </div>

            <form action="searchEmployee" method="get">

                <div class="form-group">
                    <label for="keyword">Employee Name:</label>

                    <input type="text" id="keyword" name="keyword"
                        placeholder="Enter employee name" required>
                </div>

                <button type="submit" class="search-btn">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    Search Employee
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
