<%-- 
    Document   : student_dashboard
    Created on : 26 May 2026, 5:39:27 pm
    Author     : user
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Earnify - Student Dashboard</title>
        <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
    </head>
    <body class="text-slate-800 font-sans min-h-screen flex flex-col">

        <jsp:include page="header.jsp"/>

        <main class="max-w-7xl mx-auto px-6 py-10 flex-1 w-full space-y-8">

            <section class="bg-gradient-to-r from-indigo-900 via-indigo-800 to-purple-800 rounded-[32px] p-8 lg:p-10 shadow-2xl text-white">
                <h1 class="text-4xl font-black">Welcome back, ${currentUser.name} 👋</h1>
                <p class="text-indigo-200 mt-2">Explore campus opportunities and track applications.</p>
            </section>

            <section class="grid grid-cols-1 md:grid-cols-3 gap-6">
                <div class="bg-indigo-600 text-white rounded-3xl p-6">
                    <p class="text-indigo-200 text-xs uppercase">Opportunities</p>
                    <h2 class="text-4xl font-black">${fn:length(availableJobs)}</h2>
                </div>
                <div class="bg-emerald-600 text-white rounded-3xl p-6">
                    <p class="text-emerald-100 text-xs uppercase">Applications</p>
                    <h2 class="text-4xl font-black">${fn:length(myApplications)}</h2>
                </div>
                <div class="bg-amber-600 text-white rounded-3xl p-6">
                    <p class="text-amber-100 text-xs uppercase">Reports</p>
                    <h2 class="text-4xl font-black">${fn:length(myReports)}</h2>
                </div>
            </section>

            <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
                <div class="lg:col-span-2 glass rounded-3xl p-8 shadow-sm">
                    <h3 class="text-xl font-bold mb-4">Latest Opportunities</h3>
                    <c:choose>
                        <c:when test="${not empty availableJobs}">
                            <div class="space-y-4">
                                <c:forEach items="${availableJobs}" var="job">
                                    <div class="p-4 bg-white/50 border border-slate-100 rounded-2xl hover:bg-white transition">
                                        <h4 class="font-bold text-lg">${job.title}</h4>
                                        <p class="text-sm text-indigo-600 font-medium">${job.department}</p>
                                        <a href="JobServlet?action=viewDetails&jobId=${job.jobID}" class="text-xs font-bold text-slate-400 mt-2 block">View Details →</a>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="border-2 border-dashed rounded-2xl p-10 text-center">
                                <p class="text-slate-500">No Available Jobs</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <div class="space-y-6">
                    <div class="glass rounded-3xl p-6 shadow-sm">
                        <h3 class="font-bold mb-4">Application Status</h3>
                        <c:choose>
                            <c:when test="${not empty myApplications}">
                                <c:forEach items="${myApplications}" var="app">
                                    <div class="mb-3 p-3 bg-white/50 rounded-xl flex justify-between items-center">
                                        <p class="text-sm font-bold text-slate-700">${app.jobTitle}</p>
                                        <span class="text-[10px] font-bold px-2 py-1 rounded-full ${app.status == 'Approved' ? 'bg-emerald-100 text-emerald-700' : 'bg-amber-100 text-amber-700'}">${app.status}</span>
                                    </div>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <p class="text-sm text-slate-500">No active applications found.</p>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="bg-indigo-900 text-white rounded-3xl p-6 shadow-xl">
                        <h3 class="font-bold">Need Help?</h3>
                        <a href="StudentServlet?action=viewReports" class="block bg-white text-indigo-900 text-center py-3 rounded-xl mt-4 font-bold hover:bg-indigo-50 transition">Open Report Centre</a>
                    </div>
                </div>
            </div>
        </main>

        <footer class="w-full py-6 text-center text-slate-500 text-sm border-t border-slate-200 mt-10">
            &copy; 2026 Earnify Campus Employment. All rights reserved.
        </footer>
    </body>
</html>