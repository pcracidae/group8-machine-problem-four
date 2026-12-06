/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controllers;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author markj, Gabriel
 */
public class LoginServlet extends HttpServlet {

    public static int visitorCount = 0;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // User Inputs, which are checked against DD.
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // Empty Conditions
        boolean noUser = (username == null || username.trim().isEmpty());
        boolean noPass = (password == null || password.trim().isEmpty());

        // Student
        String studentUsername  = getServletConfig().getInitParameter("studentUsername");
        String studentPassword  = getServletConfig().getInitParameter("studentPassword");
        String studentName      = getServletConfig().getInitParameter("studentName");

        // Teacher
        String teacherUsername  = getServletConfig().getInitParameter("teacherUsername");
        String teacherPassword  = getServletConfig().getInitParameter("teacherPassword");
        String teacherName      = getServletConfig().getInitParameter("teacherName");

        if (noUser || noPass) 
        {
            request.setAttribute(
                    "errorMessage", 
                    "Username and password are required."
            );
            
            request.getRequestDispatcher("/WEB-INF/error.jsp").forward(request, response);
            
        } 
        else if (username.equals(studentUsername) && password.equals(studentPassword)) 
        {
            // Redirect to student-side.
            
            HttpSession session = request.getSession();
            session.setAttribute("role", "student");
            session.setAttribute("displayName", studentName);
            response.sendRedirect(request.getContextPath() + "/student/welcome.jsp");
            
        } 
        else if (username.equals(teacherUsername) && password.equals(teacherPassword)) 
        {
            
            // Redirect to teacher-side
            
            HttpSession session = request.getSession();
            session.setAttribute("role", "teacher");
            session.setAttribute("displayName", teacherName);
            response.sendRedirect(request.getContextPath() + "/teacher/welcome.jsp");
        } 
        else 
        {
            request.setAttribute(
                    "errorMessage", 
                    "Incorrect username or password."
            );
            request.getRequestDispatcher("/WEB-INF/error.jsp").forward(request, response);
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
