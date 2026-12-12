# Employee Management System

A Java-based web application for managing employee records using Spring Core, Spring JDBC, Servlets, JSP, and Oracle Database.

## Project Overview

The Employee Management System allows users to perform basic employee management operations through a web interface. It uses Spring for dependency injection and JDBC integration to communicate with an Oracle database.

## Technologies Used

- Java 21
- Spring Framework 6.2.14
- Spring JDBC
- JDBC
- Servlets and JSP
- Apache Tomcat 9
- Oracle Database 21c
- Maven
- SLF4J and Logback
- Eclipse IDE

## Features

- Add new employees
- View all employee records
- Update employee details
- Delete employee records
- Validate employee input
- Handle application exceptions
- Log application activities and errors
- Connect to Oracle Database using Spring JDBC

## Project Structure

```text
EmployeeManagement/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       ├── config/
│       │       ├── dao/
│       │       ├── exceptions/
│       │       ├── model/
│       │       ├── service/
│       │       └── servlet/
│       ├── resources/
│       │   ├── applicationContext.xml
│       │   ├── database.properties.example
│       │   └── logback.xml
│       └── webapp/
│           ├── index.jsp
│           ├── employees.jsp
│           ├── addEmployee.jsp
│           ├── update.jsp
│           └── delete.jsp
├── .gitignore
├── pom.xml
└── README.md
```

## Prerequisites

Install the following before running the project:

- JDK 21
- Apache Maven 3.9+
- Apache Tomcat 9
- Oracle Database 21c
- Eclipse IDE or another Java IDE

## Database Configuration

1. Create an Oracle database and configure the required connection.
2. Create the `Employee1` table with the following columns:

| Column | Data Type |
|---|---|
| employee_id | NUMBER |
| employee_name | VARCHAR2 |
| salary | NUMBER |

3. Copy `database.properties.example` and rename the copy to `database.properties`.
4. Update the database username and password in `database.properties`.
5. Keep your actual `database.properties` file private. It is excluded through `.gitignore`.

## Build and Run

1. Clone or download the repository.
2. Configure the Oracle database connection.
3. Build the project using Maven:

```bash
mvn clean package
```

4. Deploy the generated WAR file from the `target` folder to Apache Tomcat 9.
5. Start the Tomcat server.
6. Open the application:

```text
http://localhost:8080/EmployeeManagement/
```

## Application URL

```text
http://localhost:8080/EmployeeManagement/
```

## Logging

The application uses SLF4J and Logback for logging application activities and errors.

Log files are stored in the `logs/` directory, which is excluded from Git.

## Learning Outcomes

- Understanding Spring IoC and Dependency Injection
- Integrating Spring Core with JDBC
- Implementing CRUD operations
- Working with Servlets and JSP
- Connecting Java applications with Oracle Database
- Implementing exception handling and logging
- Building and deploying a Maven-based WAR application

## Author

**Kiran Vasireddy**

## License

This project is available for learning and educational purposes.
