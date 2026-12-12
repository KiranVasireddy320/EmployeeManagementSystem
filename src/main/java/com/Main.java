package com;

import java.util.List;
import org.springframework.context.ApplicationContext;
import org.springframework.context.annotation.AnnotationConfigApplicationContext;
import com.config.AppConfig;
import com.exceptions.CustomException;
import com.model.Employee;
import com.service.EmployeeService;

public class Main{

    public static void main(String[] args) {

        ApplicationContext context =new AnnotationConfigApplicationContext(AppConfig.class);
        EmployeeService service = context.getBean(EmployeeService.class);
        List<Employee> employees =service.getAllEmployees();
        for (Employee emp : employees) 
         {
             System.out.println(emp);
       }
        try {
        	System.out.println("\n");
            Employee newEmployee=new Employee(110,"swetha",72000);
            service.addEmployee(newEmployee);
            //service.updateSalary(106, 25000);
            //service.removeEmployee(111);
        	//System.out.println("\nEmployee ID Founded");
        	
        	service.searchEmployee(108);
        }
            
        catch (CustomException e) 
        {
         System.out.println("Error: "+e.getMessage());
        } 
        catch (IllegalArgumentException e) 
        {
         System.out.println("Invalid Input: " + e.getMessage());
        } 
        catch (org.springframework.dao.DataAccessException e) 
        {
          System.out.println("Database operation failed.");
        }       
      
        
        



       
        
       
        
    }
}

