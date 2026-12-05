<<<<<<< Updated upstream
package controllers;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
=======
/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controllers;

import java.io.IOException;
import java.io.PrintWriter;
>>>>>>> Stashed changes
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
<<<<<<< Updated upstream
=======
import javax.servlet.http.HttpSession;
>>>>>>> Stashed changes

/**
 *
 * @author markj
 */
public class LoginServlet extends HttpServlet {
<<<<<<< Updated upstream
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
            // gets the username and password
            String username = request.getParameter("username");
            String password = request.getParameter("password");
        
            // reads the configured credentials from web.xml
            String validUsername = getServletConfig().getInitParameter("username");
            String validPassword = getServletConfig().getInitParameter("password");
        
            //check if empty
            boolean noUser = (username == null || username.trim().isEmpty());
            boolean noPass = (password == null || password.trim().isEmpty());
        
            //initialize error message
            String errorMessage = null;
        
            //check conditions
            if (noUser && noPass) 
            {
                errorMessage = "Username and password are both required.";
            } 
            else if (noUser) 
            {
                errorMessage = "Username is required.";
            } 
            else if (noPass) 
            {
                errorMessage = "Password is required.";
            } 
            else if (!username.trim().equals(validUsername) && !password.equals(validPassword)) 
            {
                errorMessage = "Incorrect username and password.";
            } 
            else if (!username.trim().equals(validUsername)) 
            {
                errorMessage = "Incorrect username.";
            } 
            else if (!password.equals(validPassword)) 
            {
                errorMessage = "Incorrect password.";
            }
            
            //check if this is an error, else go to success
            if (errorMessage != null) {
                request.setAttribute("errorMessage", errorMessage);
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/error.jsp");
                rd.forward(request, response);
            } else {
                RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/success.jsp");
                rd.forward(request, response);
        }
    }
=======

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
//        response.setContentType("text/html;charset=UTF-8");
//        PrintWriter out=response.getWriter();
        
     
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        //check if empty
        boolean noUser = (username == null || username.trim().isEmpty());
        boolean noPass = (password == null || password.trim().isEmpty());
        
        String studentUsername = getServletConfig().getInitParameter("studentUsername");
        String studentPassword = getServletConfig().getInitParameter("studentPassword");
        
        String teacherUsername = getServletConfig().getInitParameter("teacherUsername");
        String teacherPassword = getServletConfig().getInitParameter("teacherPassword");
        
        if(username.equals(studentUsername) && password.equals(studentPassword)){
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setAttribute("role", "student");
            response.sendRedirect(request.getContextPath() + "/student/welcome.jsp");
        }
        else if(username.equals(teacherUsername) && password.equals(teacherPassword)){
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setAttribute("role", "teacher");
            response.sendRedirect(request.getContextPath() + "/teacher/welcome.jsp");
        }
        
    }

    /**
     * Returns a short description of the servlet.
     *
        * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

>>>>>>> Stashed changes
}
