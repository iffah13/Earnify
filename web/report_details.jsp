<%-- 
    Document   : report_details
    Created on : 29 May 2026, 7:08:33 pm
    Author     : user
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Report Details | Earnify</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
</head>
<body class="bg-slate-50 text-slate-800 font-sans min-h-screen flex flex-col">

    <nav class="bg-white border-b border-slate-200 px-8 py-4 shadow-sm flex justify-between items-center">
        <span class="text-xl font-black tracking-wider text-indigo-600">EARNIFY</span>
        <a href="${currentUser.role == 'Recruiter' ? 'RecruiterServlet?action=viewReports' : 'StudentServlet?action=viewReports'}"
           class="text-sm font-bold text-slate-600 hover:text-indigo-600 transition flex items-center gap-2">
            <i class="fa-solid fa-arrow-left"></i> Back to Reports
        </a>
    </nav>

    <main class="max-w-2xl mx-auto px-6 py-12 flex-1 w-full">
        <div class="bg-white rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
            <c:choose>
                <c:when test="${not empty reportDetails}">
                    <%-- Header Section --%>
                    <div class="px-8 py-6 border-b border-slate-100 flex justify-between items-center">
                        <div>
                            <span class="text-[10px] font-black text-indigo-600 uppercase tracking-widest">Report Reference</span>
                            <h1 class="text-xl font-black text-slate-900 mt-0.5">#${reportDetails.reportID}</h1>
                        </div>
                        <span class="px-4 py-1 rounded-full text-xs font-bold uppercase border
                            ${reportDetails.status == 'PENDING' ? 'bg-amber-50 text-amber-700 border-amber-200' : 'bg-emerald-50 text-emerald-700 border-emerald-200'}">
                            ${reportDetails.status}
                        </span>
                    </div>

                    <div class="p-8 space-y-8">
                        <%-- Admin Feedback (Jika ada) --%>
                        <c:if test="${not empty reportDetails.adminComment}">
                            <div class="bg-indigo-50 border border-indigo-100 rounded-xl p-5">
                                <p class="text-xs font-black text-indigo-600 uppercase mb-2 flex items-center gap-2">
                                    <i class="fa-solid fa-headset"></i> Admin Feedback
                                </p>
                                <p class="text-sm text-indigo-900 leading-relaxed">${reportDetails.adminComment}</p>
                            </div>
                        </c:if>

                        <%-- Info Grid --%>
                        <div class="grid grid-cols-2 gap-6">
                            <div>
                                <p class="text-[10px] font-bold text-slate-400 uppercase tracking-wider">Reporter</p>
                                <p class="font-bold text-slate-900 mt-1">${currentUser.name}</p>
                            </div>
                            <div>
                                <p class="text-[10px] font-bold text-slate-400 uppercase tracking-wider">Category</p>
                                <p class="font-bold text-slate-900 mt-1">${not empty reportDetails.category ? reportDetails.category : 'N/A'}</p>
                            </div>
                        </div>

                        <%-- Description --%>
                        <div>
                            <p class="text-[10px] font-bold text-slate-400 uppercase tracking-wider mb-2">Description</p>
                            <div class="bg-slate-50 border border-slate-200 rounded-xl p-5">
                                <p class="text-sm text-slate-600 leading-relaxed italic">"${reportDetails.description}"</p>
                            </div>
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="p-16 text-center text-slate-400">
                        <i class="fa-solid fa-circle-exclamation text-4xl mb-4"></i>
                        <p>Report details not found.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </main>

</body>
</html>