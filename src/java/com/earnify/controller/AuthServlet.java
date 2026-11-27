package com.earnify.controller;

import com.earnify.dao.StudentDAO;
import com.earnify.dao.UserDAO;
import com.earnify.model.User;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        try {
            if ("login".equals(action)) {
                handleLogin(request, response);
            } else if ("signup".equals(action)) {
                handleSignUp(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        User user = userDAO.validateUser(email, password);
        String contextPath = request.getContextPath();
        
        if (user != null) {
            // Load detail berdasarkan role
            if ("Student".equalsIgnoreCase(user.getRole())) {
                StudentDAO studentDAO = new StudentDAO();
                studentDAO.loadStudentDetails(user); 
            } else if ("Recruiter".equalsIgnoreCase(user.getRole())) {
                userDAO.loadRecruiterDetails(user); 
            }

            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            // FIX: Arahkan ke Servlet yang mengendalikan logic, bukan terus ke file JSP
            if ("Admin".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(contextPath + "/AdminServlet?action=listReports");   
            } else if ("Recruiter".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(contextPath + "/RecruiterServlet?action=dashboard"); 
            } else if ("Student".equalsIgnoreCase(user.getRole())) {
                response.sendRedirect(contextPath + "/StudentServlet?action=viewDashboard");
            } else {
                response.sendRedirect(contextPath + "/login.jsp?error=role");
            }
        } else {
            response.sendRedirect(contextPath + "/login.jsp?error=invalid");
        }
    }

    private void handleSignUp(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String role = request.getParameter("role");
        String password = request.getParameter("password");
        String companyName = request.getParameter("companyName");
        String companyEmail = request.getParameter("companyEmail");

        User newUser = new User();
        newUser.setName(name);
        newUser.setEmail(email);
        newUser.setRole(role);
        newUser.setPassword(password);
        
        if ("Recruiter".equalsIgnoreCase(role)) {
            newUser.setCompanyName(companyName);
            newUser.setCompanyEmail(companyEmail);
        }

        userDAO.insertUser(newUser);
        
        response.sendRedirect(request.getContextPath() + "/login.jsp?status=registered");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}