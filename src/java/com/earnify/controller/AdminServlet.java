package com.earnify.controller;

import com.earnify.dao.*;
import com.earnify.model.*;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    private ReportDAO reportDAO;
    private UserDAO userDAO;
    private JobDAO jobDAO;

    @Override
    public void init() {
        reportDAO = new ReportDAO();
        userDAO = new UserDAO();
        jobDAO = new JobDAO();
    }

    private boolean isNotAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("currentUser") : null;
        return (user == null || !"Admin".equals(user.getRole()));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (isNotAdmin(request)) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "dashboard";
        }

        switch (action) {

            case "dashboard":
                request.setAttribute("userCount", userDAO.getAllUsers().size());
                request.setAttribute("jobCount", jobDAO.countJobs());
                request.setAttribute("reportCount", reportDAO.getReportCount());
                request.getRequestDispatcher("admin_dashboard.jsp")
                        .forward(request, response);
                break;

            case "listJobs":
                request.setAttribute("filteredJobs", jobDAO.getAllJobs(""));
                request.getRequestDispatcher("job_list.jsp")
                        .forward(request, response);
                break;

            case "viewJob":
                int jobIdView = Integer.parseInt(request.getParameter("id"));
                Job job = jobDAO.getJobById(jobIdView);
                request.setAttribute("job", job);
                request.getRequestDispatcher("job_details.jsp")
                        .forward(request, response);
                break;

            case "deleteJob":
                int jobId = Integer.parseInt(request.getParameter("id"));
                jobDAO.deleteJob(jobId);
                response.sendRedirect("AdminServlet?action=listJobs");
                break;

            case "listReports":
                request.setAttribute("allReports", reportDAO.getAllReports());

                request.setAttribute("userCount", userDAO.getAllUsers().size());
                request.setAttribute("jobCount", jobDAO.countJobs());
                request.setAttribute("reportCount", reportDAO.getReportCount());

                request.setAttribute("allReports", reportDAO.getAllReports());
                request.getRequestDispatcher("my_reports.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect("AdminServlet?action=dashboard");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (isNotAdmin(request)) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if ("updateReport".equals(action)) {
            try {
                String idParam = request.getParameter("id");
                int reportID = Integer.parseInt(idParam);
                String status = request.getParameter("status");

                HttpSession session = request.getSession(false);
                int adminID = ((User) session.getAttribute("currentUser")).getUserID();

                boolean success = reportDAO.updateReportStatusOnly(reportID, status, adminID);

                System.out.println("Update status untuk ID: " + reportID + " kepada " + status);

                response.sendRedirect("AdminServlet?action=listReports");
            } catch (Exception e) {
                e.printStackTrace(); 
            }
        }
    }
}