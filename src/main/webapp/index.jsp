<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Employee Management System</title>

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

        /* Navigation */
        header {
            background: #1e293b;
            padding: 22px 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            color: white;
        }

        .logo {
            font-size: 23px;
            font-weight: 700;
        }

        .logo span {
            color: #60a5fa;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin-left: 22px;
            font-size: 14px;
        }

        nav a:hover {
            color: #60a5fa;
        }

        /* Hero Section */
        .hero {
            min-height: 520px;
            padding: 80px 8%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 40px;
            background: linear-gradient(120deg, #eff6ff, #dbeafe);
        }

        .hero-content {
            max-width: 650px;
        }

        .tag {
            display: inline-block;
            background: #dbeafe;
            color: #1d4ed8;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 22px;
        }

        .hero h1 {
            font-size: 46px;
            line-height: 1.2;
            margin-bottom: 20px;
            color: #0f172a;
        }

        .hero h1 span {
            color: #2563eb;
        }

        .hero p {
            font-size: 16px;
            line-height: 1.8;
            color: #475569;
            margin-bottom: 30px;
        }

        .buttons {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-block;
            padding: 14px 22px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            transition: 0.2s;
        }

        .primary {
            background: #2563eb;
            color: white;
        }

        .secondary {
            background: white;
            color: #2563eb;
            border: 1px solid #2563eb;
        }

        .btn:hover {
            transform: translateY(-2px);
            opacity: 0.9;
        }

        .hero-card {
            background: white;
            width: 320px;
            min-width: 260px;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.10);
            text-align: center;
        }

        .hero-icon {
            font-size: 65px;
            margin-bottom: 20px;
        }

        .hero-card h3 {
            margin-bottom: 12px;
        }

        .hero-card p {
            font-size: 14px;
            margin: 0;
        }

        /* Technologies */
        .technology {
            padding: 65px 8%;
            text-align: center;
        }

        .technology h2 {
            font-size: 28px;
            margin-bottom: 12px;
        }

        .technology > p {
            color: #64748b;
            margin-bottom: 35px;
        }

        .tech-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
            gap: 20px;
        }

        .tech-box {
            background: white;
            padding: 25px 15px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .tech-box h3 {
            color: #2563eb;
            margin-bottom: 10px;
        }

        .tech-box p {
            font-size: 13px;
            color: #64748b;
        }

        /* Footer */
        footer {
            background: #1e293b;
            color: #cbd5e1;
            text-align: center;
            padding: 25px;
            font-size: 13px;
        }

        @media(max-width: 850px) {
            .hero {
                flex-direction: column;
                align-items: flex-start;
                padding: 60px 7%;
            }

            .hero h1 {
                font-size: 36px;
            }

            .hero-card {
                width: 100%;
            }
        }

        @media(max-width: 500px) {
            header {
                padding: 18px 6%;
            }

            nav a {
                margin-left: 0;
                margin-right: 12px;
            }

            .hero h1 {
                font-size: 31px;
            }
        }
    </style>
</head>

<body>

    <!-- Navigation -->
    <header>

        <div class="logo">
            Employee <span>Management</span>
        </div>

        <nav>
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/employees">Dashboard</a>
            <a href="${pageContext.request.contextPath}/addEmployee.jsp">Add Employee</a>
        </nav>

    </header>

    <!-- Hero Section -->
    <section class="hero">

        <div class="hero-content">

            <span class="tag">Java Full Stack Project</span>

            <h1>
                Welcome to <span>Employee Management System</span>
            </h1>

            <p>
                A web-based application designed to manage employee
                information efficiently. Add, view, update and delete
                employee records using Java, Spring Core, JSP,
                Servlets and Oracle Database.
            </p>

            <div class="buttons">

                <a class="btn primary"
                   href="${pageContext.request.contextPath}/employees">
                    Open Dashboard →
                </a>

                <a class="btn secondary"
                   href="${pageContext.request.contextPath}/addEmployee.jsp">
                    + Add Employee
                </a>

            </div>

        </div>

        <div class="hero-card">

            <div class="hero-icon">👨‍💼</div>

            <h3>Employee Management</h3>

            <p>
                Manage employee information through a simple,
                organized and user-friendly interface.
            </p>

        </div>

    </section>

    <!-- Technology Section -->
    <section class="technology">

        <h2>Technologies Used</h2>

        <p>Built using Java enterprise application technologies.</p>

        <div class="tech-grid">

            <div class="tech-box">
                <h3>Java</h3>
                <p>Core application programming</p>
            </div>

            <div class="tech-box">
                <h3>Spring Core</h3>
                <p>Dependency Injection and IoC</p>
            </div>

            <div class="tech-box">
                <h3>Servlets & JSP</h3>
                <p>Web request handling and user interface</p>
            </div>

            <div class="tech-box">
                <h3>Oracle Database</h3>
                <p>Employee data storage and management</p>
            </div>

            <div class="tech-box">
                <h3>Apache Tomcat</h3>
                <p>Java web application deployment</p>
            </div>

            <div class="tech-box">
                <h3>Maven</h3>
                <p>Project build and dependency management</p>
            </div>

        </div>

    </section>

    <!-- Footer -->
    <footer>
        © 2026 Employee Management System | Java Full Stack Project
    </footer>

</body>
</html>
