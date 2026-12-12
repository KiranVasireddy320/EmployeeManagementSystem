
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Delete Employee | EMS</title>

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

        /* Navigation Header */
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

        /* Main Section */
        main {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 40px 20px;
        }

        /* Delete Card */
        .delete-card {
            background: white;
            width: 100%;
            max-width: 490px;
            padding: 38px;
            border-radius: 16px;
            box-shadow: 0 12px 35px rgba(0,0,0,0.09);
        }

        .icon {
            width: 68px;
            height: 68px;
            margin: 0 auto 20px;
            border-radius: 50%;
            background: #fee2e2;
            color: #dc2626;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 32px;
        }

        h1 {
            text-align: center;
            font-size: 26px;
            margin-bottom: 12px;
        }

        .description {
            text-align: center;
            color: #64748b;
            font-size: 14px;
            line-height: 1.7;
            margin-bottom: 25px;
        }

        /* Warning Message */
        .warning {
            background: #fff7ed;
            border-left: 4px solid #f97316;
            padding: 14px;
            border-radius: 7px;
            color: #9a3412;
            font-size: 13px;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        /* Form */
        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 9px;
        }

        input {
            width: 100%;
            padding: 14px;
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

        /* Error Message */
        .error-message {
            background: #fee2e2;
            color: #b91c1c;
            padding: 12px;
            border-radius: 7px;
            font-size: 13px;
            margin-top: 15px;
            margin-bottom: 10px;
        }

        /* Delete Button */
        .delete-btn {
            width: 100%;
            padding: 14px;
            background: #dc2626;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
            margin-top: 10px;
        }

        .delete-btn:hover {
            background: #b91c1c;
            transform: translateY(-1px);
        }

        /* Navigation Link */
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

        /* Mobile Responsive */
        @media(max-width: 480px) {
            .delete-card {
                padding: 25px 20px;
            }

            header {
                padding: 18px 5%;
            }
        }
    </style>
</head>

<body>

    <!-- Header -->
    <header>

        <h2>Employee <span>Management System</span></h2>

        <a href="${pageContext.request.contextPath}/employees">
            Employee Dashboard
        </a>

    </header>

    <!-- Main Content -->
    <main>

        <div class="delete-card">

            <div class="icon">🗑️</div>

            <h1>Delete Employee</h1>

            <p class="description">
                Remove an employee record from your database.
                Please verify the Employee ID before proceeding.
            </p>

            <div class="warning">
                <strong>Warning:</strong>
                Deleting an employee is a permanent action.
                The selected employee record will be removed
                from the Oracle database.
            </div>

            <form action="${pageContext.request.contextPath}/employees/delete"
                  method="post"
                  onsubmit="return confirm('Are you sure you want to permanently delete this employee?');">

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

                <p class="error-message">
                    ${message}
                </p>

                <button type="submit" class="delete-btn">
                    Delete Employee
                </button>

            </form>

            <a class="back-link"
               href="${pageContext.request.contextPath}/employees">
                ← Back to Employee Dashboard
            </a>

        </div>

    </main>

    <!-- Footer -->
    <footer>
        © 2026 Employee Management System | All Rights Reserved
    </footer>

</body>
</html>