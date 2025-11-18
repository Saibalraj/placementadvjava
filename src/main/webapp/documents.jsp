<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
     <meta charset="UTF-8">
    <title>My Applications</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        gray: {
                            50: '#f9fafb',
                            100: '#f3f4f6',
                            200: '#e5e7eb',
                            300: '#d1d5db',
                            400: '#9ca3af',
                            500: '#6b7280',
                            600: '#4b5563',
                            700: '#374151',
                            800: '#1f2937',
                            900: '#111827',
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
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" ...></svg>
                <span class="font-medium">Dashboard</span>
            </a>

            <a href="ApplicationListServlet" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" ...></svg>
                <span>Applications</span>
            </a>
            <a href="InterviewServlet" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" ...></svg>
                <span>Interviews</span>
            </a>
            <a href="ProfileServlet" class="flex items-center space-x-3 px-4 py-3 hover:bg-gray-700 hover:text-white rounded-lg transition-colors">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" ...></svg>
                <span>Profile</span>
            </a>
            <a href="DocumentServlet" class="flex items-center space-x-3 px-4 py-3 bg-blue-600 text-white rounded-lg">
                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24" ...></svg>
                <span>Documents</span>
            </a>
        </nav>
    </aside>

    <div class="flex-1">
        <!-- ===== Header ===== -->
        <!-- (Copied from dashboard) -->
        <header class="bg-white shadow-sm border-b border-gray-200">
            <div class="max-w-7xl mx-auto py-5 px-4 sm:px-6 lg:px-8 flex justify-between items-center">
                <div>
                    <c:if test="${not empty sessionScope.currentStudent}">
                        <h1 class="text-2xl font-bold text-gray-900">Welcome, ${sessionScope.currentStudent.name}!</h1>
                    </c:if>
                </div>
                <a href="LogoutServlet" class="inline-flex items-center px-4 py-2 ... bg-red-600 ...">
                    Logout
                </a>
            </div>
        </header>

        <!-- ===== Main Content ===== -->
        <main class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">
            <h2 class="text-3xl font-bold text-gray-900 mb-6">My Documents</h2>
            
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

            <!-- Upload Form -->
            <div class="bg-white shadow-lg rounded-xl p-8 border border-gray-200 mb-8">
                <h3 class="text-xl font-semibold text-gray-900 mb-4">Upload New Document</h3>
                <form action="DocumentServlet" method="POST" enctype="multipart/form-data">
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                        <div>
                            <label for="documentType" class="block text-sm font-medium text-gray-700">Document Type</label>
                            <select id="documentType" name="documentType" required
                                    class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm py-2 px-3 focus:outline-none focus:ring-blue-500 focus:border-blue-500 sm:text-sm">
                                <option value="Resume">Resume</option>
                                <option value="10th Marksheet">10th Marksheet</option>
                                <option value="12th Marksheet">12th Marksheet</option>
                                <option value="Other">Other Certificate</option>
                            </select>
                        </div>
                        <div class="md:col-span-2">
                             <label for="documentFile" class="block text-sm font-medium text-gray-700">Select File (PDF, JPG, PNG)</label>
                             <input type="file" id="documentFile" name="documentFile" required
                                    class="mt-1 block w-full text-sm text-gray-500
                                          file:mr-4 file:py-2 file:px-4
                                          file:rounded-full file:border-0
                                          file:text-sm file:font-semibold
                                          file:bg-blue-50 file:text-blue-700
                                          hover:file:bg-blue-100">
                        </div>
                    </div>
                    <div class="pt-5 border-t border-gray-200 mt-6 flex justify-end">
                        <button type="submit" class="inline-flex justify-center py-2 px-6 border border-transparent shadow-sm text-sm font-medium rounded-md text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500">
                            Upload Document
                        </button>
                    </div>
                </form>
            </div>

            <!-- List of Uploaded Documents -->
            <div class="bg-white shadow-lg rounded-xl border border-gray-200 overflow-hidden">
                <h3 class="text-xl font-semibold text-gray-900 p-6">My Uploaded Documents</h3>
                <table class="min-w-full divide-y divide-gray-200">
                    <thead class="bg-gray-50">
                        <tr>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Document Type</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">File Name</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Uploaded On</th>
                            <th scope="col" class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
                        </tr>
                    </thead>
                    <tbody class="bg-white divide-y divide-gray-200">
                        <c:choose>
                            <c:when test="${not empty documentList}">
                                <c:forEach var="doc" items="${documentList}">
                                    <tr>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">${doc.documentType}</td>
                                        <td class="px-6 py-4 whitespace-nowGrap text-sm text-blue-600 hover:text-blue-800">
                                            <!-- The link points to the file on the server -->
                                            <a href="${pageContext.request.contextPath}/${doc.filePath}" target="_blank">${doc.fileName}</a>
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">
                                            <fmt:formatDate value="${doc.uploadedOn}" pattern="dd MMM yyyy, hh:mm a"/>
                                        </td>
                                        <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                                            <!-- Link to the delete servlet -->
                                            <a href="DeleteDocumentServlet?docId=${doc.id}" class="text-red-600 hover:text-red-900"
                                               onclick="return confirm('Are you sure you want to delete this file?')">
                                                Delete
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <tr>
                                    <td colspan="4" class="px-6 py-4 text-center text-gray-500">
                                        You have not uploaded any documents yet.
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>

        </main>
    </div>
</body>
</html>
