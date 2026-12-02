
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee Details</title>

<link rel="stylesheet" href="css/common.css">
<link rel="stylesheet" href="css/updateEmployeeForm.css">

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

            <c:if test="${employee != null}">

                <div class="page-heading">
                    <i class="fa-solid fa-user-pen"></i>
                    <h1>Update Employee Details</h1>
                    <p>Modify the employee information below</p>
                </div>

                <form action="updateEmployee" method="post">

                    <div class="form-group">
                        <label for="id">Employee ID:</label>
                        <input type="number" id="id" name="id"
                            value="${employee.id}" readonly>
                    </div>

                    <div class="form-group">
                        <label for="name">Employee Name:</label>
                        <input type="text" id="name" name="name"
                            value="${employee.name}" required>
                    </div>

                    <div class="form-group">
                        <label for="email">Employee Email:</label>
                        <input type="email" id="email" name="email"
                            value="${employee.email}" required>
                    </div>

                    <div class="form-group">
                        <label for="phone">Employee Phone:</label>
                        <input type="text" id="phone" name="phone"
                            value="${employee.phone}" required>
                    </div>

                    <div class="form-group">
                        <label for="department">Employee Department:</label>
                        <input type="text" id="department" name="department"
                            value="${employee.department}" required>
                    </div>

                    <div class="form-group">
                        <label for="salary">Employee Salary:</label>
                        <input type="number" id="salary" name="salary"
                            step="0.01" value="${employee.salary}" required>
                    </div>

                    <div class="form-group">
                        <label for="hireDate">Hire Date:</label>
                        <input type="date" id="hireDate" name="hireDate"
                            value="${employee.hireDate}" required>
                    </div>

                    <button type="submit" class="update-btn">
                        <i class="fa-solid fa-floppy-disk"></i>
                        Update Employee
                    </button>

                </form>

            </c:if>

            <c:if test="${employee == null}">
                <div class="page-heading">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <h2>${notFoundMessage}</h2>
                </div>
            </c:if>

            <div class="back-link">
                <a href="updateEmployee.jsp">
                    <i class="fa-solid fa-arrow-left"></i>
                    Back to Search
                </a>

                <span>|</span>

                <a href="index.jsp">
                    <i class="fa-solid fa-house"></i>
                    Dashboard
                </a>
            </div>

        </div>
    </main>

    <footer>
        <p>Employee Management System | Admin Panel</p>
        <p>© 2026 All Rights Reserved</p>
    </footer>

    <!-- Show alert only after updating -->
    <c:if test="${not empty updateMessage}">
        <script>
            alert("<c:out value='${updateMessage}'/>");
        </script>
    </c:if>

</body>
</html>
