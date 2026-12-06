package controllers;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;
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

    private ScheduledExecutorService clock;

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        final ServletContext ctx = sce.getServletContext();
        ctx.setAttribute("mp", "MP4");
        ctx.setAttribute("pageheader", "ICS2608 | 2CSA | BARROS, LORENZO ETHAN / BOLALIN, SEAN / CARO, ALDRIN / GONZALES, MARK JOSEPH");
        ctx.setAttribute("visitorCount", 0);
        ctx.setAttribute("date", now());

        // Refresh the date and time attribute every second
        clock = Executors.newSingleThreadScheduledExecutor(r -> {
            Thread t = new Thread(r, "footer-clock");
            t.setDaemon(true);
            return t;
        });
        clock.scheduleAtFixedRate(() -> ctx.setAttribute("date", now()), 1, 1, TimeUnit.SECONDS);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        if (clock != null) {
            clock.shutdownNow();
        }
    }

    private static String now() {
        return new SimpleDateFormat("EEE, MMM dd yyyy hh:mm:ss a").format(new Date());
    }
}
