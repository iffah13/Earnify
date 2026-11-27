<%-- 
    Document   : login
    Created on : 26 May 2026, 5:14:10 pm
    Author     : user
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Earnify - Authentication Portal</title>
        <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>
    <body class="bg-slate-100 min-h-screen flex items-center justify-center p-6 font-sans">

        <div class="w-full max-w-md bg-white rounded-2xl shadow-xl border border-slate-200 overflow-hidden">

            <div class="bg-indigo-950 p-6 text-center text-white">
                <div class="flex items-center justify-center gap-2 text-2xl font-bold tracking-wider text-amber-400 mb-1">
                    <i class="fa-solid fa-briefcase"></i> EARNIFY
                </div>
                <p class="text-indigo-200 text-xs">Student Employment & Feedback Management System</p>
            </div>

            <c:if test="${param.error != null}">
                <div class="bg-rose-50 border-l-4 border-rose-500 p-3 m-4 rounded text-xs text-rose-700 flex items-center gap-2">
                    <i class="fa-solid fa-circle-exclamation"></i> <span>Invalid Email or Password!</span>
                </div>
            </c:if>
            <c:if test="${param.status == 'registered'}">
                <div class="bg-emerald-50 border-l-4 border-emerald-500 p-3 m-4 rounded text-xs text-emerald-700 flex items-center gap-2">
                    <i class="fa-solid fa-circle-check"></i> <span>Registration successful! Please log in.</span>
                </div>
            </c:if>

            <div class="flex border-b border-slate-100 bg-slate-50">
                <button onclick="switchTab('login')" id="loginTabBtn" class="w-1/2 py-3 text-sm font-semibold border-b-2 border-indigo-600 text-indigo-600 transition">Log In</button>
                <button onclick="switchTab('signup')" id="signupTabBtn" class="w-1/2 py-3 text-sm font-semibold border-b-2 border-transparent text-slate-400 hover:text-slate-600 transition">Sign Up</button>
            </div>

            <%-- FORM LOG IN --%>
            <form id="loginForm" action="<%=request.getContextPath()%>/AuthServlet" method="POST" class="p-6 space-y-4">
                <input type="hidden" name="action" value="login">

                <div>
                    <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Email Address</label>
                    <div class="relative">
                        <i class="fa-solid fa-envelope absolute left-3 top-3 text-slate-400 text-sm"></i>
                        <input type="email" name="email" required placeholder="name@mail.com" class="w-full pl-9 pr-4 py-2 border border-slate-200 rounded-lg text-sm focus:outline-indigo-600 shadow-sm">
                    </div>
                </div>

                <div>
                    <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Password</label>
                    <div class="relative">
                        <i class="fa-solid fa-lock absolute left-3 top-3 text-slate-400 text-sm"></i>
                        <input type="password" name="password" required placeholder="••••••••" class="w-full pl-9 pr-4 py-2 border border-slate-200 rounded-lg text-sm focus:outline-indigo-600 shadow-sm">
                    </div>
                </div>

                <button type="submit" class="w-full bg-indigo-600 hover:bg-indigo-700 text-white font-semibold py-2 rounded-lg shadow transition text-sm cursor-pointer">
                    Sign In <i class="fa-solid fa-right-to-bracket text-xs ml-1"></i>
                </button>
            </form>

            <%-- FORM SIGN UP --%>
            <form id="signupForm" action="AuthServlet" method="POST" class="p-6 space-y-4 hidden">
                <input type="hidden" name="action" value="signup">

                <div>
                    <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Full Name</label>
                    <input type="text" name="name" required placeholder="YOUR NAME" class="w-full px-3 py-2 border border-slate-200 rounded-lg text-sm focus:outline-indigo-600">
                </div>

                <div>
                    <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Email Address</label>
                    <input type="email" name="email" required placeholder="email@mail.com" class="w-full px-3 py-2 border border-slate-200 rounded-lg text-sm focus:outline-indigo-600">
                </div>

                <div>
                    <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">User Role</label>
                    <select name="role" id="roleSelect" onchange="toggleCompanyField()" required class="w-full px-3 py-2 border border-slate-200 rounded-lg text-sm focus:outline-indigo-600 bg-white">
                        <option value="Student">Student</option>
                        <option value="Recruiter">Recruiter</option>
                    </select>
                </div>

                <div id="companyField" class="hidden">
                    <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Company Name</label>
                    <input type="text" name="companyName" placeholder="Example: Earnify Sdn Bhd" class="w-full px-3 py-2 border border-slate-200 rounded-lg text-sm focus:outline-indigo-600">
                </div>

                <div id="companyEmailField" class="hidden">
                    <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Company Email</label>
                    <input type="email" name="companyEmail" placeholder="hr@company.com" class="w-full px-3 py-2 border border-slate-200 rounded-lg text-sm focus:outline-indigo-600">
                </div>

                <div>
                    <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">New Password</label>
                    <input type="password" name="password" id="signupPassword" required placeholder="Minimum 4 characters" class="w-full px-3 py-2 border border-slate-200 rounded-lg text-sm focus:outline-indigo-600">
                </div>

                <button type="submit" onclick="return validateSignUp()" class="w-full bg-emerald-600 hover:bg-emerald-700 text-white font-semibold py-2 rounded-lg shadow transition text-sm cursor-pointer">
                    Create Account <i class="fa-solid fa-user-plus text-xs ml-1"></i>
                </button>
            </form>
        </div>

        <script>
            function switchTab(type) {
                const loginForm = document.getElementById('loginForm');
                const signupForm = document.getElementById('signupForm');
                const loginTabBtn = document.getElementById('loginTabBtn');
                const signupTabBtn = document.getElementById('signupTabBtn');

                if (type === 'login') {
                    loginForm.classList.remove('hidden');
                    signupForm.classList.add('hidden');
                    loginTabBtn.className = "w-1/2 py-3 text-sm font-semibold border-b-2 border-indigo-600 text-indigo-600 transition";
                    signupTabBtn.className = "w-1/2 py-3 text-sm font-semibold border-b-2 border-transparent text-slate-400 transition";
                } else {
                    signupForm.classList.remove('hidden');
                    loginForm.classList.add('hidden');
                    signupTabBtn.className = "w-1/2 py-3 text-sm font-semibold border-b-2 border-emerald-600 text-emerald-600 transition";
                    loginTabBtn.className = "w-1/2 py-3 text-sm font-semibold border-b-2 border-transparent text-slate-400 transition";
                }
            }

            function toggleCompanyField() {
                const role = document.getElementById('roleSelect').value;
                const companyField = document.getElementById('companyField');
                const companyEmailField = document.getElementById('companyEmailField');

                if (role === 'Recruiter') {
                    companyField.classList.remove('hidden');
                    companyEmailField.classList.remove('hidden');
                } else {
                    companyField.classList.add('hidden');
                    companyEmailField.classList.add('hidden');
                }
            }

            function validateSignUp() {
                const pwd = document.getElementById('signupPassword').value;
                if (pwd.length < 4) {
                    alert("Password must be at least 4 characters long!");
                    return false;
                }
                return true;
            }
        </script>
    </body>
</html>