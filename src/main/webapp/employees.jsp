<%@ page import="java.util.List" %>
<%@ page import="com.model.Employee" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Employee Dashboard | EMS</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background: #f1f5f9;
            color: #1e293b;
            min-height: 100vh;
        }

        header {
            background: #1e293b;
            color: white;
            padding: 22px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        header h2 span {
            color: #60a5fa;
        }

        header p {
            font-size: 13px;
            color: #cbd5e1;
            margin-top: 5px;
        }

        .container {
            width: 90%;
            max-width: 1200px;
            margin: 40px auto;
        }

        .welcome {
            margin-bottom: 25px;
        }

        .welcome h1 {
            font-size: 28px;
            margin-bottom: 8px;
        }

        .welcome p {
            color: #64748b;
        }

        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 22px;
        }

        .toolbar h2 {
            font-size: 21px;
        }

        .actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-block;
            padding: 11px 17px;
            border-radius: 7px;
            text-decoration: none;
            color: white;
            font-size: 14px;
            font-weight: 600;
            border: none;
            cursor: pointer;
        }

        .add-btn {
            background: #2563eb;
        }

        .update-btn {
            background: #d97706;
        }

        .delete-btn {
            background: #dc2626;
        }

        .btn:hover {
            opacity: 0.88;
        }

        .table-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 500px;
        }

        th {
            background: #eff6ff;
            color: #1e40af;
            text-align: left;
            padding: 15px;
            font-size: 14px;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #e2e8f0;
            font-size: 14px;
        }

        tr:hover td {
            background: #f8fafc;
        }

        .employee-count {
            display: inline-block;
            background: #dbeafe;
            color: #1d4ed8;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 13px;
            margin-bottom: 18px;
        }

        .empty {
            text-align: center;
            padding: 35px;
            color: #64748b;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #64748b;
            font-size: 13px;
        }

        @media(max-width: 600px) {
            .container {
                width: 94%;
                margin: 25px auto;
            }

            .welcome h1 {
                font-size: 23px;
            }

            .table-card {
                padding: 12px;
            }
        }
    </style>
</head>

<body>

<header>
    <div>
        <h2>Employee <span>Management System</span></h2>
        <p>Manage your employee records efficiently</p>
    </div>
</header>

<div class="container">

    <div class="welcome">
        <h1>Welcome to Dashboard</h1>
        <p>View and manage your organization's employee information.</p>
    </div>

    <div class="toolbar">
        <h2>Employee Records</h2>

        <div class="actions">

            <a class="btn add-btn"
               href="${pageContext.request.contextPath}/addEmployee.jsp">
                + Add Employee
            </a>

            <a class="btn update-btn"
               href="${pageContext.request.contextPath}/employees/update">
                Update Employee
            </a>

            <a class="btn delete-btn"
               href="${pageContext.request.contextPath}/employees/delete">
                Delete Employee
            </a>

        </div>
    </div>

    <div class="table-card">

        <%
            List<Employee> employees =
                (List<Employee>) request.getAttribute("employees");

            if (employees != null && !employees.isEmpty()) {
        %>

            <span class="employee-count">
                Total Employees: <%= employees.size() %>
            </span>

            <table>
                <tr>
                    <th>Employee ID</th>
                    <th>Employee Name</th>
                    <th>Salary (₹)</th>
                </tr>

                <% for (Employee emp : employees) { %>

                <tr>
                    <td><%= emp.getEmployeeID() %></td>
                    <td><%= emp.getEmployeeName() %></td>
                    <td>₹ <%= String.format("%,.2f", emp.getSalary()) %></td>
                </tr>

                <% } %>

            </table>

        <% } else { %>

            <div class="empty">
                <h3>No Employee Records Found</h3>
                <p>Add your first employee to get started.</p>
            </div>

        <% } %>

    </div>

</div>

<footer>
    © 2026 Employee Management System | All Rights Reserved
</footer>

</body>
</html>
