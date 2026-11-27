<%-- 
    Document    : header.jsp
    Description : Navigasi dinamik untuk Pelajar, Recruiter, dan Admin
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<nav class="sticky top-0 z-50">
    <div class="backdrop-blur-xl bg-white/70 border-b border-white/40 shadow-sm">
        <div class="max-w-7xl mx-auto px-6 lg:px-8 py-4 flex justify-between items-center">
            
            <div class="flex items-center gap-10">
                <a href="#" class="flex items-center gap-3">
                    <div class="w-11 h-11 rounded-2xl bg-gradient-to-r from-indigo-600 to-purple-600 flex items-center justify-center shadow-lg">
                        <i class="fa-solid fa-briefcase text-white"></i>
                    </div>
                    <div>
                        <h1 class="font-black text-xl tracking-wide text-slate-900">EARNIFY</h1>
                        <p class="text-[10px] uppercase tracking-widest text-slate-500">Campus Employment</p>
                    </div>
                </a>

                <div class="hidden lg:flex items-center gap-2">
                    <c:choose>
                        <%-- MENU PELAJAR --%>
                        <c:when test="${currentUser.role == 'Student'}">
                            <a href="StudentServlet?action=viewDashboard" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Home</a>
                            <a href="StudentServlet?action=listJobs" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Jobs</a>
                            <a href="StudentServlet?action=viewApplications" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Applications</a>
                            <a href="StudentServlet?action=viewReports" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Reports</a>
                            <a href="StudentServlet?action=viewProfile" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Profile</a>
                        </c:when>

                        <%-- MENU ADMIN --%>
                        <c:when test="${currentUser.role == 'Admin'}">
                            <a href="AdminServlet?action=dashboard" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Home</a>
                            <a href="AdminServlet?action=listJobs" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Jobs</a>
                            <a href="AdminServlet?action=listReports" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Reports</a>
                        </c:when>

                        <%-- MENU RECRUITER --%>
                        <c:otherwise>
                            <a href="RecruiterServlet?action=dashboard" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Home</a>
                            <a href="RecruiterServlet?action=manageJobs" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Jobs</a>
                            <a href="ApplicationServlet?action=list" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Applications</a>
                            <a href="StudentServlet?action=viewReports" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Reports</a>
                            <a href="RecruiterServlet?action=viewProfile" class="px-4 py-2 rounded-xl text-sm font-semibold text-slate-600 hover:bg-indigo-50 hover:text-indigo-600 transition">Profile</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <div class="flex items-center gap-4">
                <button class="relative w-11 h-11 rounded-2xl bg-white shadow-sm hover:shadow-md transition flex items-center justify-center">
                    <i class="fa-regular fa-bell text-slate-500"></i>
                    <span class="absolute top-3 right-3 w-2 h-2 bg-rose-500 rounded-full"></span>
                </button>

                <div class="flex items-center gap-3 bg-white rounded-2xl px-3 py-2 shadow-sm border border-slate-100">
                    <div class="w-10 h-10 rounded-full bg-gradient-to-r from-indigo-600 to-purple-600 text-white flex items-center justify-center font-bold">
                        <c:choose>
                            <c:when test="${currentUser.role == 'Recruiter'}">${not empty currentUser.companyName ? fn:substring(currentUser.companyName,0,1) : 'C'}</c:when>
                            <c:when test="${not empty currentUser.name}">${fn:substring(currentUser.name,0,1)}</c:when>
                            <c:otherwise>U</c:otherwise>
                        </c:choose>
                    </div>
                    <div class="hidden md:block">
                        <p class="font-bold text-sm text-slate-800">
                            ${currentUser.role == 'Recruiter' ? currentUser.companyName : currentUser.name}
                        </p>
                        <p class="text-xs text-slate-500">${currentUser.role}</p>
                    </div>
                </div>

                <a href="AuthServlet?action=logout" class="bg-rose-50 hover:bg-rose-100 text-rose-600 px-4 py-3 rounded-2xl font-bold text-sm transition shadow-sm">
                    <i class="fa-solid fa-right-from-bracket"></i>
                </a>
            </div>
        </div>
    </div>
</nav>