<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Company Profile</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        gray: { 50: '#f9fafb', 100: '#f3f4f6', 200: '#e5e7eb', 300: '#d1d5db', 400: '#9ca3af', 500: '#6b7280', 600: '#4b5563', 700: '#374151', 800: '#1f2937', 900: '#111827', },
                        'sidebar-dark': '#1f2937'
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-gray-50 flex font-sans">

    <!-- ===== Sidebar (Active link changed to Profile) ===== -->
    <aside class="w-64 bg-sidebar-dark text-gray-300 min-h-screen p-6 flex flex-col">
        <a href="CompanyDashboardController" class="flex items-center text-white text-xl font-bold mb-10">
             <!-- ... (PlacePro logo) ... -->
            <span>PlacePro</span>
        </a>
        <nav class="flex-grow space-y-2">
            <a href="CompanyDashboardController" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <span>Dashboard</span>
            </a>
            <a href="JobPostServlet?action=add" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <span>Post New Job</span>
            </a>
            <a href="JobPostServlet?action=list" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <span>Manage My Jobs</span>
            </a>
            <!-- This is now the active link -->
            <a href="CompanyProfileServlet" class="flex items-center space-x-3 px-4 py-3 bg-blue-600 text-white rounded-lg">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path></svg>
                <span>Company Profile</span>
            </a>
        </nav>
    </aside>

    <!-- ===== Main Content Wrapper ===== -->
    <div class="flex-1">
        <header class="bg-white shadow-sm border-b border-gray-200">
            <div class="max-w-7xl mx-auto py-4 px-4 sm:px-6 lg:px-8 flex justify-between items-center">
                <h1 class="text-2xl font-bold leading-tight text-gray-900">My Company Profile</h1>
                <a href="LogoutServlet" class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-red-600 hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500">
                    Logout
                </a>
            </div>
        </header>

        <main class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
            
            <!-- Success/Error Messages -->
            <c:if test="${not empty sessionScope.successMessage}">
                <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded-lg relative mb-6" role="alert">
                    <span class="block sm:inline">${sessionScope.successMessage}</span>
                </div>
                <c:remove var="successMessage" scope="session"/>
            </c:if>

            <c:if test="${not empty sessionScope.errorMessage}">
                <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded-lg relative mb-6" role="alert">
                    <span class="block sm:inline">${sessionScope.errorMessage}</span>
                </div>
                <c:remove var="errorMessage" scope="session"/>
            </c:if>

            <!-- Profile Form -->
            <div class="bg-white shadow-lg rounded-xl p-8 border border-gray-200">
                
                <!-- 
                  --- FIX 1: Add enctype="multipart/form-data" ---
                  This is required for file uploads to work.
                -->
                <form action="CompanyProfileServlet" method="POST" enctype="multipart/form-data">
                
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        
                        <!-- Logo Preview -->
                        <div class="col-span-full mb-4 flex flex-col items-center">
                             <!-- 
                               --- FIX 2: Update image src ---
                               This builds the correct relative path to your server's uploads folder.
                             -->
                            <img src="${not empty companyProfile.logoUrl ? pageContext.request.contextPath.concat('/').concat(companyProfile.logoUrl) : 'https://placehold.co/150x150/e0e0e0/757575?text=No+Logo'}" 
                                 alt="Company Logo" class="w-32 h-32 rounded-full object-cover border-4 border-blue-200 shadow-md mb-3"
                                 onerror="this.src='https://placehold.co/150x150/e0e0e0/757575?text=No+Logo'">
                            <p class="text-sm text-gray-500">Logo Preview</p>
                        </div>

                        <!-- Company Info -->
                        <div class="mb-4">
                            <label for="name" class="block text-sm font-medium text-gray-700">Company Name</label>
                            <input type="text" id="name" name="name" value="${companyProfile.name}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>
                        <div class="mb-4">
                            <label for="hrEmail" class="block text-sm font-medium text-gray-700">HR Email</label>
                            <input type="email" id="hrEmail" name="hrEmail" value="${companyProfile.hrEmail}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 bg-gray-100" readonly>
                            <p class="text-xs text-gray-500 mt-1">Email cannot be changed.</p>
                        </div>
                        <div class="mb-4">
                            <label for="industry" class="block text-sm font-medium text-gray-700">Industry</label>
                            <input type="text" id="industry" name="industry" value="${companyProfile.industry}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                                   placeholder="e.g., Software, Finance, E-commerce">
                        </div>
                        <div class="mb-4">
                            <label for="website" class="block text-sm font-medium text-gray-700">Company Website</label>
                            <input type="url" id="website" name="website" value="${companyProfile.website}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                                   placeholder="https://www.company.com">
                        </div>
                        
                        <!-- 
                          --- FIX 3: Change "Logo URL" to "Upload Logo" ---
                          This is now an <input type="file"> with name="logoFile".
                        -->
                        <div class="col-span-full mb-4">
                            <label for="logoFile" class="block text-sm font-medium text-gray-700">Upload New Logo</label>
                            <input type="file" id="logoFile" name="logoFile"
                                   class="mt-1 block w-full text-sm text-gray-500
                                          file:mr-4 file:py-2 file:px-4
                                          file:rounded-full file:border-0
                                          file:text-sm file:font-semibold
                                          file:bg-blue-50 file:text-blue-700
                                          hover:file:bg-blue-100">
                            <p class="text-xs text-gray-500 mt-1">Leave blank to keep your current logo.</p>
                        </div>
                        
                        <!-- Address and Description -->
                        <div class="col-span-full mb-4">
                            <label for="address" class="block text-sm font-medium text-gray-700">Company Address</label>
                            <textarea id="address" name="address" rows="3" 
                                      class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                                      placeholder="123 Main St, City, Country">${companyProfile.address}</textarea>
                        </div>
                        
                        <div class="col-span-full mb-4">
                            <label for="description" class="block text-sm font-medium text-gray-700">Company Description</label>
                            <textarea id="description" name="description" rows="5" 
                                      class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm"
                                      placeholder="Tell students about your company...">${companyProfile.description}</textarea>
                        </div>
                    </div>

                    <div class="pt-5 border-t border-gray-200 mt-6 flex justify-end">
                        <button type="submit" class="inline-flex justify-center py-2 px-6 border border-transparent shadow-sm text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
                            Save Profile
                        </button>
                    </div>
                </form>
            </div>
        </main>
    </div>
</body>
</html>