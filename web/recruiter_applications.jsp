<%-- 
    Document   : recruiter_applications
    Created on : 8 Jun 2026, 11:27:03 am
    Author     : user
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Applications Management | Earnify</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
</head>
<body class="bg-slate-50 text-slate-800 min-h-screen">
    
    <jsp:include page="header.jsp" />

    <div class="container mx-auto p-6 max-w-5xl">
        
        <div class="mb-6">
            <h1 class="text-2xl font-black text-slate-900">Application Management</h1>
            <p class="text-slate-500 mt-1">Review and manage student applications for your posted jobs.</p>
        </div>

        <div class="bg-white rounded-xl shadow-sm border border-slate-200 overflow-hidden">
            <div class="overflow-x-auto">
                <table class="w-full text-left border-collapse">
                    <thead>
                        <tr class="bg-slate-50 border-b border-slate-200 text-xs font-bold text-slate-500 uppercase tracking-wider">
                            <th class="px-6 py-4">Student Name</th>
                            <th class="px-6 py-4">Email</th>
                            <th class="px-6 py-4">Apply Date</th>
                            <th class="px-6 py-4 text-center">Status</th>
                            <th class="px-6 py-4 text-center">Action</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-slate-100 text-sm">
                        <c:choose>
                            <c:when test="${not empty listApplications}">
                                <c:forEach var="app" items="${listApplications}">
                                    <tr class="hover:bg-slate-50 transition">
                                        <td class="px-6 py-4 font-semibold text-slate-900">${app.studentName}</td>
                                        <td class="px-6 py-4 text-slate-600">${app.studentEmail}</td>
                                        <td class="px-6 py-4 text-slate-600">${app.applyDate}</td>
                                        <td class="px-6 py-4 text-center">
                                            <span class="px-3 py-1 rounded-full text-xs font-bold uppercase border
                                                  ${app.status == 'ACCEPTED' ? 'bg-green-100 text-green-700 border-green-200' : 
                                                    app.status == 'REJECTED' ? 'bg-red-100 text-red-700 border-red-200' : 
                                                    'bg-amber-100 text-amber-700 border-amber-200'}">
                                                ${app.status}
                                            </span>
                                        </td>
                                        <td class="px-6 py-4 text-center">
                                            <c:if test="${app.status == 'PENDING'}">
                                                <div class="flex justify-center gap-3">
                                                    <a href="ApplicationServlet?action=updateStatus&id=${app.applicationID}&status=ACCEPTED" 
                                                       class="text-green-600 hover:text-green-800 font-bold text-xs transition">Accept</a>
                                                    <a href="ApplicationServlet?action=updateStatus&id=${app.applicationID}&status=REJECTED" 
                                                       class="text-red-600 hover:text-red-800 font-bold text-xs transition">Reject</a>
                                                </div>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="5" class="p-10 text-center text-slate-400">
                                        <i class="fa-solid fa-inbox text-3xl mb-2"></i>
                                        <p>No applications received at this moment.</p>
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="mt-8">
            <a href="RecruiterServlet?action=dashboard" class="inline-flex items-center text-indigo-600 font-bold hover:text-indigo-800 transition">
                <i class="fa-solid fa-arrow-left mr-2"></i> Back to Dashboard
            </a>
        </div>
    </div>
</body>
</html>