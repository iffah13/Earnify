<%-- 
    Document   : recruiter_job_management
    Author     : user
--%>
<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Job Management | Earnify</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
</head>
<body class="bg-slate-50 text-slate-800 min-h-screen">

    <jsp:include page="header.jsp" />

    <div class="container mx-auto p-6 max-w-6xl">
        <%-- Header Section --%>
        <div class="flex justify-between items-center mb-8">
            <div>
                <h2 class="text-3xl font-extrabold text-slate-900">Job Management</h2>
                <p class="text-slate-500 mt-1">Manage, edit, and track your active job postings.</p>
            </div>
            <a href="recruiter_post_job.jsp" class="bg-indigo-600 hover:bg-indigo-700 text-white px-6 py-3 rounded-xl font-bold transition flex items-center gap-2 shadow-lg shadow-indigo-200">
                <i class="fa-solid fa-plus"></i> Post New Job
            </a>
        </div>

        <%-- Search Bar --%>
        <div class="mb-8">
            <input type="text" id="searchInput" onkeyup="filterJobs()" placeholder="Search jobs by title..." 
                   class="w-full border border-slate-200 p-4 rounded-xl focus:ring-2 focus:ring-indigo-500 outline-none shadow-sm">
        </div>

        <%-- Job List --%>
        <div id="jobList" class="space-y-4">
            <c:choose>
                <c:when test="${not empty myJobs}">
                    <c:forEach var="job" items="${myJobs}">
                        <div class="job-card bg-white p-6 rounded-2xl shadow-sm border border-slate-200 flex items-center justify-between hover:shadow-md transition">
                            <div class="flex-1">
                                <h3 class="job-title text-lg font-bold text-slate-900 hover:text-indigo-600 transition">
                                    <a href="RecruiterServlet?action=viewJob&jobId=${job.jobID}">${job.title}</a>
                                </h3>
                                <div class="flex gap-6 mt-2 text-sm text-slate-500">
                                    <span class="flex items-center gap-1.5"><i class="fa-solid fa-location-dot"></i> ${job.location}</span>
                                    <span class="flex items-center gap-1.5"><i class="fa-solid fa-calendar-days"></i> Posted: ${job.datePosted}</span>
                                </div>
                            </div>

                            <div class="px-6 text-center">
                                <span class="px-3 py-1 rounded-full text-xs font-bold uppercase tracking-wide border 
                                    ${job.status == 'Open' ? 'bg-emerald-50 text-emerald-700 border-emerald-200' : 'bg-red-50 text-red-700 border-red-200'}">
                                    ${job.status}
                                </span>
                            </div>

                            <div class="flex items-center gap-1 border-l pl-6">
                                <!-- View Applications -->
                                <a href="RecruiterServlet?action=viewApplications&jobID=${job.jobID}" title="View Applications"
                                   class="text-slate-400 hover:text-blue-600 transition p-3">
                                    <i class="fa-solid fa-users text-lg"></i>
                                </a>
                                <!-- Edit -->
                                <a href="JobServlet?action=editJob&jobId=${job.jobID}" title="Edit Job"
                                   class="text-slate-400 hover:text-indigo-600 transition p-3">
                                    <i class="fa-solid fa-pen-to-square text-lg"></i>
                                </a>
                                <!-- Toggle Status -->
                                <a href="RecruiterServlet?action=changeStatus&jobId=${job.jobID}&status=${job.status == 'Open' ? 'Closed' : 'Open'}"
                                   onclick="return confirm('Change status of this job?')" title="Toggle Status"
                                   class="text-slate-400 hover:text-orange-600 transition p-3">
                                   <i class="fa-solid ${job.status == 'Open' ? 'fa-lock' : 'fa-lock-open'} text-lg"></i>
                                </a>
                                <!-- Delete -->
                                <a href="RecruiterServlet?action=deleteJob&jobId=${job.jobID}" onclick="return confirm('Are you sure you want to delete this job?')" title="Delete Job"
                                   class="text-slate-400 hover:text-red-600 transition p-3">
                                    <i class="fa-solid fa-trash-can text-lg"></i>
                                </a>
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="bg-white p-12 text-center rounded-2xl border border-dashed border-slate-300">
                        <i class="fa-solid fa-briefcase text-slate-300 text-4xl mb-4"></i>
                        <p class="text-slate-500">No jobs posted yet. Click "Post New Job" to get started.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <script>
        function filterJobs() {
            let input = document.getElementById('searchInput').value.toLowerCase();
            let cards = document.getElementsByClassName('job-card');
            for (let i = 0; i < cards.length; i++) {
                let title = cards[i].querySelector('.job-title').innerText.toLowerCase();
                cards[i].style.display = title.includes(input) ? "" : "none";
            }
        }
    </script>
</body>
</html>