package controllers;

import java.io.IOException;
import java.util.Enumeration;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Gabriel
 */
public class UpdateGradesServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException 
    {

        // You can only change grades if you're logged in.
        HttpSession session = request.getSession(false);
        String role = (session != null) ? (String) session.getAttribute("role") : null;
        
        if (!"teacher".equals(role)) 
        {
            response.sendError(403);
            return;
        }

        Enumeration<String> names = request.getParameterNames();
        ServletContext ctx = getServletContext();
        
        while (names.hasMoreElements()) 
        {
            String name = names.nextElement();
            String value = request.getParameter(name).trim();
            if (name.startsWith("grade.") && ctx.getAttribute(name) != null && !value.isEmpty()) 
            {
                ctx.setAttribute(name, value);
            }
        }

        response.sendRedirect(request.getContextPath() + "/teacher/classes.jsp?saved=1");
    }
}
