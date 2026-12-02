# Employee Management System

## Project Overview
The Employee Management System is a Java-based web application designed to manage employee information efficiently through an admin dashboard.

## Technologies Used
- Java
- JDBC
- Servlets
- JSP
- MySQL
- HTML
- CSS
- JavaScript
- Apache Tomcat
- Maven

## Features
- Add new employees
- View all employees
- View employee details by ID
- Update employee information
- Delete employee records
- Search employees by name
- Admin dashboard with navigation

## Project Architecture

JSP / HTML → Servlet → DAO → JDBC → MySQL

## Database Configuration

1. Create a MySQL database named `employee_management`.
2. Create the required `employees` table.
3. Copy `src/main/resources/db.properties.example` to `db.properties`.
4. Enter your own MySQL username and password in `db.properties`.
5. Run the application using Apache Tomcat.

**Note:** Actual database credentials are not included in this repository.

## How to Run
1. Clone this repository.
2. Import the project into Eclipse as an existing Maven project.
3. Configure your MySQL database.
4. Configure `db.properties`.
5. Update the Maven project.
6. Run the application on Apache Tomcat.

## Author
Vidya
