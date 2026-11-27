<%-- 
    Document   : recruiter_post_job
    Created on : 5 Jun 2026, 2:05:52 pm
    Author     : user
--%>

<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Post New Job | Earnify</title>
        <script src="https://cdn.tailwindcss.com"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link rel="stylesheet"
          href="https://unpkg.com/leaflet/dist/leaflet.css"/>

    <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
    </head>
    <body class="bg-slate-50 min-h-screen">

        <nav class="bg-white border-b border-slate-200 px-8 py-4 shadow-sm flex justify-between items-center">
            <span class="text-xl font-black tracking-wider text-indigo-600">EARNIFY</span>
            <a href="RecruiterServlet?action=manageJobs" class="text-sm font-semibold text-slate-600 hover:text-indigo-600 transition">
                <i class="fa-solid fa-arrow-left mr-2"></i> Back to Job Management
            </a>
        </nav>

        <div class="container mx-auto p-6 max-w-3xl">
            <form action="RecruiterServlet" method="POST" class="space-y-6">
                <input type="hidden" name="action" value="postJob">

                <h2 class="text-2xl font-bold text-slate-800">Post a new job</h2>

                <div class="bg-white p-8 rounded-2xl shadow-sm border border-slate-200">
                    <div class="space-y-4">
                        <div>
                            <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Job Title</label>
                            <input type="text" name="title" required class="w-full border p-2.5 rounded-lg border-slate-200 text-sm focus:ring-2 focus:ring-indigo-600">
                        </div>

                        <div class="grid grid-cols-2 gap-4">
                            <div>
                                <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Location</label>
                                <input type="text" name="location" placeholder="e.g. Rawang, Selangor" required class="w-full border p-2.5 rounded-lg border-slate-200 text-sm focus:ring-2 focus:ring-indigo-600">
                            </div>
                            <div>
                                <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Department</label>
                                <input type="text" name="department" required class="w-full border p-2.5 rounded-lg border-slate-200 text-sm focus:ring-2 focus:ring-indigo-600">
                            </div>
                        </div>

                        <div>
                            <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Salary</label>
                            <input type="text" name="salary" placeholder="Contoh: 2000 - 3000" class="w-full border p-2.5 rounded-lg border-slate-200 text-sm focus:ring-2 focus:ring-indigo-600">
                        </div>

                        <div>
                            <label class="block text-xs font-semibold text-slate-600 uppercase mb-1">Description</label>
                            <textarea name="description" rows="4" required class="w-full border p-2.5 rounded-lg border-slate-200 text-sm focus:ring-2 focus:ring-indigo-600"></textarea>
                        </div>
                        <div class="mb-4">
                         
                            <input type="hidden"
                                   id="latitude"
                                   name="latitude">

                            <input type="hidden"
                                   id="longitude"
                                   name="longitude">

                            
                        </div>
                    </div>
                </div>

                <button type="submit" class="w-full bg-indigo-600 text-white font-semibold py-3 rounded-xl hover:bg-indigo-700 transition shadow-md">
                    Publish Job Posting
                </button>
            </form>
        </div>
    </body>
</html>