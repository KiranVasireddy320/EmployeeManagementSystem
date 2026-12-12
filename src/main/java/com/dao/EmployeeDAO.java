package com.dao;
import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import com.exceptions.CustomException;
import com.model.Employee;

@Repository
public class EmployeeDAO 
{

    private JdbcTemplate jdbcTemplate;
    
    @Autowired
    public EmployeeDAO(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    //Method for getting the details of employees
    public List<Employee> getAllEmployees() 
    {

        String sql = "SELECT * FROM Employee1";

        return jdbcTemplate.query(sql, (rs, rowNum) -> 
        {

            Employee emp = new Employee();

            emp.setEmployeeID(rs.getInt("employee_id"));
            emp.setEmployeeName(rs.getString("employee_name"));
            emp.setSalary(rs.getDouble("salary"));

            return emp;
        });
    }

    //Method for Inserting the data into table
    public int saveEmployee(Employee employee) 
    {

    String sql = "INSERT INTO Employee1 " +"(employee_id, employee_name, salary) " + "VALUES (?, ?, ?)";

    return jdbcTemplate.update(sql,employee.getEmployeeID(), employee.getEmployeeName(), employee.getSalary() );
    }
    
   //Method for Updating the Values in the table

    // Method for updating employee name and salary
    public int updateEmployee(int employeeId, String employeeName, double salary)
    {
        String sql = "UPDATE Employee1 " + "SET employee_name = ?, salary = ? " + "WHERE employee_id = ?";

        return jdbcTemplate.update(sql, employeeName, salary, employeeId);
    }
   
   //Method for Deleting the data from the table

     public int deleteEmployee(int employeeId)
     {

       String sql ="DELETE FROM Employee1 WHERE employee_id = ?";

       return jdbcTemplate.update(sql, employeeId);
     }

     //Method for Searching the employee Details
     public Employee getEmployeeById(int employeeId) {

    	    String sql ="SELECT * FROM Employee1 WHERE employee_id = ?";

    	    List<Employee> employees = jdbcTemplate.query(sql,(rs, rowNum) -> new Employee( rs.getInt("employee_id"),rs.getString("employee_name"), rs.getDouble("salary") ), employeeId);

    	    if (employees.isEmpty()) {

    	        throw new CustomException( "Employee with ID " + employeeId + " was not found.");
    	    }

    	    return employees.get(0);
    	}

	


}


