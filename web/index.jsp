<%-- 
    Document   : index
    Created on : 26 May 2026, 2:03:35 am
    Author     : user
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>

<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Earnify - Welcome</title>

        <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <style>
            body{
                background: linear-gradient(
                    -45deg,
                    #eef2ff,
                    #f8fafc,
                    #fdf4ff,
                    #fff7ed
                    );
                background-size: 400% 400%;
                animation: gradientMove 15s ease infinite;
            }

            @keyframes gradientMove{
                0%{
                    background-position:0% 50%;
                }
                50%{
                    background-position:100% 50%;
                }
                100%{
                    background-position:0% 50%;
                }
            }

            .blob{
                filter: blur(90px);
                opacity: .5;
            }

            .floating{
                animation: float 5s ease-in-out infinite;
            }

            @keyframes float{
                0%,100%{
                    transform: translateY(0px);
                }
                50%{
                    transform: translateY(-12px);
                }
            }
        </style>

    </head>

    <body class="text-slate-800 font-sans min-h-screen flex flex-col relative overflow-x-hidden">

        <!-- Decorative Background -->
        <div class="absolute top-0 left-0 w-96 h-96 bg-indigo-300 rounded-full blob -translate-x-1/2 -translate-y-1/2"></div>
        <div class="absolute top-1/3 right-0 w-96 h-96 bg-purple-200 rounded-full blob translate-x-1/3"></div>
        <div class="absolute bottom-0 left-1/2 w-96 h-96 bg-amber-200 rounded-full blob"></div>

        <!-- Navbar -->
        <header class="relative z-20 px-6 lg:px-12 py-5">
            <div class="max-w-7xl mx-auto flex justify-between items-center">

                <div class="flex items-center gap-3">
                    <div class="bg-gradient-to-r from-indigo-600 to-purple-600 text-white p-3 rounded-xl shadow-lg">
                        <i class="fa-solid fa-briefcase"></i>
                    </div>

                    <div>
                        <h1 class="font-black text-xl tracking-wide">
                            EARNIFY
                        </h1>
                        <p class="text-xs text-slate-500">
                            UMT Campus Employment Platform
                        </p>
                    </div>
                </div>

                <span class="hidden md:block text-xs font-semibold px-4 py-2 bg-white/80 backdrop-blur-lg rounded-full shadow">
                    Smart Student Employment System
                </span>

            </div>
        </header>

        <!-- Hero Section -->
        <main class="relative z-10 flex-1 flex items-center justify-center px-6 py-10">

            <div class="max-w-6xl w-full">

                <div class="grid lg:grid-cols-2 gap-10 items-center">

                    <!-- Left -->
                    <div>

                        <div class="inline-flex items-center gap-2 bg-white/80 backdrop-blur-lg px-4 py-2 rounded-full shadow mb-6">

                            <span class="relative flex h-3 w-3">
                                <span class="animate-ping absolute inline-flex h-full w-full rounded-full bg-green-400 opacity-75"></span>
                                <span class="relative inline-flex rounded-full h-3 w-3 bg-green-500"></span>
                            </span>

                            <span class="text-xs font-semibold uppercase tracking-widest">
                                Campus Jobs & Feedback System
                            </span>

                        </div>

                        <h1 class="text-5xl lg:text-7xl font-black leading-tight text-slate-900">

                            Connect
                            <span class="bg-gradient-to-r from-indigo-600 via-purple-600 to-pink-500 bg-clip-text text-transparent">
                                Students
                            </span>

                            With Campus Opportunities

                        </h1>

                        <p class="mt-6 text-lg text-slate-600 leading-relaxed max-w-xl">
                            Earnify helps students find part-time jobs, 
                            manage job applications, connect with recruiters, 
                            and provide transparent feedback all in one platform.
                        </p>

                        <div class="mt-8 flex flex-col sm:flex-row gap-4">

                            <a href="login.jsp"
                               class="group bg-gradient-to-r from-indigo-600 to-purple-600 text-white px-8 py-4 rounded-2xl font-bold shadow-xl hover:scale-105 transition duration-300 flex items-center justify-center gap-2">

                                Enter Portal

                                <i class="fa-solid fa-arrow-right transition-transform group-hover:translate-x-1"></i>

                            </a>

                        </div>

                        <div class="mt-8 flex gap-8 text-sm text-slate-600">

                            <div>
                                <h2 class="font-black text-2xl text-slate-900">
                                    500+
                                </h2>
                                Students
                            </div>

                            <div>
                                <h2 class="font-black text-2xl text-slate-900">
                                    120+
                                </h2>
                                Jobs
                            </div>

                            <div>
                                <h2 class="font-black text-2xl text-slate-900">
                                    80+
                                </h2>
                                Recruiters
                            </div>

                        </div>

                    </div>

                    <!-- Right Dashboard Preview -->
                    <div class="floating">

                        <div class="bg-white/80 backdrop-blur-2xl rounded-3xl p-6 shadow-2xl border border-white">

                            <div class="flex gap-2 mb-5">

                                <div class="w-3 h-3 bg-red-400 rounded-full"></div>
                                <div class="w-3 h-3 bg-yellow-400 rounded-full"></div>
                                <div class="w-3 h-3 bg-green-400 rounded-full"></div>

                            </div>

                            <div class="grid grid-cols-3 gap-4 mb-5">

                                <div class="bg-indigo-50 p-4 rounded-2xl">
                                    <i class="fa-solid fa-briefcase text-indigo-600"></i>
                                    <h3 class="font-black text-2xl mt-2">120+</h3>
                                    <p class="text-xs text-slate-500">Jobs</p>
                                </div>

                                <div class="bg-green-50 p-4 rounded-2xl">
                                    <i class="fa-solid fa-users text-green-600"></i>
                                    <h3 class="font-black text-2xl mt-2">500+</h3>
                                    <p class="text-xs text-slate-500">Students</p>
                                </div>

                                <div class="bg-amber-50 p-4 rounded-2xl">
                                    <i class="fa-solid fa-user-tie text-amber-600"></i>
                                    <h3 class="font-black text-2xl mt-2">80+</h3>
                                    <p class="text-xs text-slate-500">Recruiters</p>
                                </div>

                            </div>

                            <div class="bg-slate-100 rounded-2xl p-5">

                                <div class="flex justify-between mb-3">
                                    <span class="font-semibold">
                                        Applications Progress
                                    </span>
                                    <span class="font-bold text-indigo-600">
                                        78%
                                    </span>
                                </div>

                                <div class="bg-slate-200 h-3 rounded-full overflow-hidden">
                                    <div class="bg-gradient-to-r from-indigo-600 to-purple-600 h-full w-[78%] rounded-full"></div>
                                </div>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </main>

        <!-- Features -->
        <section class="relative z-10 max-w-6xl mx-auto px-6 pb-20">

            <div class="grid md:grid-cols-3 gap-6">

                <div class="bg-white/70 backdrop-blur-xl rounded-3xl p-8 shadow-lg">
                    <i class="fa-solid fa-briefcase text-indigo-600 text-4xl mb-5"></i>

                    <h3 class="font-bold text-xl mb-3">
                        Job Matching
                    </h3>

                    <p class="text-slate-600">
                        Find campus job opportunities that match student skills and interests.
                    </p>
                </div>

                <div class="bg-white/70 backdrop-blur-xl rounded-3xl p-8 shadow-lg">
                    <i class="fa-solid fa-file-circle-check text-green-600 text-4xl mb-5"></i>

                    <h3 class="font-bold text-xl mb-3">
                        Easy Application
                    </h3>

                    <p class="text-slate-600">
                        Apply for jobs quickly and track application status in real-time.
                    </p>
                </div>

                <div class="bg-white/70 backdrop-blur-xl rounded-3xl p-8 shadow-lg">
                    <i class="fa-solid fa-comments text-amber-600 text-4xl mb-5"></i>

                    <h3 class="font-bold text-xl mb-3">
                        Transparent Feedback
                    </h3>

                    <p class="text-slate-600">
                        A more transparent feedback and complaints channel between students and the university.
                    </p>
                </div>

            </div>

        </section>

        <!-- Footer -->
        <footer class="relative z-10 py-8 text-center text-slate-500 text-sm">
            © 2026 Earnify Group 7. All Rights Reserved.
        </footer>

    </body>
</html>