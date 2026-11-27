<%-- 
    Document    : my_reports
    Description : Paparan laporan untuk Pelajar, Perekrut, dan Admin
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Earnify - Reports Management</title>
        <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
    </head>
    <body class="bg-slate-50 text-slate-800 font-sans min-h-screen flex flex-col">

        <jsp:include page="header.jsp" />

        <main class="max-w-5xl mx-auto px-6 py-10 flex-1 w-full space-y-6">

            <div class="flex justify-between items-center">
                <h1 class="text-2xl font-black text-slate-900 tracking-tight">
                    <c:choose>
                        <c:when test="${currentUser.role == 'Admin'}">Manage System Reports</c:when>
                        <c:otherwise>My Reports</c:otherwise>
                    </c:choose>
                </h1>
                
                <c:if test="${currentUser.role != 'Admin'}">
                    <a href="report_submission.jsp" class="bg-indigo-600 hover:bg-indigo-700 text-white font-bold text-sm px-4 py-2.5 rounded-lg transition shadow-sm flex items-center gap-2">
                        <i class="fa-solid fa-plus"></i> Create Report
                    </a>
                </c:if>
            </div>

            <div class="bg-white rounded-xl border border-slate-200 shadow-sm overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="w-full text-left border-collapse">
                        <thead>
                            <tr class="bg-slate-50 border-b border-slate-200 text-xs font-bold text-slate-500 uppercase tracking-wider">
                                <th class="px-6 py-4">Category</th>
                                <th class="px-6 py-4">Description</th>
                                <th class="px-6 py-4">Status</th>
                                <th class="px-6 py-4 text-center">Action</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100 text-sm text-slate-700">
                            <c:choose>
                                <c:when test="${not empty allReports or not empty myReports}">
                                    <c:forEach items="${not empty allReports ? allReports : myReports}" var="report">
                                        <tr class="hover:bg-slate-50/80 transition">
                                            <td class="px-6 py-4 font-semibold text-slate-900">${report.category}</td>
                                            <td class="px-6 py-4 text-slate-600 max-w-xs truncate">${report.description}</td>
                                            <td class="px-6 py-4">
                                                <span class="px-3 py-1 text-xs font-bold uppercase border shadow-sm rounded-full 
                                                      ${report.status == 'APPROVED' || report.status == 'RESOLVED' ? 'bg-emerald-100 text-emerald-800 border-emerald-200' : 
                                                        report.status == 'IN PROGRESS' ? 'bg-blue-100 text-blue-800 border-blue-200' : 'bg-amber-100 text-amber-800 border-amber-200'}">
                                                    ${report.status}
                                                </span>
                                            </td>
                                            <td class="px-6 py-4">
                                                <div class="flex justify-center gap-2">
                                                    <c:choose>
                                                        <c:when test="${currentUser.role == 'Admin'}">
                                                            <form action="AdminServlet?action=updateReport&id=${report.reportID}" method="post" class="flex items-center gap-2">
                                                                <select name="status" class="text-xs border rounded p-1">
                                                                    <option value="PENDING" ${report.status == 'PENDING' ? 'selected' : ''}>Pending</option>
                                                                    <option value="IN PROGRESS" ${report.status == 'IN PROGRESS' ? 'selected' : ''}>In Progress</option>
                                                                    <option value="RESOLVED" ${report.status == 'RESOLVED' ? 'selected' : ''}>Resolved</option>
                                                                </select>
                                                                <button type="submit" class="bg-indigo-600 text-white px-3 py-1 rounded text-xs font-bold hover:bg-indigo-700">Save</button>
                                                            </form>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <a href="StudentServlet?action=viewReportDetails&id=${report.reportID}" class="px-3 py-1 bg-slate-100 text-slate-700 rounded-lg text-xs font-bold hover:bg-slate-200">View</a>
                                                            <a href="StudentServlet?action=deleteReport&id=${report.reportID}" onclick="return confirm('Are you sure?');" class="px-3 py-1 bg-red-50 text-red-700 rounded-lg text-xs font-bold hover:bg-red-100">Delete</a>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr><td colspan="4" class="px-6 py-12 text-center text-slate-400">No reports found.</td></tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </main>
    </body>
</html>