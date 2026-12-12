package com.servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.ApplicationContext;

import com.model.Employee;
import com.service.EmployeeService;

@WebServlet(urlPatterns = {"/employees","/employees/update","/employees/delete"})
public class EmployeeServlet extends HttpServlet
{
   private static final long serialVersionUID = 1L;
   private static final Logger logger =LoggerFactory.getLogger(EmployeeServlet.class);
   private EmployeeService employeeservice;
   
   @Override
   public void init() throws ServletException
   {
	   ApplicationContext context=(ApplicationContext) getServletContext().getAttribute("springContext");
	   if(context==null)
	   {
		   throw new ServletException("Spring Application Context Not Found");
	   }
	   employeeservice =context.getBean("employeeService", EmployeeService.class);

	   logger.info("EmployeeServlet initialized successfully!");
   }
  

@Override
protected void doGet(HttpServletRequest request,  HttpServletResponse response) throws ServletException, IOException
{
    String path = request.getServletPath();

    try
    {
        // Open Update Employee page
        if ("/employees/update".equals(path))
        {
            request.getRequestDispatcher("/update.jsp") .forward(request, response);
            return;
        }
        
        if ("/employees/delete".equals(path)) 
        {
            request.getRequestDispatcher("/delete.jsp").forward(request, response);
            return;
        }

        // Display all employees
        if ("/employees".equals(path))
        {
            List<Employee> employees = employeeservice.getAllEmployees();

            request.setAttribute("employees", employees);

            request.getRequestDispatcher("/employees.jsp").forward(request, response);
        }
    }
    catch (Exception e)
    {
        throw new ServletException(  "Unable to process employee request.", e);
    }
}

  
   @Override
   protected void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException, IOException 
   {

       String path = request.getServletPath();

       try {

          // UPDATE EMPLOYEE
    	if ("/employees/update".equals(path))
    	{
    	    int employeeID = Integer.parseInt( request.getParameter("employeeID"));

    	    String employeeName = request.getParameter("employeeName");

    	    String salaryValue = request.getParameter("salary");

    	    if (employeeName == null || employeeName.isBlank())
    	    {
    	        throw new ServletException("Employee name is required.");
    	    }

    	    if (salaryValue == null || salaryValue.isBlank())
    	    {
    	        throw new ServletException("Salary is required.");
    	    }

    	    double salary = Double.parseDouble(salaryValue.trim());

    	    employeeservice.updateEmployee(employeeID, employeeName,salary  );

    	    response.sendRedirect(request.getContextPath() + "/employees");
    	}
    	// DELETE EMPLOYEE
        else if ("/employees/delete".equals(path)) 
        {

            String employeeIDValue = request.getParameter("employeeID");

            if (employeeIDValue == null || employeeIDValue.isBlank()) {
                throw new ServletException("Employee ID is required.");
            }

            int employeeID = Integer.parseInt(employeeIDValue.trim());

            employeeservice.removeEmployee(employeeID);

            response.sendRedirect(request.getContextPath() + "/employees");
        }

           // ADD EMPLOYEE
           else if ("/employees".equals(path)) 
           {

               int employeeID = Integer.parseInt(request.getParameter("employeeID"));

               String employeeName = request.getParameter("employeeName");
               String salaryValue = request.getParameter("salary");

               if (salaryValue == null || salaryValue.isBlank()) {
                   throw new ServletException( "Salary is required" );
               }

               double salary = Double.parseDouble(salaryValue.trim());
               Employee employee = new Employee(employeeID, employeeName, salary);

               employeeservice.addEmployee(employee);

               response.sendRedirect( request.getContextPath() + "/employees");

           }
    	 } 
       catch (Exception e) 
       {

    	   logger.error("Employee operation failed. Request path: {}", path, e);

    	    request.setAttribute("message","Operation failed: " + e.getMessage());

    	    String page;

    	    if ("/employees/update".equals(path)) 
    	    {
    	        page = "/update.jsp";
    	    }
    	    else if ("/employees/delete".equals(path)) 
    	    {
    	        page = "/delete.jsp";
    	    }
    	    else 
    	    {
    	        page = "/addEmployee.jsp";
    	    }

    	    request.getRequestDispatcher(page).forward(request, response);
    	}
      
   }
}