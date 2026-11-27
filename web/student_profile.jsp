<%-- 
    Document   : student_profile
    Created on : 28 May 2026, 12:26:45 am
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
    <title>Earnify - User Profile</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body class="bg-slate-50 text-slate-800 font-sans min-h-screen flex flex-col">

    <jsp:include page="header.jsp" />

    <main class="max-w-4xl mx-auto px-6 py-12 flex-1 w-full">
        <div class="bg-white rounded-2xl border border-slate-200 shadow-sm p-8 md:p-12">
            
            <form action="StudentServlet" method="POST" class="grid grid-cols-1 md:grid-cols-3 gap-8 items-start">
                <input type="hidden" name="action" value="updateProfile">
                <input type="hidden" name="id" value="${currentUser.userID}">
                
                <div class="flex flex-col items-center space-y-4">
                    <div class="w-40 h-40 rounded-full bg-indigo-600 text-white flex items-center justify-center shadow-md border-4 border-white overflow-hidden text-5xl font-bold">
                        ${fn:substring(currentUser.name, 0, 1)}
                    </div>
                    <button type="button" class="text-xs font-semibold text-indigo-600 border border-indigo-200 hover:bg-indigo-50 px-4 py-2 rounded-lg transition">
                        Change Photo
                    </button>
                </div>

                <div class="md:col-span-2 space-y-5">
                    <div class="flex flex-col md:flex-row md:items-center gap-2">
                        <label class="w-24 text-sm font-semibold text-slate-700">Full Name</label>
                        <input type="text" name="name" value="${currentUser.name}" required class="flex-1 bg-slate-50 border border-slate-200 rounded-lg px-4 py-2 text-sm focus:border-indigo-500 focus:outline-none transition">
                    </div>

                    <div class="flex flex-col md:flex-row md:items-center gap-2">
                        <label class="w-24 text-sm font-semibold text-slate-700">Email</label>
                        <input type="email" name="email" value="${currentUser.email}" required class="flex-1 bg-slate-50 border border-slate-200 rounded-lg px-4 py-2 text-sm focus:border-indigo-500 focus:outline-none transition">
                    </div>

                    <div class="flex flex-col md:flex-row md:items-center gap-2">
                        <label class="w-24 text-sm font-semibold text-slate-700">Phone</label>
                        <input type="tel" name="phone" value="${currentUser.phone}" required class="flex-1 bg-slate-50 border border-slate-200 rounded-lg px-4 py-2 text-sm focus:border-indigo-500 focus:outline-none transition">
                    </div>

                    <div class="flex flex-col md:flex-row md:items-center gap-2">
                        <label class="w-24 text-sm font-semibold text-slate-700">Address</label>
                        <input type="text" name="address" value="${currentUser.address}" class="flex-1 bg-slate-50 border border-slate-200 rounded-lg px-4 py-2 text-sm focus:border-indigo-500 focus:outline-none transition">
                    </div>

                    <div class="flex flex-col md:flex-row md:items-center gap-2">
                        <label class="w-24 text-sm font-semibold text-slate-700">Skills</label>
                        <input type="text" name="skills" value="${currentUser.skills}" placeholder="e.g., Java, Excel" class="flex-1 bg-slate-50 border border-slate-200 rounded-lg px-4 py-2 text-sm focus:border-indigo-500 focus:outline-none transition">
                    </div>

                    <div class="pt-6 flex items-center gap-4 justify-start md:pl-26">
                        <button type="submit" 
                            class="bg-indigo-600 hover:bg-indigo-700 text-white font-bold text-sm px-6 py-2.5 rounded-lg transition shadow-md">
                            Save Changes
                        </button>
                        <a href="StudentServlet?action=deleteAccount&id=${currentUser.userID}" 
                           onclick="return confirm('Adakah anda pasti untuk memadam akaun ini secara kekal?')" 
                           class="text-rose-600 hover:bg-rose-50 font-semibold text-sm px-6 py-2.5 rounded-lg transition">
                           Delete Account
                        </a>
                    </div>
                </div>
            </form>
        </div>
    </main>

    <footer class="bg-white border-t border-slate-200 py-4 text-center text-xs text-slate-400 mt-12">
        <p>&copy; 2026 Earnify System - Student Profile Module.</p>
    </footer>

    <script>
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('updateStatus') === 'success') alert("✅ Profil dikemas kini!");
        else if (urlParams.get('updateStatus') === 'error') alert("❌ Gagal mengemas kini.");
    </script>
</body>
</html>