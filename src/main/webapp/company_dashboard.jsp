<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Company Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        gray: {
                            50: '#f9fafb', 100: '#f3f4f6', 200: '#e5e7eb',
                            300: '#d1d5db', 400: '#9ca3af', 500: '#6b7280',
                            600: '#4b5563', 700: '#374151', 800: '#1f2937',
                            900: '#111827',
                        },
                        // Sidebar dark blue/gray
                        'sidebar-dark': '#1f2937' // This is gray-800
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-gray-50 flex font-sans antialiased text-gray-800">

    <!-- ===== Sidebar with FIXED Links ===== -->
    <aside class="w-64 bg-sidebar-dark text-gray-300 min-h-screen p-6 flex flex-col">
        <a href="CompanyDashboardController" class="flex items-center text-white text-xl font-bold mb-10">
            <!-- ... (PlacePro logo) ... -->
            <span>PlacePro</span>
        </a>
        <nav class="flex-grow space-y-2">
            
            <!-- Dashboard Link -->
            <a href="CompanyDashboardController" class="flex items-center space-x-3 px-4 py-3 bg-blue-600 text-white rounded-lg">
                <!-- ... (icon) ... -->
                <span class="font-medium">Dashboard</span>
            </a>
            
            <!-- Post New Job Link (FIXED) -->
            <a href="JobPostServlet?action=add" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path></svg>
                <span>Post New Job</span>
            </a>
            
            <!-- Manage Jobs Link (FIXED) -->
            <a href="JobPostServlet?action=list" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                 <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path></svg>
                <span>Manage My Jobs</span>
            </a>
            
            <!-- Company Profile Link (FIXED) -->
            <a href="CompanyProfileServlet" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path></svg>
                <span>Company Profile</span>
            </a>
        </nav>
    </aside>
    <!-- ===== END NEW SIDEBAR ===== -->

    <!-- ===== START MAIN CONTENT WRAPPER ===== -->
    <div class="flex-1">
        
        <!-- Your existing header -->
        <header class="bg-white shadow-sm border-b border-gray-200">
            <div class="max-w-7xl mx-auto py-4 px-4 sm:px-6 lg:px-8 flex justify-between items-center">
                <h1 class="text-2xl font-bold leading-tight text-gray-900">Dashboard</h1>
                <div class="flex items-center space-x-4">
                    <c:if test="${not empty sessionScope.currentCompany}">
                        <span class="text-gray-600">Welcome, <strong class="text-gray-800">${sessionScope.currentCompany.name} HR</strong>!</span>
                    </c:if>
                    <a href="LogoutServlet" class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-red-600 hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500">
                        Logout
                    </a>
                </div>
            </div>
        </header>

        <!-- Your existing main content -->
        <main class="flex-1">
            <div class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
                
                <!-- Your existing stats cards -->
                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
                    <div class="bg-white shadow rounded-lg p-6 flex items-center space-x-4">
                        <div class="p-3 bg-blue-100 rounded-full">
                            <svg class="h-6 w-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 13.255A23.931 23.931 0 0112 15c-3.183 0-6.22-1.208-8.455-3.245M12 15V9m-4.025 1.5l1.414 1.414M18.025 10.5l-1.414 1.414M12 12a2 2 0 100-4 2 2 0 000 4z"></path></svg>
                        </div>
                        <div>
                            <p class="text-sm font-medium text-gray-500">Total Jobs</p>
                            <p class="text-2xl font-semibold text-gray-900">${companyStats.totalJobs}</p> <!-- Example: Use dynamic data -->
                        </div>
                    </div>
                    <div class="bg-white shadow rounded-lg p-6 flex items-center space-x-4">
                        <div class="p-3 bg-green-100 rounded-full">
                            <svg class="h-6 w-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                        </div>
                        <div>
                            <p class="text-sm font-medium text-gray-500">Active Jobs</p>
                            <p class="text-2xl font-semibold text-gray-900">${companyStats.activeJobs}</p>
                        </div>
                    </div>
                    <div class="bg-white shadow rounded-lg p-6 flex items-center space-x-4">
                        <div class="p-3 bg-yellow-100 rounded-full">
                            <svg class="h-6 w-6 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 17v-2m3 2v-4m3 4v-6m2 10H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
                        </div>
                        <div>
                            <p class="text-sm font-medium text-gray-500">Applications</p>
                            <p class="text-2xl font-semibold text-gray-900">${companyStats.totalApplications}</p>
                        </div>
                    </div>
                    <div class="bg-white shadow rounded-lg p-6 flex items-center space-x-4">
                        <div class="p-3 bg-purple-100 rounded-full">
                            <svg class="h-6 w-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.538 1.118l-3.976-2.888a1 1 0 00-1.176 0l-3.976 2.888c-.783.57-1.838-.196-1.538-1.118l1.518-4.674a1 1 0 00-.363-1.118L2.98 9.11c-.783-.57-.38-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"></path></svg>
                        </div>
                        <div>
                            <p class="text-sm font-medium text-gray-500">Shortlisted</p>
                            <p class="text-2xl font-semibold text-gray-900">${companyStats.totalShortlisted}</p>
                        </div>
                    </div>
                </div>
                
                <!-- Your existing action cards (FIXED LINKS) -->
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
                    <div class="bg-white shadow rounded-lg p-6">
                        <h5 class="text-lg font-semibold text-gray-900 mb-2">Post New Job</h5>
                        <p class="text-gray-600 text-sm mb-4">Create a new job posting to attract talented students.</p>
                        <!-- FIXED: Points to servlet -->
                        <a href="JobPostServlet?action=add" class="inline-flex items-center px-6 py-3 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
                            <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path></svg>
                            Post Job
                        </a>
                    </div>
                    <div class="bg-white shadow rounded-lg p-6">
                        <h5 class="text-lg font-semibold text-gray-900 mb-2">Manage Jobs</h5>
                        <p class="text-gray-600 text-sm mb-4">View and manage your existing job postings.</p>
                         <!-- FIXED: Points to servlet -->
                        <a href="JobPostServlet?action=list" class="inline-flex items-center px-6 py-3 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-gray-700 hover:bg-gray-800 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-gray-500">
                             <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path></svg>
                            Manage Jobs
                        </a>
                    </div>
                </div>

                <!-- Your existing recent jobs table -->
                <div class="bg-white shadow rounded-lg p-6">
                    <h5 class="text-lg font-semibold text-gray-900 mb-4">Recent Job Postings</h5>
                    <div class="overflow-x-auto">
                        <table class="min-w-full divide-y divide-gray-200">
                            <!-- ... (your existing table <thead>) ... -->
                            <thead class="bg-gray-50">
                                <tr>
                                    <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Role Title</th>
                                    <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Package</th>
                                    <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Posted Date</th>
                                    <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Applications</th>
                                    <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
                                </tr>
                            </thead>
                            <!-- Displaying dynamic data from controller -->
                            <tbody class="bg-white divide-y divide-gray-200">
                                <c:forEach var="job" items="${recentJobs}">
                                    <tr>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">${job.title}</td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            <fmt:formatNumber value="${job.salaryPackage}" type="number" maxFractionDigits="1" /> LPA
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                                            <fmt:formatDate value="${job.postingDate}" pattern="dd MMM yyyy"/>
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500 text-center">${job.applicationCount}</td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm">
                                            <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-green-100 text-green-800">active</span>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty recentJobs}">
                                    <tr>
                                        <td colspan="5" class="px-6 py-4 text-center text-gray-500">No recent job postings found.</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>

            </div>
        </main>
    </div>
    <!-- ===== END MAIN CONTENT WRAPPER ===== -->
    
</body>
</html>
