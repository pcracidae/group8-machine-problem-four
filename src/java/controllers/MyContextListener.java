package controllers;

import java.util.Date;
import java.util.Enumeration;
import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

/**
 *
 * @author markj, Gabriel
 */
public class MyContextListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        ServletContext ctx = sce.getServletContext();
        ctx.setAttribute("Identifier", "MP4");
        ctx.setAttribute("pageheader", "ICS2608 | 2CSA | BARROS, LORENZO ETHAN / BOLALIN, SEAN / CARO, ALDRIN / GONZALES, MARK JOSEPH");
        ctx.setAttribute("visitorCount", 0);

        Enumeration<String> names = ctx.getInitParameterNames();
        while (names.hasMoreElements()) {
            String name = names.nextElement();
            if (name.startsWith("grade.")) {
                ctx.setAttribute(name, ctx.getInitParameter(name));
            }
        }
        
        // I removed the overly complex date system.
        
        ctx.setAttribute("DateTime", new Date());
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
    }
}
