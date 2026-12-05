package controllers;

import java.util.Date;
import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
/**
 *
 * @author markj
 */
@WebListener
public class MyContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
<<<<<<< Updated upstream
        String mp = "MP4";
        sce.getServletContext().setAttribute("mp", mp);
        Date date = new Date();
        sce.getServletContext().setAttribute("date", date);
        sce.getServletContext().setAttribute("pageheader", "ICS2608 | 2CSA | BARROS, LORENZO ETHAN / BOLALIN SEAN / CARO ALDRIN / GONZALES MARK JOSEPH  ");
=======
        //When the web application starts, instantiate a java.util.Date object representing the current date and time.
        Date date = new Date(); 
        //Store the date object in the ServletContext so that it can be accessed by the servlets and JSP pages.
        sce.getServletContext().setAttribute("date", date); 
        String mp = "MP4";
        sce.getServletContext().setAttribute("mp", mp);
        sce.getServletContext().setAttribute("pageheader", "ICS2608 | 2CSA | BARROS, LORENZO ETHAN / BOLALIN, SEAN / CARO, ALDRIN / GONZALES, MARK JOSEPH");
>>>>>>> Stashed changes
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
    
    
}
