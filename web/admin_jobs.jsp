<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Earnify - Admin Jobs Management</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
    </head>
    <body class="bg-slate-50 min-h-screen font-sans text-slate-900">

        <jsp:include page="header.jsp"/>

        <main class="max-w-7xl mx-auto p-8">
            <div class="flex flex-col md:flex-row md:items-center justify-between mb-8 gap-4">
                <div>
                    <h2 class="text-2xl font-bold text-slate-900">Job Listings</h2>
                    <p class="text-slate-500 text-sm">Manage and moderate all job postings in the system.</p>
                </div>

                <form action="AdminServlet" method="get" class="flex gap-2">
                    <input type="hidden" name="action" value="listJobs">
                    <input type="text" name="search" placeholder="Filter by company or title..." value="${param.search}" class="border border-slate-200 rounded-xl px-4 py-2.5 text-sm w-72 focus:ring-2 focus:ring-indigo-500 outline-none">
                    <button type="submit" class="bg-slate-900 text-white px-5 py-2.5 rounded-xl text-sm font-semibold hover:bg-slate-800 transition">
                        Search
                    </button>
                </form>
            </div>

            <div class="bg-white rounded-2xl shadow-sm border border-slate-200 overflow-hidden">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-slate-50 text-slate-400 text-[10px] uppercase tracking-widest font-bold">
                            <th class="px-8 py-4">Job Details</th>
                            <th class="px-8 py-4">Company</th>
                            <th class="px-8 py-4">Status</th>
                            <th class="px-8 py-4 text-center">Action</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-100">
                        <c:choose>
                            <c:when test="${not empty allJobs}">
                                <c:forEach items="${allJobs}" var="job">
                                    <tr class="hover:bg-slate-50 transition group">
                                        <td class="px-8 py-5">
                                            <p class="font-semibold text-slate-800">${job.title}</p>
                                            <p class="text-xs text-slate-400">ID: #${job.jobID}</p>
                                        </td>
                                        <td class="px-8 py-5 text-sm text-slate-600">${job.department}</td>
                                        <td class="px-8 py-5">
                                            <span class="px-3 py-1 text-[10px] font-bold uppercase rounded-full ${job.status == 'OPEN' ? 'bg-emerald-50 text-emerald-600' : 'bg-amber-50 text-amber-600'}">
                                                ${job.status}
                                            </span>
                                        </td>
                                        <td class="px-8 py-5 text-center flex justify-center gap-4">
                                            <a href="AdminServlet?action=viewJob&id=${job.jobID}" class="text-indigo-600 hover:text-indigo-900 text-sm font-medium">
                                                <i class="fa-solid fa-eye mr-1"></i> View
                                            </a>
                                            <a href="AdminServlet?action=deleteJob&id=${job.jobID}" onclick="return confirm('Are you sure want to delete this job?');" class="text-red-600 hover:text-red-800 text-sm font-medium">
                                                <i class="fa-solid fa-trash mr-1"></i> Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="4" class="px-8 py-16 text-center text-slate-400">
                                        <i class="fa-solid fa-folder-open text-4xl mb-4"></i>
                                        <p>No job listings found.</p>
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </main>
    </body>
</html>