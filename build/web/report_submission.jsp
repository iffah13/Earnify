<%-- 
    Document   : report_submission
    Created on : 26 May 2026, 1:18:24 am
    Author     : user
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    com.earnify.model.User currentUser = (com.earnify.model.User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    if ("Admin".equals(currentUser.getRole())) {
        response.sendRedirect("AdminServlet?action=listReports");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Support Center | Earnify</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
</head>
<body class="bg-slate-50 text-slate-800 font-sans min-h-screen flex items-center justify-center p-6">

    <div class="bg-white w-full max-w-lg rounded-2xl shadow-sm border border-slate-200 overflow-hidden">
        <%-- Header --%>
        <div class="bg-indigo-900 p-8 text-white">
            <h2 class="text-2xl font-black mb-2 flex items-center gap-3">
                <i class="fa-solid fa-headset text-indigo-400"></i>
                <c:choose>
                    <c:when test="${currentUser.role == 'Recruiter'}">Recruiter Support</c:when>
                    <c:otherwise>System Report</c:otherwise>
                </c:choose>
            </h2>
            <p class="text-indigo-200 text-sm font-medium">
                We're here to help. Please provide the details below for your request.
            </p>
        </div>

        <%-- Form --%>
        <form id="reportForm" action="${currentUser.role == 'Recruiter' ? 'RecruiterServlet' : 'StudentServlet'}" method="POST" onsubmit="return validateForm(event)" class="p-8 space-y-6">
            <input type="hidden" name="action" value="submitReport">
            <input type="hidden" name="userId" value="${currentUser.userID}">
            
            <div>
                <label class="block text-[10px] font-black text-slate-400 uppercase tracking-widest mb-2">Reporter Name</label>
                <input type="text" value="${currentUser.name}" readonly
                       class="w-full px-4 py-3 bg-slate-50 border border-slate-200 rounded-xl text-sm font-semibold text-slate-600 cursor-not-allowed">
            </div>

            <div>
                <label class="block text-[10px] font-black text-slate-400 uppercase tracking-widest mb-2">Issue Category</label>
                <select name="category" id="category" class="w-full px-4 py-3 border border-slate-200 rounded-xl text-sm focus:border-indigo-500 focus:ring-2 focus:ring-indigo-100 outline-none transition appearance-none">
                    <option value="">-- Please select an option --</option>
                    <option value="Bug">System Bug / Error</option>
                    <option value="UI">User Interface Issue</option>
                    <c:if test="${currentUser.role == 'Recruiter'}">
                        <option value="Billing">Billing / Subscription</option>
                        <option value="Account">Account Management</option>
                    </c:if>
                    <option value="Resume">Document Upload Issue</option>
                    <option value="Suggestion">Improvement Suggestion</option>
                    <option value="Other">Other</option>
                </select>
            </div>

            <div>
                <label class="block text-[10px] font-black text-slate-400 uppercase tracking-widest mb-2">Description</label>
                <textarea name="description" id="description" rows="4" placeholder="Describe the issue in detail..." 
                          class="w-full px-4 py-3 border border-slate-200 rounded-xl text-sm focus:border-indigo-500 focus:ring-2 focus:ring-indigo-100 outline-none transition resize-none"></textarea>
            </div>

            <div class="flex items-center gap-3 pt-2">
                <a href="${currentUser.role == 'Recruiter' ? 'RecruiterServlet?action=manageJobs' : 'StudentServlet?action=viewDashboard'}" 
                   class="flex-1 text-center px-4 py-3 text-sm font-bold text-slate-500 hover:text-slate-800 transition">Cancel</a>
                
                <button type="submit" class="flex-[2] bg-indigo-600 hover:bg-indigo-700 text-white py-3 rounded-xl text-sm font-bold shadow-lg shadow-indigo-200 transition flex items-center justify-center gap-2">
                    <i class="fa-solid fa-paper-plane"></i> Submit Report
                </button>
            </div>
        </form>
    </div>

    <script>
        function validateForm(event) {
            let category = document.getElementById("category").value;
            let description = document.getElementById("description").value.trim();
            if (category === "" || description === "") {
                alert("Please fill in both the category and description fields.");
                event.preventDefault();
                return false;
            }
            return true;
        }
    </script>
</body>
</html>