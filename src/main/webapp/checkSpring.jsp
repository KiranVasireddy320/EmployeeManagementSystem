<%@ page import="org.springframework.context.ApplicationContext" %>
<%@ page import="com.service.EmployeeService" %>

<html>
<body>

<h2>Spring Context Verification</h2>

<%
    ApplicationContext context =(ApplicationContext) application.getAttribute("springContext");

    if (context != null) 
    {
        out.println("<h3>Spring Context Loaded Successfully!</h3>");

        EmployeeService service =context.getBean("employeeService", EmployeeService.class);

        out.println("<p>EmployeeService Bean Found Successfully!</p>");
    } 
    else 
    {
        out.println("<h3>Spring Context NOT Found!</h3>");
    }
%>

</body>
</html>