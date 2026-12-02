
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Registration</title>

<link rel="stylesheet" href="css/common.css">
<link rel="stylesheet" href="css/addEmployee.css">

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

    <main class="form-page">

        <div class="form-container">

            <div class="form-heading">
                <i class="fa-solid fa-user-plus"></i>
                <h1>Employee Registration</h1>
                <p>Enter employee details below</p>
            </div>

            <form action="addEmployee" method="post">

                <div class="form-group">
                    <label for="name">Employee Name:</label>
                    <input type="text" id="name" name="name"
                        placeholder="Enter name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email"
                        placeholder="Enter email" required>
                </div>

                <div class="form-group">
                    <label for="phone">Phone:</label>
                    <input type="tel" id="phone" name="phone"
                        placeholder="Enter phone number" required>
                </div>

                <div class="form-group">
                    <label for="department">Department:</label>
                    <input type="text" id="department" name="department"
                        placeholder="Enter department name" required>
                </div>

                <div class="form-group">
                    <label for="salary">Salary:</label>
                    <input type="number" id="salary" name="salary"
                        placeholder="Enter salary" step="0.01" required>
                </div>

                <div class="form-group">
                    <label for="hireDate">Hire Date:</label>
                    <input type="date" id="hireDate" name="hireDate" required>
                </div>

                <button type="submit" class="submit-btn">
                    <i class="fa-solid fa-plus"></i>
                    Add Employee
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

    <c:if test="${not empty sessionScope.message}">
        <script>
            alert("<c:out value='${sessionScope.message}'/>");
        </script>

        <c:remove var="message" scope="session"/>
    </c:if>

</body>
</html>
