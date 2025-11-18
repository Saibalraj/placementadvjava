<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>System Reports</title>
    <!-- Using Tailwind to match your admin_dashboard.jsp -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

    <!-- Header -->
    <header class="bg-white shadow-sm">
        <div class="max-w-7xl mx-auto py-4 px-4 sm:px-6 lg:px-8 flex justify-between items-center">
            <h1 class="text-3xl font-bold text-gray-900">
                System Reports
            </h1>
            <a href="admin_dashboard.jsp" class="inline-flex items-center px-4 py-2 border border-gray-300 rounded-md shadow-sm text-sm font-medium text-gray-700 bg-white hover:bg-gray-50">
                ← Back to Dashboard
            </a>
        </div>
    </header>

    <main>
        <div class="max-w-7xl mx-auto py-6 sm:px-6 lg:px-8">

            <!-- Stats Cards -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-6 mb-8">
                
                <div class="bg-white shadow rounded-lg p-6">
                    <p class="text-sm font-medium text-gray-500">Total Students</p>
                    <p class="text-3xl font-semibold text-gray-900">${studentCount}</p>
                </div>
                
                <div class="bg-white shadow rounded-lg p-6">
                    <p class="text-sm font-medium text-gray-500">Total Companies</p>
                    <p class="text-3xl font-semibold text-gray-900">${companyCount}</p>
                </div>
                
                <div class="bg-white shadow rounded-lg p-6">
                    <p class="text-sm font-medium text-gray-500">Total Jobs Posted</p>
                    <p class="text-3xl font-semibold text-gray-900">${jobCount}</p>
                </div>
                
                <div class="bg-white shadow rounded-lg p-6">
                    <p class="text-sm font-medium text-gray-500">Total Applications</p>
                    <p class="text-3xl font-semibold text-gray-900">${applicationCount}</p>
                </div>
                
                <div class="bg-green-600 text-white shadow rounded-lg p-6">
                    <p class="text-sm font-medium">Students Placed</p>
                    <p class="text-3xl font-semibold">${placedCount}</p>
                </div>
                
            </div>

            <!-- Placed Students Table -->
            <div class="bg-white shadow rounded-lg p-6">
                <h2 class="text-xl font-semibold text-gray-900 mb-4">Recent Placements</h2>
                <div class="overflow-x-auto">
                    <table class="min-w-full divide-y divide-gray-200">
                        <thead class="bg-gray-50">
                            <tr>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Student Name</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Job Title</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Company</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Salary (LPA)</th>
                            </tr>
                        </thead>
                        <tbody class="bg-white divide-y divide-gray-200">
                            <c:forEach var="student" items="${placedStudents}">
                                <tr>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm font-medium text-gray-900">${student.studentName}</td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${student.jobTitle}</td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">${student.companyName}</td>
                                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-700">
                                        <fmt:formatNumber value="${student.salaryPackage}" type="number" maxFractionDigits="1" /> LPA
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty placedStudents}">
                                <tr>
                                    <td colspan="4" class="px-6 py-4 text-center text-gray-500">No placed students found yet.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </main>
</body>
</html>
