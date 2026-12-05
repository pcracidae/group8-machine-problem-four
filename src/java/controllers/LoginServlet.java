/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controllers;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author markj
 */
public class LoginServlet extends HttpServlet {

    /**
     * Handles the login form. Valid credentials are read from the servlet's
     * init-params in web.xml (ServletConfig). On success the user's role is
     * stored in the HttpSession; on failure an error message is forwarded to
     * /WEB-INF/error.jsp.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // gets the username and password
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // reads the configured credentials from web.xml
        String studentUsername = getServletConfig().getInitParameter("studentUsername");
        String studentPassword = getServletConfig().getInitParameter("studentPassword");

        String teacherUsername = getServletConfig().getInitParameter("teacherUsername");
        String teacherPassword = getServletConfig().getInitParameter("teacherPassword");

        //check if empty
        boolean noUser = (username == null || username.trim().isEmpty());
        boolean noPass = (password == null || password.trim().isEmpty());

        String errorMessage = null;
        String role = null;

        //check conditions
        if (noUser && noPass) {
            errorMessage = "Username and password are both required.";
        }
        else if (noUser) {
            errorMessage = "Username is required.";
        }
        else if (noPass) {
            errorMessage = "Password is required.";
        }
        else {
            username = username.trim();

            if (username.equals(studentUsername)) {
                if (password.equals(studentPassword)) {
                    role = "student";
                } else {
                    errorMessage = "Incorrect password.";
                }
            }
            else if (username.equals(teacherUsername)) {
                if (password.equals(teacherPassword)) {
                    role = "teacher";
                } else {
                    errorMessage = "Incorrect password.";
                }
            }
            else {
                errorMessage = "Incorrect username.";
            }
        }

        //check if this is an error, else go to the welcome page of the role
        if (errorMessage != null) {
            request.setAttribute("errorMessage", errorMessage);
            RequestDispatcher rd = request.getRequestDispatcher("/WEB-INF/error.jsp");
            rd.forward(request, response);
        } else {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            session.setAttribute("role", role);
            response.sendRedirect(request.getContextPath() + "/" + role + "/welcome.jsp");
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

}
