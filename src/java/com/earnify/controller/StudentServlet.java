package com.earnify.controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.earnify.dao.ApplicationDAO;
import com.earnify.model.Application;
import com.earnify.dao.JobDAO;
import com.earnify.dao.ReportDAO;
import com.earnify.dao.StudentDAO;
import com.earnify.model.Job;
import com.earnify.model.User;
import com.earnify.model.Report;

@WebServlet("/StudentServlet")
public class StudentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private StudentDAO studentDAO = new StudentDAO();
    private ApplicationDAO applicationDAO = new ApplicationDAO();
    private JobDAO jobDAO = new JobDAO();
    private ReportDAO reportDAO = new ReportDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Jika session tiada, paksa ke login
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User currentUser = (User) session.getAttribute("currentUser");

        // Kawalan akses
        if ("Admin".equals(currentUser.getRole())) {
            response.sendRedirect("AdminServlet?action=listReports");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "viewDashboard";
        }

        switch (action) {
            case "viewDashboard":
                request.setAttribute("availableJobs", jobDAO.selectAllOpenJobs());
                request.setAttribute("myApplications", applicationDAO.getApplicationsByStudent(currentUser.getUserID()));
                request.setAttribute("myReports", reportDAO.getReportsByUserId(currentUser.getUserID()));
                request.getRequestDispatcher("student_dashboard.jsp").forward(request, response);
                break;

            case "viewApplications":
                request.setAttribute("myApplications", applicationDAO.getApplicationsByStudent(currentUser.getUserID()));
                request.getRequestDispatcher("my_applications.jsp").forward(request, response);
                break;

            case "viewProfile":
                request.getRequestDispatcher("student_profile.jsp").forward(request, response);
                break;

            case "viewReports":
                request.setAttribute("myReports", reportDAO.getReportsByUserId(currentUser.getUserID()));
                request.getRequestDispatcher("my_reports.jsp").forward(request, response);
                break;

            case "deleteReport":
                reportDAO.deleteReport(Integer.parseInt(request.getParameter("id")));
                response.sendRedirect("StudentServlet?action=viewReports");
                break;

            case "listJobs":
                request.setAttribute("filteredJobs", jobDAO.selectAllOpenJobs());
                request.getRequestDispatcher("job_list.jsp").forward(request, response);
                break;

            case "viewDetails":
                request.setAttribute("job", jobDAO.getJobById(Integer.parseInt(request.getParameter("id"))));
                request.getRequestDispatcher("job_details.jsp").forward(request, response);
                break;

            case "apply":
                handleJobApplication(request, response, session);
                break;

            default:
                response.sendRedirect("StudentServlet?action=viewDashboard");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("updateProfile".equals(action)) {
            updateProfile(request, response);
        } else if ("submitReport".equals(action)) {
            handleReportSubmission(request, response, request.getSession());
        } else {
            doGet(request, response);
        }
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        try {
            int userID = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String skills = request.getParameter("skills");

            boolean isUpdated = studentDAO.updateStudentProfile(userID, name, email, phone, address, skills);

            if (isUpdated) {
                // Update session object supaya paparan terus berubah
                HttpSession session = request.getSession();
                User user = (User) session.getAttribute("currentUser");
                user.setName(name);
                user.setEmail(email);
                user.setPhone(phone);
                user.setAddress(address);
                user.setSkills(skills);

                response.sendRedirect("StudentServlet?action=viewProfile&updateStatus=success");
            } else {
                response.sendRedirect("StudentServlet?action=viewProfile&updateStatus=error");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("StudentServlet?action=viewProfile&updateStatus=error");
        }
    }

    private void handleReportSubmission(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {
        try {
            User currentUser = (User) session.getAttribute("currentUser");
            Report r = new Report();
            r.setCategory(request.getParameter("category"));
            r.setDescription(request.getParameter("description"));
            r.setStatus("PENDING");
            r.setStudentID(currentUser.getUserID());
            reportDAO.insertReport(r);
            response.sendRedirect("StudentServlet?action=viewReports&status=success");
        } catch (Exception e) {
            response.sendRedirect("StudentServlet?action=viewReports&status=error");
        }
    }

    private void handleJobApplication(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {
        try {
            User u = (User) session.getAttribute("currentUser");
            if (applicationDAO.applyForJob(Integer.parseInt(request.getParameter("jobId")), u.getUserID())) {
                response.sendRedirect("StudentServlet?action=viewApplications");
            } else {
                response.sendRedirect("StudentServlet?action=listJobs&msg=already_applied");
            }
        } catch (Exception e) {
            response.sendRedirect("StudentServlet?action=listJobs");
        }
    }
}
