<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <title>Admin - Urus Laporan</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css" type="text/css">
    </head>
    <body class="bg-slate-50 min-h-screen p-6">

        <div class="max-w-2xl mx-auto bg-white p-8 shadow-sm border border-slate-200 rounded-2xl">
            <div class="flex justify-between items-start border-b border-slate-100 pb-6 mb-6">
                <div>
                    <span class="text-xs font-bold text-indigo-600 uppercase tracking-widest">Support Ticket</span>
                    <h2 class="text-2xl font-black text-slate-900 mt-1">Laporan ID: #${reportDetails.reportID}</h2>
                </div>
                <a href="AdminServlet?action=listReports" class="text-slate-400 hover:text-indigo-600 transition">
                    <i class="fa-solid fa-xmark text-xl"></i>
                </a>
            </div>
            
            <div class="space-y-4 mb-8">
                <div class="bg-slate-50 p-4 rounded-lg">
                    <p class="text-[10px] font-bold text-slate-400 uppercase">Pelapor (Student ID)</p>
                    <p class="text-sm font-semibold text-slate-700">${reportDetails.studentID}</p>
                </div>
                <div>
                    <p class="text-[10px] font-bold text-slate-400 uppercase">Butiran Masalah</p>
                    <p class="text-sm text-slate-800 leading-relaxed mt-1 bg-white p-3 border border-slate-100 rounded-lg">${reportDetails.description}</p>
                </div>
            </div>

            <form action="AdminServlet" method="POST" class="space-y-5 border-t pt-6">
                <input type="hidden" name="action" value="updateReport">
                <input type="hidden" name="id" value="${reportDetails.reportID}">

                <div>
                    <label class="block text-[10px] font-bold text-slate-500 uppercase mb-2">Tukar Status</label>
                    <select name="status" class="w-full p-3 bg-slate-50 border border-slate-200 rounded-xl text-sm focus:ring-2 focus:ring-indigo-500 outline-none">
                        <option value="PENDING" ${reportDetails.status == 'PENDING' ? 'selected' : ''}>⏳ PENDING</option>
                        <option value="RESOLVED" ${reportDetails.status == 'RESOLVED' ? 'selected' : ''}>✅ RESOLVED</option>
                        <option value="REJECTED" ${reportDetails.status == 'REJECTED' ? 'selected' : ''}>❌ REJECTED</option>
                    </select>
                </div>

                <div>
                    <label class="block text-[10px] font-bold text-slate-500 uppercase mb-2">Komen Admin</label>
                    <textarea name="comment" rows="4" class="w-full p-3 border border-slate-200 rounded-xl text-sm focus:ring-2 focus:ring-indigo-500 outline-none resize-none" placeholder="Tulis komen untuk pelajar di sini...">${reportDetails.adminComment}</textarea>
                </div>

                <button type="submit" class="w-full bg-indigo-600 hover:bg-indigo-700 text-white font-bold py-3 rounded-xl transition flex items-center justify-center gap-2">
                    <i class="fa-solid fa-check"></i> Simpan Perubahan
                </button>
            </form>
        </div>
    </body>
</html>