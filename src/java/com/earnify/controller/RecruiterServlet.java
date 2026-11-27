/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.earnify.controller;

import com.earnify.dao.ReportDAO;
import com.earnify.model.Report;
import com.earnify.dao.RecruiterDAO;
import com.earnify.model.Application;
import com.earnify.model.Job;
import com.earnify.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RecruiterServlet")
public class RecruiterServlet extends HttpServlet {

    private RecruiterDAO recruiterDAO = new RecruiterDAO();
    private ReportDAO reportDAO = new ReportDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null || !"Recruiter".equalsIgnoreCase(currentUser.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "dashboard";
        }

        try {
            if (action.equals("dashboard")) {
                int recruiterID = currentUser.getUserID();

                request.setAttribute("activeJobsCount", recruiterDAO.getTotalJobsByRecruiter(recruiterID));
                request.setAttribute("totalApplications", recruiterDAO.getTotalApplicationsByRecruiter(recruiterID));
                request.setAttribute("pendingCount", recruiterDAO.getPendingApplicationsCount(recruiterID));
                request.setAttribute("reportCount", recruiterDAO.getReportCount(recruiterID));
                request.setAttribute("myJobs", recruiterDAO.getJobsByRecruiter(recruiterID));

                request.getRequestDispatcher("recruiter_dashboard.jsp").forward(request, response);
            } else if ("manageJobs".equals(action)) {
                int recruiterID = currentUser.getUserID();
                List<Job> myJobs = recruiterDAO.getJobsByRecruiter(recruiterID);

                request.setAttribute("myJobs", myJobs);
                request.getRequestDispatcher("recruiter_job_management.jsp").forward(request, response);
            } else if ("deleteJob".equals(action)) {

                int jobID = Integer.parseInt(request.getParameter("jobId"));
                recruiterDAO.deleteJob(jobID);

                response.sendRedirect(
                        "RecruiterServlet?action=manageJobs&status=deleted");

            } else if ("changeStatus".equals(action)) {

                int jobID
                        = Integer.parseInt(request.getParameter("jobId"));

                String status
                        = request.getParameter("status");

                recruiterDAO.updateJobStatus(jobID, status);

                response.sendRedirect(
                        "RecruiterServlet?action=manageJobs");

            } else if ("viewJob".equals(action)) {
         
                String idParam = request.getParameter("jobId");
                if (idParam == null) {
                    response.sendRedirect("RecruiterServlet?action=manageJobs");
                    return;
                }

                int jobID = Integer.parseInt(idParam);

                Job job = recruiterDAO.getJobById(jobID);

                String editMode = request.getParameter("edit");
                if ("true".equals(editMode)) {
                    request.setAttribute("editMode", true);
                }

                request.setAttribute("job", job);
                request.getRequestDispatcher("job_details.jsp").forward(request, response);
            } else if ("viewApplications".equals(action)) {
                int jobID = Integer.parseInt(request.getParameter("jobID"));
                List<Application> apps = recruiterDAO.getApplicationsByJob(jobID);

                request.setAttribute("Applications", apps);
                request.getRequestDispatcher("recruiter_applications.jsp").forward(request, response);
            } else if ("viewProfile".equals(action)) {
                request.getRequestDispatcher("recruiter_profile.jsp").forward(request, response);
            } else if ("viewReports".equals(action)) {

                List<Report> userReports
                        = reportDAO.getReportsByUserId(currentUser.getUserID());

                request.setAttribute("myReports", userReports);

                request.getRequestDispatcher("my_reports.jsp")
                        .forward(request, response);

            } else if ("viewReportDetails".equals(action)) {

                int reportId
                        = Integer.parseInt(request.getParameter("id"));

                Report reportDetails
                        = reportDAO.getReportById(reportId);

                request.setAttribute("reportDetails", reportDetails);

                request.getRequestDispatcher("report_details.jsp")
                        .forward(request, response);

            } else if ("deleteReport".equals(action)) {

                int reportId
                        = Integer.parseInt(request.getParameter("id"));

                reportDAO.deleteReport(reportId);

                response.sendRedirect(
                        "RecruiterServlet?action=viewReports");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=system_error");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("postJob".equals(action)) {
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("currentUser");

            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            String title = request.getParameter("title");
        
            if (title == null || title.trim().isEmpty()) {
                response.sendRedirect("RecruiterServlet?action=manageJobs&error=invalid_data");
                return;
            }

            Job job = new Job();
            job.setTitle(title);
            job.setLocation(request.getParameter("location"));
            job.setDepartment(request.getParameter("department"));
            job.setSalary(request.getParameter("salary"));
            job.setDescription(request.getParameter("description"));
            job.setRecruiterID(user.getUserID());

            recruiterDAO.addJob(job);
            response.sendRedirect("RecruiterServlet?action=manageJobs&status=success");
        } else if ("updatesJob".equals(action)) {
           
            int jobID = Integer.parseInt(request.getParameter("jobID"));
            String title = request.getParameter("title");
            String location = request.getParameter("location");
            String dept = request.getParameter("department");
            String desc = request.getParameter("description");
            String salary = request.getParameter("salary");

            Job job = new Job();
            job.setJobID(jobID);
            job.setTitle(title);
            job.setLocation(location);
            job.setDepartment(dept);
            job.setDescription(desc);
            job.setSalary(salary);

            recruiterDAO.updateJob(job);

            response.sendRedirect("RecruiterServlet?action=viewJob&jobId=" + jobID);
        } else if ("updateProfile".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            String newName = request.getParameter("companyName");
            String newEmail = request.getParameter("companyEmail");

            if (recruiterDAO.updateRecruiterProfile(id, newName, newEmail)) {
                HttpSession session = request.getSession();
                User currentUser = (User) session.getAttribute("currentUser");
                currentUser.setCompanyName(newName);
                currentUser.setCompanyEmail(newEmail);

                response.sendRedirect("RecruiterServlet?action=viewProfile&updateStatus=success");
            } else {
                response.sendRedirect("RecruiterServlet?action=viewProfile&updateStatus=error");
            }
        } else if ("submitReport".equals(action)) {

            HttpSession session = request.getSession();
            User currentUser = (User) session.getAttribute("currentUser");

            Report report = new Report();

            report.setCategory(request.getParameter("category"));
            report.setDescription(request.getParameter("description"));
            report.setStatus("PENDING");

            report.setStudentID(currentUser.getUserID());

            reportDAO.insertReport(report);

           response.sendRedirect("RecruiterServlet?action=viewReports");
        }

    }
}