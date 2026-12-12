package com.service;

import java.util.List;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.dao.EmployeeDAO;
import com.exceptions.CustomException;
import com.model.Employee;

@Service
public class EmployeeService 
{
	private static final Logger logger = LoggerFactory.getLogger(EmployeeService.class);
   private final EmployeeDAO employeeDAO;
    
    @Autowired
    public EmployeeService(EmployeeDAO employeeDAO) 
    {
        this.employeeDAO = employeeDAO;
    }
    public List<Employee> getAllEmployees() 
     {
     return employeeDAO.getAllEmployees();
     }
     public void addEmployee(Employee employee) 
     {
    	 logger.info("Adding employee with ID: {}", employee.getEmployeeID());
    	    validateEmployee(employee);

    	    int result = employeeDAO.saveEmployee(employee);

    	    if (result > 0) {
    	        System.out.println("Employee inserted successfully!" );
    	    }
    	}
     

public void updateEmployee(int employeeId, String employeeName, double salary)
{
    logger.info("Updating employee with ID: {}", employeeId);

    if (employeeId <= 0)
    {
        throw new IllegalArgumentException(
            "Employee ID must be greater than zero."
        );
    }

    Employee employee = new Employee(employeeId, employeeName, salary);

    validateEmployee(employee);

    // Check whether employee exists
    employeeDAO.getEmployeeById(employeeId);

    int result = employeeDAO.updateEmployee(
        employeeId,
        employee.getEmployeeName(),
        salary
    );

    if (result > 0)
    {
        logger.info("Employee updated successfully. ID: {}", employeeId);
    }
    else
    {
        throw new CustomException(
            "Employee with ID " + employeeId + " was not updated."
        );
    }
}

     public void removeEmployee(int employeeId) {

    	    if (employeeId <= 0) {
    	        throw new IllegalArgumentException( "Employee ID must be greater than zero." );
    	    }

    	    int result = employeeDAO.deleteEmployee(employeeId);

    	    if (result > 0) {
    	        System.out.println("Employee deleted successfully!");
    	    } else {
    	        throw new CustomException( "Employee with ID " + employeeId + " was not found.");
    	    }
    	}
    

public void searchEmployee(int employeeId) {

    logger.info("Searching employee ID: {}", employeeId);

    if (employeeId <= 0) {
        logger.warn("Invalid employee ID: {}", employeeId);

        throw new IllegalArgumentException(
            "Employee ID must be greater than zero."
        );
    }

    Employee employee = employeeDAO.getEmployeeById(employeeId);

    if (employee != null) {

        logger.info("Employee found. ID: {}", employeeId);

    } else {

        logger.warn("Employee not found. ID: {}", employeeId);

        throw new CustomException(
            "Employee with ID " + employeeId + " was not found."
        );
    }
}

   
  public Employee getEmployeeById(int employeeId) 
  {
      if (employeeId <= 0) 
      {
	        throw new IllegalArgumentException( "Employee ID must be greater than zero.");
	  }

	    return employeeDAO.getEmployeeById(employeeId);
	}
  private void validateEmployee(Employee employee) {

	    if (employee == null) {
	        throw new IllegalArgumentException("Employee details cannot be null." );
	    }

	    if (employee.getEmployeeID() <= 0) {
	        throw new IllegalArgumentException("Employee ID must be greater than zero.");
	    }

	    String name = employee.getEmployeeName();

	    if (name == null || name.trim().isEmpty()) {
	        throw new IllegalArgumentException( "Employee name cannot be empty." );
	    }

	    if (name.trim().length() > 100) {
	        throw new IllegalArgumentException(
	            "Employee name cannot exceed 100 characters."
	        );
	    }

	    double salary = employee.getSalary();

	    if (!Double.isFinite(salary) || salary < 0) {
	        throw new IllegalArgumentException(
	            "Salary must be a valid non-negative number."
	        );
	    }

	    employee.setEmployeeName(name.trim());
	}

   }

