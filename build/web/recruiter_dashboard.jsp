<%-- 
    Document   : recruiter_dashboard
    Created on : 5 Jun 2026, 1:08:13 pm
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
    <title>Earnify - Recruiter Dashboard</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
</head>
<body class="bg-slate-50 text-slate-800 font-sans min-h-screen flex flex-col">

    <jsp:include page="header.jsp" />
    
    <main class="max-w-6xl mx-auto px-6 py-10 flex-1 w-full space-y-8">
        
        <%-- Welcome Section --%>
        <div class="space-y-1">
            <h1 class="text-3xl font-black text-slate-900 tracking-tight">Welcome back, ${currentUser.name}!</h1>
            <p class="text-slate-500">Here is the summary of your job postings and candidate status.</p>
        </div>

        <%-- Stats Cards --%>
        <div class="grid grid-cols-1 md:grid-cols-4 gap-6">
            <div class="bg-white border border-slate-200 rounded-xl p-6 shadow-sm">
                <p class="text-xs font-bold text-slate-400 uppercase tracking-wider">Active Jobs</p>
                <p class="text-3xl font-black mt-2 text-slate-900">${activeJobsCount}</p>
            </div>
            <div class="bg-white border border-slate-200 rounded-xl p-6 shadow-sm">
                <p class="text-xs font-bold text-slate-400 uppercase tracking-wider">Total Applications</p>
                <p class="text-3xl font-black mt-2 text-slate-900">${totalApplications}</p>
            </div>
            <div class="bg-white border border-slate-200 rounded-xl p-6 shadow-sm border-amber-100">
                <p class="text-xs font-bold text-amber-600 uppercase tracking-wider">Pending Review</p>
                <p class="text-3xl font-black mt-2 text-amber-600">${pendingCount}</p>
            </div>
            <div class="bg-white border border-slate-200 rounded-xl p-6 shadow-sm border-indigo-100">
                <p class="text-xs font-bold text-indigo-600 uppercase tracking-wider">System Reports</p>
                <p class="text-3xl font-black mt-2 text-indigo-600">${reportCount}</p>
            </div>
        </div>

        <%-- Recent Applications Table --%>
        <div class="bg-white rounded-xl border border-slate-200 shadow-sm overflow-hidden">
            <div class="px-6 py-5 border-b border-slate-100 flex justify-between items-center">
                <h2 class="font-bold text-slate-900">Recent Applications</h2>
                <a href="ApplicationServlet?action=list" class="text-xs font-bold text-indigo-600 hover:text-indigo-800 uppercase tracking-wide">View All</a>
            </div>
            <div class="overflow-x-auto">
                <table class="w-full text-left">
                    <thead class="bg-slate-50 text-xs text-slate-500 uppercase">
                        <tr>
                            <th class="px-6 py-4">Candidate</th>
                            <th class="px-6 py-4">Job Title</th>
                            <th class="px-6 py-4 text-center">Status</th>
                        </tr>
                    </thead>
                    <tbody class="text-sm divide-y divide-slate-100">
                        <c:choose>
                            <c:when test="${not empty recentApplications}">
                                <c:forEach items="${recentApplications}" var="app">
                                    <tr class="hover:bg-slate-50 transition">
                                        <td class="px-6 py-4 font-semibold text-slate-900">${app.candidateName}</td>
                                        <td class="px-6 py-4 text-slate-600">${app.jobTitle}</td>
                                        <td class="px-6 py-4 text-center">
                                            <span class="px-3 py-1 rounded-full text-xs font-bold uppercase border
                                                  ${app.status == 'Pending' ? 'bg-amber-100 text-amber-800 border-amber-200' : 'bg-emerald-100 text-emerald-800 border-emerald-200'}">
                                                ${app.status}
                                            </span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="3" class="px-6 py-10 text-center text-slate-400">No recent applications found.</td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </main>

</body>
</html>