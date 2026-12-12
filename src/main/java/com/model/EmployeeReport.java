/*This class is for using of singleton bean Scope */
package com.model;

import org.springframework.context.annotation.Scope;
import org.springframework.stereotype.Component;

@Component
@Scope("prototype")
public class EmployeeReport 
{
  public EmployeeReport()
  {
	  System.out.println("New EmployeeReport Object Created");
  }
  public void generateReport()
  {
	  System.out.println("Generating Employee Report");
  }
}
