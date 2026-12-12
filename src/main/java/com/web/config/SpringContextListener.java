package com.web.config;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;

@WebListener
public class SpringContextListener implements ServletContextListener 
{

    private ApplicationContext context;

    @Override
    public void contextInitialized(ServletContextEvent event) 
    {

        context = new ClassPathXmlApplicationContext(
            "applicationContext.xml"
        );

        ServletContext servletContext = event.getServletContext();

        servletContext.setAttribute("springContext", context);

        System.out.println("Spring Context Loaded Successfully");
        System.out.println("Spring Context Stored: "
                + servletContext.getAttribute("springContext"));
    }

    @Override
    public void contextDestroyed(ServletContextEvent event) {

        if (context != null) {
            ((ClassPathXmlApplicationContext) context).close();
        }
    }
}
