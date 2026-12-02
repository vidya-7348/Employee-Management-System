
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Employee</title>

<link rel="stylesheet" href="css/common.css">
<link rel="stylesheet" href="css/deleteEmployee.css">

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

    <main class="delete-page">

        <div class="delete-container">

            <div class="page-heading">
                <i class="fa-solid fa-trash"></i>
                <h1>Delete Employee</h1>
                <p>Enter the employee ID you want to delete</p>
            </div>

            <form action="deleteEmployee" method="post">

                <div class="form-group">
                    <label for="id">Employee ID:</label>

                    <input type="number" id="id" name="id"
                        placeholder="Enter employee ID"
                        min="1" required>
                </div>

                <button type="submit" class="delete-btn">
                    <i class="fa-solid fa-trash"></i>
                    Delete Employee
                </button>

            </form>

            <p class="warning-message">
                <i class="fa-solid fa-triangle-exclamation"></i>
                This action cannot be undone.
            </p>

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

    <!-- Delete Status Alert -->
    <c:if test="${not empty deleteMessage}">
        <script>
            alert("<c:out value='${deleteMessage}'/>");
        </script>
    </c:if>

</body>
</html>
