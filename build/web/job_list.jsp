<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Earnify - Available Opportunities</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
    </head>
    <body class="bg-slate-50 min-h-screen">

        <jsp:include page="header.jsp" />

        <main class="max-w-6xl mx-auto px-6 py-10">
            <h2 class="text-2xl font-bold mb-6">Available Opportunities</h2>

            <div id="jobListContainer" class="space-y-4">
                <c:choose>
                    <c:when test="${not empty filteredJobs}">
                        <c:forEach items="${filteredJobs}" var="job">
                            <div class="bg-white p-6 rounded-xl shadow-sm border border-slate-200 flex justify-between items-center hover:shadow-md transition">
                                <div>
                                    <h3 class="font-bold text-lg text-slate-900">${job.title}</h3>
                                    <p class="text-slate-600 text-sm">${job.department}</p>
                                    <p class="text-sm text-slate-500 mt-1">
                                        <i class="fa-solid fa-location-dot mr-1"></i> ${job.location} 
                                        <span class="mx-2 text-slate-300">|</span> 
                                        <i class="fa-solid fa-money-bill-wave mr-1"></i> RM ${job.salary}
                                    </p>
                                </div>
                                <div class="flex gap-2">
                                    <c:if test="${currentUser.role == 'Admin'}">
                                        <a href="AdminServlet?action=viewJob&id=${job.jobID}" class="border border-slate-200 px-4 py-2 rounded-lg text-sm font-semibold hover:bg-slate-50 transition">
                                            View
                                        </a>
                                        <a href="AdminServlet?action=deleteJob&id=${job.jobID}" onclick="return confirm('Are you sure you want to delete this job?');" class="bg-red-600 text-white px-4 py-2 rounded-lg text-sm font-semibold hover:bg-red-700 transition">
                                            Delete
                                        </a>
                                    </c:if>
                                    <c:if test="${currentUser.role != 'Admin'}">
                                        <a href="JobServlet?action=viewDetails&jobId=${job.jobID}" 
                                           class="bg-indigo-600 text-white px-4 py-2 rounded-lg text-sm font-semibold hover:bg-indigo-700 transition">
                                            View Details
                                        </a>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="p-16 text-center border-2 border-dashed border-slate-200 rounded-xl">
                            <i class="fa-solid fa-briefcase text-4xl text-slate-300 mb-4"></i>
                            <p class="font-semibold text-slate-400">No jobs available at the moment.</p>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </main>
    </body>
</html>