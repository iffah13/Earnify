<%-- 
    Document   : recruiter_profile
    Created on : 8 Jun 2026, 8:07:06 pm
    Author     : user
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Recruiter Profile | Earnify</title>
        <script src="https://cdn.tailwindcss.com"></script>
    </head>
    <body class="bg-slate-50 text-slate-800 font-sans min-h-screen flex flex-col">

        <jsp:include page="header.jsp" />

        <main class="max-w-4xl mx-auto px-6 py-12 flex-1 w-full">
            <div class="mb-8">
                <h1 class="text-2xl font-black text-slate-900">Company Profile</h1>
            </div>

            <div class="bg-white rounded-2xl border border-slate-200 shadow-sm p-8">
                <%-- DIBUANG: enctype="multipart/form-data" supaya parameter boleh dibaca servlet --%>
                <form action="RecruiterServlet" method="POST" class="grid grid-cols-1 md:grid-cols-3 gap-10">

                    <input type="hidden" name="action" value="updateProfile">
                    <input type="hidden" name="id" value="${currentUser.userID}">

                    <div class="flex flex-col items-center space-y-4">
                        <div class="w-40 h-40 rounded-full bg-indigo-900 text-white flex items-center justify-center text-6xl font-black uppercase">
                            ${fn:substring(currentUser.companyName, 0, 1)}
                        </div>
                    </div>

                    <div class="md:col-span-2 space-y-6">
                        <div>
                            <label class="block text-xs font-bold text-slate-500 uppercase mb-2">Company Name</label>
                            <input type="text" name="companyName" value="${currentUser.companyName}" required 
                                   class="w-full bg-slate-50 border border-slate-200 rounded-xl px-4 py-3 text-sm">
                        </div>
                        <div>
                            <label class="block text-xs font-bold text-slate-500 uppercase mb-2">Company Email</label>
                            <input type="email" name="companyEmail" value="${currentUser.companyEmail}" required 
                                   class="w-full bg-slate-50 border border-slate-200 rounded-xl px-4 py-3 text-sm">
                        </div>
                        <button type="submit" class="bg-indigo-600 text-white font-bold text-sm px-8 py-3 rounded-xl hover:bg-indigo-700">
                            Save Changes
                        </button>
                    </div>
                </form>
            </div>
        </main>
        <script>
            const urlParams = new URLSearchParams(window.location.search);
            if (urlParams.get('updateStatus') === 'success')
                alert("✅ Profile updated successfully!");
            else if (urlParams.get('updateStatus') === 'error')
                alert("❌ Failed to update profile.");
        </script>
    </body>
</html>