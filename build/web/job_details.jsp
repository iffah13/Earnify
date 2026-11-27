<%-- 
    Document   : job_details
    Author     : user
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <title>${job.title} | Earnify</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>
    <body class="bg-slate-50 text-slate-800">

        <hr>
        <div class="container mx-auto p-6 max-w-4xl">

            <c:choose>
                <c:when test="${currentUser.role == 'Recruiter'}">
                    <a href="RecruiterServlet?action=manageJobs"
                       class="text-indigo-600 hover:text-indigo-800 mb-4 inline-block font-medium">
                        <i class="fa-solid fa-arrow-left mr-2"></i> Back to List
                    </a>
                </c:when>

                <c:when test="${currentUser.role == 'Admin'}">
                    <a href="JobServlet?action=adminList"
                       class="text-indigo-600 hover:text-indigo-800 mb-4 inline-block font-medium">
                        <i class="fa-solid fa-arrow-left mr-2"></i> Back to List
                    </a>
                </c:when>

                <c:otherwise>
                    <a href="StudentServlet?action=listJobs"
                       class="text-indigo-600 hover:text-indigo-800 mb-4 inline-block font-medium">
                        <i class="fa-solid fa-arrow-left mr-2"></i> Back to List
                    </a>
                </c:otherwise>
            </c:choose>

            <c:choose>
                <c:when test="${currentUser.role == 'Recruiter'}">
                    <form action="RecruiterServlet?action=updateJob" method="POST" class="bg-white p-8 rounded-2xl shadow-sm border border-slate-200">
                        <input type="hidden" name="jobID" value="${job.jobID}">
                        <c:set var="isEditable" value="true" />
                </c:when>
                <c:otherwise>
                    <div class="bg-white p-8 rounded-2xl shadow-sm border border-slate-200">
                        <c:set var="isEditable" value="false" />
                </c:otherwise>
            </c:choose>

                    <div class="border-b pb-6 mb-6">
                        <c:choose>
                            <c:when test="${isEditable && editMode}">
                                <input type="text" name="title" value="${job.title}" class="text-3xl font-bold w-full border p-2 rounded mb-4" required>
                                <div class="flex items-center gap-4 text-sm">
                                    <input type="text" name="location" value="${job.location}" class="border p-2 rounded w-1/2" placeholder="Location" required>
                                    <input type="text" name="department" value="${job.department}" class="border p-2 rounded w-1/2" placeholder="Department" required>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <h1 class="text-3xl font-bold text-slate-900 mb-2">${job.title}</h1>
                                <div class="flex items-center gap-4 text-slate-500 text-sm">
                                    <span><i class="fa-solid fa-location-dot mr-1"></i> ${job.location}</span>
                                    <span><i class="fa-solid fa-building mr-1"></i> ${job.department}</span>
                                    <span class="px-2 py-1 bg-indigo-50 text-indigo-700 rounded-full font-semibold">${job.status}</span>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="space-y-6">
                        <h3 class="font-bold text-lg mb-2">Office Location</h3>

                        <div class="w-full h-64 rounded-xl overflow-hidden shadow-sm border border-slate-200">
                            <iframe 
                                width="100%" 
                                height="100%" 
                                frameborder="0" 
                                style="border:0" 
                                src="https://www.google.com/maps?q=${job.location}&output=embed" 
                                allowfullscreen>
                            </iframe>
                        </div>
                    </div>

                    <div>
                        <h3 class="text-lg font-bold mb-2 mt-6">Job Description</h3>
                        <c:choose>
                            <c:when test="${isEditable && editMode}">
                                <textarea name="description" rows="6" class="w-full border p-3 rounded text-slate-600" required>${job.description}</textarea>
                            </c:when>
                            <c:otherwise>
                                <p class="text-slate-600 leading-relaxed whitespace-pre-line">${job.description}</p>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="bg-slate-50 p-4 rounded-xl border border-slate-100 mt-6">
                        <h3 class="font-bold mb-1">Salary</h3>
                        <c:choose>
                            <c:when test="${isEditable && editMode}">
                                <input type="text" name="salary" value="${job.salary}" class="w-full border p-2 rounded" required>
                            </c:when>
                            <c:otherwise>
                                <p class="text-indigo-600 font-semibold text-lg">RM ${job.salary}</p>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="mt-6 flex gap-4">
                        <c:choose>
                          
                            <c:when test="${currentUser.role == 'Recruiter' || currentUser.role == 'Admin'}">
                                <c:if test="${isEditable && editMode}">
                                    <button type="submit" class="bg-emerald-600 text-white px-8 py-2 rounded-lg hover:bg-emerald-700 font-semibold transition">Save Changes</button>
                                    <a href="RecruiterServlet?action=viewJob&jobId=${job.jobID}" class="px-6 py-2 rounded-lg border border-slate-300 hover:bg-slate-50 font-semibold transition">Cancel</a>
                                </c:if>
                                <c:if test="${!editMode}">
                                    <a href="RecruiterServlet?action=viewJob&jobId=${job.jobID}&edit=true" class="bg-indigo-600 text-white px-8 py-2 rounded-lg hover:bg-indigo-700 font-semibold transition">Edit Job</a>
                                </c:if>
                                <c:if test="${editMode == true}">
                                    </c:if>

                                <c:if test="${empty editMode}">
                                    </c:if>
                            </c:when>

                            <c:otherwise>
                                <a href="StudentServlet?action=apply&jobId=${job.jobID}" class="bg-indigo-600 text-white px-8 py-2 rounded-lg hover:bg-indigo-700 font-semibold transition">Apply</a>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <c:choose>
                        <c:when test="${currentUser.role == 'Recruiter' || currentUser.role == 'Admin'}"></form></c:when>
                <c:otherwise></div></c:otherwise>
            </c:choose>
        </div>
    </body>
</html>