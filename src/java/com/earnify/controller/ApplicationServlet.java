/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.earnify.controller;

/**
 *
 * @author user
 */


import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.earnify.dao.ApplicationDAO;
import com.earnify.model.Application;

@WebServlet("/ApplicationServlet")
public class ApplicationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ApplicationDAO applicationDAO;

    @Override
    public void init() {
        applicationDAO = new ApplicationDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "updateStatus":
                    updateStatus(request, response);
                    break;
                case "list":
                default:
                    listApplications(request, response);
                    break;
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void updateStatus(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String status = request.getParameter("status");

            applicationDAO.updateApplicationStatus(id, status);
            
            response.sendRedirect("ApplicationServlet?action=list&update=success");
            
        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("ApplicationServlet?action=list&update=failed");
        }
    }

    private void listApplications(HttpServletRequest request, HttpServletResponse response) 
            throws SQLException, ServletException, IOException {
        
        List<Application> listApp = applicationDAO.selectAllApplications();
        
        request.setAttribute("listApplications", listApp);
        
        request.getRequestDispatcher("recruiter_applications.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}