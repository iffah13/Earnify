<%-- 
    Document   : my_applications
    Created on : 28 May 2026, 12:05:57 am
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
        <title>Earnify - My Applications</title>
        <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
    </head>
    <body class="bg-slate-50 text-slate-800 font-sans min-h-screen flex flex-col">

        <jsp:include page="header.jsp" />

        <main class="max-w-5xl mx-auto px-6 py-10 flex-1 w-full space-y-6">
            <div class="flex justify-start">
                <a href="StudentServlet?action=viewDashboard" class="inline-flex items-center gap-2 text-xs font-bold uppercase tracking-wider text-slate-500 hover:text-slate-800 bg-white border border-slate-200 px-3 py-2 rounded-lg shadow-sm transition">
                    <i class="fa-solid fa-chevron-left"></i> Back to Home
                </a>
            </div>

            <h1 class="text-2xl font-black text-slate-900 tracking-tight">My Applications</h1>

            <div class="bg-white rounded-xl border border-slate-200 shadow-sm overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="w-full text-left border-collapse">
                        <thead>
                            <tr class="bg-slate-50 border-b border-slate-200 text-xs font-bold text-slate-500 uppercase tracking-wider">
                                <th class="px-6 py-4">Job Title</th>
                                <th class="px-6 py-4">Application Date</th>
                                <th class="px-6 py-4 text-center">Status</th>
                                <th class="px-6 py-4 text-center">Action</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 text-sm text-slate-700">
                            <c:choose>
                                <c:when test="${not empty myApplications}">
                                    <c:forEach items="${myApplications}" var="app">
                                        <tr class="hover:bg-slate-50/80 transition">
                                            <td class="px-6 py-4 font-semibold text-slate-900">${app.jobTitle}</td>
                                            <td class="px-6 py-4 text-slate-600">${app.applyDate}</td>
                                            <td class="px-6 py-4 text-center">
                                                <span class="inline-block px-3 py-1 text-sm font-semibold uppercase border shadow-sm rounded-md 
                                                      ${(app.status eq 'ACCEPTED') ? 'bg-green-100 text-green-800 border-green-200' : 
                                                        (app.status eq 'REJECTED' ? 'bg-red-100 text-red-800 border-red-200' : 
                                                        'bg-amber-100 text-amber-800 border-amber-200')}">
                                                    ${app.status}
                                                </span>
                                            </td>
                                            <td class="px-6 py-4 text-center">
                                                <a href="JobServlet?action=viewDetails&jobId=${app.jobID}" 
                                                   class="text-xs border border-slate-200 hover:bg-indigo-50 hover:text-indigo-600 text-slate-700 font-semibold px-3 py-1.5 rounded-md transition">
                                                    View Job
                                                </a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="4" class="px-6 py-16 text-center text-slate-400">
                                            <div class="flex flex-col items-center justify-center space-y-3">
                                                <i class="fa-solid fa-folder-open text-4xl text-slate-300"></i>
                                                <p class="text-sm font-medium">You haven't applied for any jobs yet.</p>
                                                <a href="JobServlet?action=listAll" class="text-xs bg-indigo-600 text-white font-bold px-4 py-2 rounded-lg shadow-sm hover:bg-indigo-700 transition">Browse Jobs</a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>

                <div class="bg-white px-6 py-4 border-t border-slate-200 text-xs font-medium text-slate-400">
                    <c:choose>
                        <c:when test="${not empty myApplications}">
                            Showing <c:out value="${fn:length(myApplications)}" /> of <c:out value="${fn:length(myApplications)}" /> application(s)
                        </c:when>
                        <c:otherwise>
                            Showing 0 applications
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </main>

        <footer class="bg-white border-t border-slate-200 py-4 text-center text-xs text-slate-400 mt-12">
            <p>&copy; 2026 Earnify System - Student Module Platform.</p>
        </footer>

    </body>
</html>