<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Profile</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        gray: {
                            50: '#f9fafb', 100: '#f3f4f6', 200: '#e5e7eb', 300: '#d1d5db',
                            400: '#9ca3af', 500: '#6b7280', 600: '#4b5563', 700: '#374151',
                            800: '#1f2937', 900: '#111827',
                        },
                        'sidebar-dark': '#1f2937'
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-gray-50 flex font-sans">

    <aside class="w-64 bg-sidebar-dark text-gray-300 min-h-screen p-6 flex flex-col">
        <h1 class="text-2xl font-bold text-white mb-10">PlacePro</h1>
        <nav class="flex-grow space-y-2">
            <a href="StudentDashboardController" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6-4a1 1 0 001-1v-1a1 1 0 10-2 0v1a1 1 0 001 1z"></path></svg>
                <span class="font-medium">Dashboard</span>
            </a>
            <a href="ApplicationListServlet" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
                <span>Applications</span>
            </a>
            <a href="InterviewServlet" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path></svg>
                <span>Interviews</span>
            </a>
            <a href="ProfileServlet" class="flex items-center space-x-3 px-4 py-3 bg-blue-600 text-white rounded-lg">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path></svg>
                <span>Profile</span>
            </a>
            <a href="DocumentServlet" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 21h10a2 2 0 002-2V9.414a1 1 0 00-.293-.707l-5.414-5.414A1 1 0 0011.586 3H7a2 2 0 00-2 2v14a2 2 0 002 2z"></path></svg>
                <span>Documents</span>
            </a>
        </nav>
    </aside>

    <div class="flex-1">
        <header class="bg-white shadow-sm border-b border-gray-200">
            <div class="max-w-7xl mx-auto py-5 px-4 sm:px-6 lg:px-8 flex justify-between items-center">
                <div>
                    <c:if test="${not empty sessionScope.currentStudent}">
                        <h1 class="text-2xl font-bold text-gray-900">Welcome, ${sessionScope.currentStudent.name}!</h1>
                        <p class="text-sm text-gray-500">Your CGPA: ${sessionScope.currentStudent.cgpa}</p>
                    </c:if>
                </div>
                <a href="LogoutServlet" class="inline-flex items-center px-4 py-2 border border-transparent text-sm font-medium rounded-md shadow-sm text-white bg-red-600 hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-red-500">
                    Logout
                </a>
            </div>
        </header>

        <main class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
            <h2 class="text-3xl font-bold text-gray-900 mb-6">My Profile</h2>

            <%-- Success/Error Messages --%>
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

            <div class="bg-white shadow-lg rounded-xl p-8 border border-gray-200">
                <form action="ProfileServlet" method="POST" enctype="multipart/form-data">
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                        <%-- Profile Picture --%>
                        <div class="col-span-full mb-4 flex flex-col items-center">
                            
                            <!-- 
                              CHANGE 2: Update the img src
                              This now points to a relative path on your server.
                            -->
                            <img src="${not empty studentProfile.photoUrl ? pageContext.request.contextPath.concat('/').concat(studentProfile.photoUrl) : 'https://placehold.co/150x150/e0e0e0/333?text=No+Photo'}"
                                 alt="Profile Photo" class="w-32 h-32 rounded-full object-cover border-4 border-blue-200 shadow-md mb-3"
                                 onerror="this.onerror=null; this.src='https://placehold.co/150x150/e0e0e0/333?text=No+Photo';">
                            
                            <div class="mt-2 w-full max-w-sm">
                                <label for="profilePhoto" class="block text-sm font-medium text-gray-700">Upload New Photo</label>
                                <input type="file" id="profilePhoto" name="profilePhoto" 
                                       class="mt-1 block w-full text-sm text-gray-500
                                              file:mr-4 file:py-2 file:px-4
                                              file:rounded-full file:border-0
                                              file:text-sm file:font-semibold
                                              file:bg-blue-50 file:text-blue-700
                                              hover:file:bg-blue-100">
                                <p class="text-xs text-gray-500 mt-1">Leave blank to keep your current photo.</p>
                            </div>
                        </div>

                        <%-- Basic Info --%>
                        <div class="mb-4">
                            <label for="name" class="block text-sm font-medium text-gray-700">Full Name</label>
                            <input type="text" id="name" name="name" value="${studentProfile.name}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>
                        <div class="mb-4">
                            <label for="email" class="block text-sm font-medium text-gray-700">Email</label>
                            <input type="email" id="email" name="email" value="${studentProfile.email}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm" readonly>
                            <p class="text-xs text-gray-500 mt-1">Email cannot be changed.</p>
                        </div>
                        <div class="mb-4">
                            <label for="rollNo" class="block text-sm font-medium text-gray-700">Roll No</label>
                            <input type="text" id="rollNo" name="rollNo" value="${studentProfile.rollNo}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>
                        <div class="mb-4">
                            <label for="branch" class="block text-sm font-medium text-gray-700">Branch</label>
                            <input type="text" id="branch" name="branch" value="${studentProfile.branch}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>
                        <div class="mb-4">
                            <label for="phone" class="block text-sm font-medium text-gray-700">Phone</label>
                            <input type="text" id="phone" name="phone" value="${studentProfile.phone}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>
                        
                        <%-- Academic Info --%>
                        <div class="mb-4">
                            <label for="cgpa" class="block text-sm font-medium text-gray-700">Current CGPA</label>
                            <input type="number" step="0.01" id="cgpa" name="cgpa" value="${studentProfile.cgpa}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>
                        <div class="mb-4">
                            <label for="tenthMarks" class="block text-sm font-medium text-gray-700">10th Marks (%)</label>
                            <input type="number" step="0.01" id="tenthMarks" name="tenthMarks" value="${studentProfile.tenthMarks}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>
                        <div class="mb-4">
                            <label for="twelfthMarks" class="block text-sm font-medium text-gray-700">12th Marks (%)</label>
                            <input type="number" step="0.01" id="twelfthMarks" name="twelfthMarks" value="${studentProfile.twelfthMarks}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>

                        <%-- Links & Details --%>
                        <div class="mb-4">
                            <label for="photoUrl" class="block text-sm font-medium text-gray-700">Photo URL</label>
                            <input type="url" id="photoUrl" name="photoUrl" value="${studentProfile.photoUrl}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                            <p class="text-xs text-gray-500 mt-1">Direct link to your profile picture (e.g., Imgur, Google Photos).</p>
                        </div>
                        <div class="mb-4">
                            <label for="resumeLink" class="block text-sm font-medium text-gray-700">Resume Link</label>
                            <input type="url" id="resumeLink" name="resumeLink" value="${studentProfile.resumeLink}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                            <p class="text-xs text-gray-500 mt-1">Link to your online resume (e.g., Google Drive, personal website).</p>
                        </div>
                        <div class="mb-4">
                            <label for="githubLink" class="block text-sm font-medium text-gray-700">GitHub Profile Link</label>
                            <input type="url" id="githubLink" name="githubLink" value="${studentProfile.githubLink}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>
                        <div class="mb-4">
                            <label for="linkedinLink" class="block text-sm font-medium text-gray-700">LinkedIn Profile Link</label>
                            <input type="url" id="linkedinLink" name="linkedinLink" value="${studentProfile.linkedinLink}" 
                                   class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                        </div>
                        
                        <div class="col-span-full mb-4">
                            <label for="address" class="block text-sm font-medium text-gray-700">Address</label>
                            <textarea id="address" name="address" rows="3" 
                                      class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">${studentProfile.address}</textarea>
                        </div>
                        <div class="col-span-full mb-4">
                            <label for="skills" class="block text-sm font-medium text-gray-700">Skills (Comma-separated)</label>
                            <textarea id="skills" name="skills" rows="3" 
                                      class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">${studentProfile.skills}</textarea>
                            <p class="text-xs text-gray-500 mt-1">e.g., Java, SQL, Spring Boot, React, Problem Solving</p>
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