<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Earnify - Admin Dashboard</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
    </head>
    <body class="bg-slate-100 min-h-screen font-sans">

        <jsp:include page="header.jsp"/>

        <main class="max-w-7xl mx-auto p-8">

            <h2 class="text-xl font-bold mb-6">System Overview</h2>
            <div class="grid grid-cols-3 gap-6 mb-10">
                <div class="bg-white shadow rounded-lg p-6 text-center">
                    <i class="fa-solid fa-users text-indigo-600 text-xl mb-2"></i>
                    <h3 class="text-sm text-slate-500">Total Users</h3>
                    <p class="text-2xl font-bold text-indigo-700">${userCount}</p>
                </div>
                <div class="bg-white shadow rounded-lg p-6 text-center">
                    <i class="fa-solid fa-briefcase text-indigo-600 text-xl mb-2"></i>
                    <h3 class="text-sm text-slate-500">Active Jobs</h3>
                    <p class="text-2xl font-bold text-indigo-700">${jobCount}</p>
                </div>
                <div class="bg-white shadow rounded-lg p-6 text-center">
                    <i class="fa-solid fa-flag text-indigo-600 text-xl mb-2"></i>
                    <h3 class="text-sm text-slate-500">Pending Reports</h3>
                    <p class="text-2xl font-bold text-indigo-700">${reportCount}</p>
                </div>
            </div>

            <h2 class="text-xl font-bold mb-6">Reports Management</h2>
            <c:choose>
                <c:when test="${not empty allReports}">
                    <div class="overflow-hidden rounded-xl shadow bg-white">
                        <table class="w-full text-sm">
                            <thead>
                                <tr class="bg-indigo-50 text-indigo-900">
                                    <th class="px-4 py-3 text-left">Report Title</th>
                                    <th class="px-4 py-3 text-left">Student</th>
                                    <th class="px-4 py-3 text-left">Status</th>
                                    <th class="px-4 py-3 text-left">Admin Comment</th>
                                    <th class="px-4 py-3 text-center">Action</th>
                                </tr>
                            </thead>
                            <c:forEach items="${allReports}" var="report">
                                <tr class="odd:bg-white even:bg-slate-50 hover:bg-indigo-50 transition border-b">
                                    <td class="px-4 py-3">${report.category}</td>
                                    <td class="px-4 py-3">${report.studentID}</td>
                                    <td class="px-4 py-3 font-semibold ${report.status == 'RESOLVED' ? 'text-emerald-600' : report.status == 'REJECTED' ? 'text-red-600' : 'text-amber-600'}">
                                        ${report.status}
                                    </td>
                                    <form action="AdminServlet" method="POST">
                                        <input type="hidden" name="action" value="updateReport">
                                        <input type="hidden" name="id" value="${report.reportID}">
                                        <td class="px-4 py-3">
                                            <input type="text" name="comment" value="${report.adminComment}" placeholder="Add comment..." class="w-full px-3 py-2 text-sm bg-white border border-slate-200 rounded-lg focus:ring focus:ring-indigo-300"/>
                                        </td>
                                        <td class="px-4 py-3 text-center">
                                            <div class="flex gap-2 justify-center">
                                                <button type="submit" name="status" value="RESOLVED" class="px-4 py-1 text-xs font-bold uppercase rounded-full bg-emerald-600 text-white hover:bg-emerald-700">Approve</button>
                                                <button type="submit" name="status" value="REJECTED" class="px-4 py-1 text-xs font-bold uppercase rounded-full bg-red-600 text-white hover:bg-red-700">Reject</button>
                                            </div>
                                        </td>
                                    </form>
                                </tr>
                            </c:forEach>
                        </table>
                    </div>
                </c:when>
                <c:otherwise>
                    <p class="text-slate-500">No reports submitted yet.</p>
                </c:otherwise>
            </c:choose>
        </main>

        <footer class="bg-white border-t border-slate-200 py-4 text-center text-xs text-slate-400 mt-12">
            <p>&copy; 2026 Earnify System - Admin Module.</p>
        </footer>
    </body>
</html>