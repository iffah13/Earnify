/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.earnify.controller;

/**
 *
 * @author user
 */
import com.earnify.dao.JobDAO;
import com.earnify.model.Job;
import com.earnify.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/JobServlet")
public class JobServlet extends HttpServlet {

    private JobDAO jobDAO = new JobDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "listAll";
        }

        try {
            switch (action) {
                case "listAll":
                    List<Job> jobList = jobDAO.selectAllOpenJobs();

                    if (jobList != null) {
                        System.out.println("Data Diterima di Servlet: " + jobList.size());
                        for (Job j : jobList) {
                            System.out.println("Job Title: " + j.getTitle());
                        }
                    }

                    request.setAttribute("filteredJobs", jobList);
                    request.getRequestDispatcher("job_list.jsp").forward(request, response);
                    break;
                case "viewDetails":
                    viewJobDetails(request, response);
                    break;
                case "editJob":
                    editJobForm(request, response);
                    break;
                case "adminList":
                    request.setAttribute("allJobs", jobDAO.getAllJobs(request.getParameter("search")));
                    request.getRequestDispatcher("admin_jobs.jsp").forward(request, response);
                    break;

                default:
                    response.sendRedirect("RecruiterServlet?action=dashboard");
                    break;
            }
        } catch (Exception ex) {
            throw new ServletException(ex);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("insertJob".equals(action)) {
            try {
                insertJob(request, response);
            } catch (Exception e) {
                throw new ServletException(e);
            }
        } else {
            doGet(request, response);
        }
    }

    private void listJobs(HttpServletRequest request, HttpServletResponse response) throws Exception {
        List<Job> jobList = jobDAO.selectAllOpenJobs();

        System.out.println("DEBUG: Bilangan kerja yang ditemui = " + (jobList != null ? jobList.size() : "null"));

        request.setAttribute("filteredJobs", jobList);
        request.getRequestDispatcher("job_list.jsp").forward(request, response);
    }

    private void insertJob(HttpServletRequest request, HttpServletResponse response)
            throws Exception {
        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("currentUser") : null;

        if (currentUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        Job newJob = new Job();
        newJob.setTitle(request.getParameter("title"));
        newJob.setCompanyName(request.getParameter("companyName"));
        newJob.setLocation(request.getParameter("location"));
        newJob.setDepartment(request.getParameter("department"));
        newJob.setJobType(request.getParameter("jobType"));
        newJob.setSalary(request.getParameter("salary"));
        newJob.setDescription(request.getParameter("description"));
        newJob.setRecruiterID(currentUser.getUserID());

        jobDAO.insertJob(newJob);
        response.sendRedirect("RecruiterServlet?action=dashboard");
    }

    private void viewJobDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idParam = request.getParameter("jobId");
        if (idParam != null) {
            int jobId = Integer.parseInt(idParam);
            Job job = jobDAO.getJobById(jobId);
            request.setAttribute("job", job);
            request.getRequestDispatcher("job_details.jsp").forward(request, response);
        } else {
            response.sendRedirect("JobServlet?action=listAll");
        }
    }

    private void editJobForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int jobId = Integer.parseInt(request.getParameter("jobId"));
        Job job = jobDAO.getJobById(jobId);
        request.setAttribute("job", job);
        request.setAttribute("editMode", true);
        request.getRequestDispatcher("job_details.jsp").forward(request, response);
    }
}