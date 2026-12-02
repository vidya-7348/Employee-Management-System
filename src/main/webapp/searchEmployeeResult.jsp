
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Employee Results</title>

<link rel="stylesheet" href="css/common.css">
<link rel="stylesheet" href="css/searchEmployeeResult.css">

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

    <main class="results-page">

        <div class="results-container">

            <div class="page-heading">
                <i class="fa-solid fa-users"></i>
                <h1>Search Employee Results</h1>
                <p>Employees matching your search</p>
            </div>

            <c:if test="${not empty employees}">

                <div class="table-container">

                    <table class="employees-table">

                        <thead>
                            <tr>
                                <th>Employee ID</th>
                                <th>Name</th>
                                <th>Email</th>
                                <th>Phone</th>
                                <th>Department</th>
                                <th>Salary</th>
                                <th>Hire Date</th>
                            </tr>
                        </thead>

                        <tbody>
                            <c:forEach var="emp" items="${employees}">
                                <tr>
                                    <td>${emp.id}</td>
                                    <td>${emp.name}</td>
                                    <td>${emp.email}</td>
                                    <td>${emp.phone}</td>
                                    <td>${emp.department}</td>
                                    <td>${emp.salary}</td>
                                    <td>${emp.hireDate}</td>
                                </tr>
                            </c:forEach>
                        </tbody>

                    </table>

                </div>

            </c:if>

            <c:if test="${empty employees}">
                <div class="no-results">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <h3>No Employees Found</h3>
                    <p>Try searching with another employee name.</p>
                </div>
            </c:if>

            <div class="back-links">
                <a href="searchEmployee.jsp">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    Search Again
                </a>

                <a href="index.jsp">
                    <i class="fa-solid fa-house"></i>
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
