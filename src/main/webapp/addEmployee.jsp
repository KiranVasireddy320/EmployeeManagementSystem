<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Add Employee | EMS</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #eff6ff, #dbeafe);
            color: #1e293b;
            display: flex;
            flex-direction: column;
        }

        header {
            background: #1e293b;
            color: white;
            padding: 20px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        header h2 span {
            color: #60a5fa;
        }

        header a {
            color: white;
            text-decoration: none;
            font-size: 14px;
        }

        header a:hover {
            color: #60a5fa;
        }

        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }

        .form-card {
            background: white;
            width: 100%;
            max-width: 490px;
            padding: 38px;
            border-radius: 16px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.09);
        }

        .icon {
            width: 65px;
            height: 65px;
            margin: 0 auto 18px;
            border-radius: 50%;
            background: #dbeafe;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 30px;
        }

        h1 {
            text-align: center;
            font-size: 26px;
            margin-bottom: 10px;
        }

        .description {
            text-align: center;
            color: #64748b;
            font-size: 14px;
            line-height: 1.6;
            margin-bottom: 28px;
        }

        .form-group {
            margin-bottom: 19px;
        }

        label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 15px;
            outline: none;
            transition: 0.2s;
        }

        input:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 3px rgba(37,99,235,0.12);
        }

        .error-message {
            background: #fee2e2;
            color: #b91c1c;
            padding: 12px;
            border-radius: 7px;
            font-size: 13px;
            margin-bottom: 18px;
        }

        .submit-btn {
            width: 100%;
            padding: 14px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
            margin-top: 8px;
        }

        .submit-btn:hover {
            background: #1d4ed8;
            transform: translateY(-1px);
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 22px;
            color: #2563eb;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        footer {
            text-align: center;
            padding: 18px;
            color: #64748b;
            font-size: 13px;
        }

        @media(max-width: 480px) {
            .form-card {
                padding: 25px 20px;
            }

            header {
                padding: 18px 5%;
            }
        }
    </style>
</head>

<body>

    <header>
        <h2>Employee <span>Management System</span></h2>

        <a href="${pageContext.request.contextPath}/employees">
            Employee Dashboard
        </a>
    </header>

    <main>

        <div class="form-card">

            <div class="icon">👨‍💼</div>

            <h1>Add New Employee</h1>

            <p class="description">
                Enter the employee information below
                to register a new employee.
            </p>

            <%
                String errorMessage =
                    (String) request.getAttribute("errorMessage");

                String message =
                    (String) request.getAttribute("message");

                if (errorMessage != null || message != null) {
            %>

                <div class="error-message">
                    <%= errorMessage != null ? errorMessage : message %>
                </div>

            <%
                }
            %>

            <form action="${pageContext.request.contextPath}/employees"
                  method="post">

                <div class="form-group">
                    <label for="employeeID">Employee ID</label>

                    <input
                        type="number"
                        id="employeeID"
                        name="employeeID"
                        min="1"
                        placeholder="Enter employee ID"
                        required>
                </div>

                <div class="form-group">
                    <label for="employeeName">Employee Name</label>

                    <input
                        type="text"
                        id="employeeName"
                        name="employeeName"
                        maxlength="100"
                        placeholder="Enter employee name"
                        required>
                </div>

                <div class="form-group">
                    <label for="salary">Salary (₹)</label>

                    <input
                        type="number"
                        id="salary"
                        name="salary"
                        min="0"
                        step="0.01"
                        placeholder="Enter employee salary"
                        required>
                </div>

                <button type="submit" class="submit-btn">
                    + Add Employee
                </button>

            </form>

            <a class="back-link"
               href="${pageContext.request.contextPath}/employees">
                ← Back to Employee Dashboard
            </a>

        </div>

    </main>

    <footer>
        © 2026 Employee Management System | All Rights Reserved
    </footer>

</body>
</html>
