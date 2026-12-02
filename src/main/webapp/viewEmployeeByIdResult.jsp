
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Details</title>

<link rel="stylesheet" href="css/common.css">
<link rel="stylesheet" href="css/viewEmployeeByIdResult.css">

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

    <main class="details-page">

        <div class="details-container">

            <c:if test="${employee != null}">

                <div class="page-heading">
                    <i class="fa-solid fa-id-card"></i>
                    <h1>Employee Details</h1>
                    <p>Complete employee information</p>
                </div>

                <div class="employee-details">

                    <div class="detail-row">
                        <span>Employee ID</span>
                        <strong>${employee.id}</strong>
                    </div>

                    <div class="detail-row">
                        <span>Employee Name</span>
                        <strong>${employee.name}</strong>
                    </div>

                    <div class="detail-row">
                        <span>Email</span>
                        <strong>${employee.email}</strong>
                    </div>

                    <div class="detail-row">
                        <span>Phone</span>
                        <strong>${employee.phone}</strong>
                    </div>

                    <div class="detail-row">
                        <span>Department</span>
                        <strong>${employee.department}</strong>
                    </div>

                    <div class="detail-row">
                        <span>Salary</span>
                        <strong>${employee.salary}</strong>
                    </div>

                    <div class="detail-row">
                        <span>Hire Date</span>
                        <strong>${employee.hireDate}</strong>
                    </div>

                </div>

            </c:if>

            <c:if test="${employee == null}">

                <div class="no-employee">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <h2>Employee Not Found</h2>
                    <p>${message}</p>
                </div>

            </c:if>

            <div class="back-links">

                <a href="viewEmployeeById.jsp">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    Search Another Employee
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
