<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Placement Management System - Premier Career Development Platform</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800;900&display=swap');
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            min-height: 100vh;
            background: linear-gradient(-45deg, #ee7752, #e73c7e, #23a6d5, #23d5ab, #ee7752);
            background-size: 400% 400%;
            animation: gradient 20s ease infinite;
            position: relative;
            overflow-x: hidden;
        }

        @keyframes gradient {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Enhanced Floating Shapes */
        .floating-shapes {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            overflow: hidden;
            z-index: -1;
        }

        .shape {
            position: absolute;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            animation: float 8s ease-in-out infinite;
            filter: blur(1px);
        }

        .shape:nth-child(1) { width: 120px; height: 120px; top: 10%; left: 5%; animation-delay: 0s; }
        .shape:nth-child(2) { width: 80px; height: 80px; top: 70%; left: 90%; animation-delay: 2s; }
        .shape:nth-child(3) { width: 150px; height: 150px; top: 20%; left: 85%; animation-delay: 4s; }
        .shape:nth-child(4) { width: 60px; height: 60px; top: 80%; left: 15%; animation-delay: 6s; }
        .shape:nth-child(5) { width: 100px; height: 100px; top: 60%; left: 5%; animation-delay: 8s; }
        .shape:nth-child(6) { width: 90px; height: 90px; top: 30%; left: 70%; animation-delay: 10s; }

        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg) scale(1); }
            33% { transform: translateY(-30px) rotate(120deg) scale(1.1); }
            66% { transform: translateY(15px) rotate(240deg) scale(0.9); }
        }

        /* Enhanced Glass Morphism */
        .glass-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(20px);
            border-radius: 25px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            transition: all 0.4s ease;
        }

        .glass-card:hover {
            transform: translateY(-10px) scale(1.02);
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.3);
            background: rgba(255, 255, 255, 0.2);
        }

        /* Enhanced Navigation Tabs */
        .nav-tabs {
            border: none;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 5px;
        }

        .nav-tabs .nav-link {
            background: transparent;
            border: none;
            color: rgba(255, 255, 255, 0.8);
            font-weight: 600;
            padding: 15px 25px;
            border-radius: 12px;
            transition: all 0.3s ease;
        }

        .nav-tabs .nav-link.active {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .nav-tabs .nav-link:hover:not(.active) {
            background: rgba(255, 255, 255, 0.1);
            color: white;
        }

        /* Enhanced Statistics */
        .stat-card {
            background: linear-gradient(135deg, rgba(255,255,255,0.2), rgba(255,255,255,0.1));
            border-radius: 20px;
            padding: 30px;
            text-align: center;
            color: white;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
            transform: rotate(45deg);
            transition: all 0.5s ease;
        }

        .stat-card:hover::before {
            transform: rotate(90deg);
        }

        .stat-card:hover {
            transform: translateY(-10px) scale(1.05);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 800;
            margin-bottom: 10px;
            display: block;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }

        .stat-label {
            font-size: 1rem;
            opacity: 0.9;
            font-weight: 500;
        }

        /* Department Stats */
        .department-card {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 20px;
            color: white;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .department-card:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-5px);
        }

        /* Timeline */
        .timeline {
            position: relative;
            padding: 20px 0;
        }

        .timeline-item {
            padding: 20px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
            transition: all 0.3s ease;
        }

        .timeline-item:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateX(10px);
        }

        /* Package Comparison */
        .package-card {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.3), rgba(118, 75, 162, 0.3));
            border-radius: 15px;
            padding: 20px;
            color: white;
            text-align: center;
            margin-bottom: 15px;
            transition: all 0.3s ease;
        }

        .package-card:hover {
            transform: scale(1.05);
        }

        /* Enhanced News Ticker */
        .news-ticker {
            background: linear-gradient(90deg, rgba(0,0,0,0.4), rgba(0,0,0,0.3), rgba(0,0,0,0.4));
            color: white;
            padding: 15px;
            border-radius: 15px;
            margin-bottom: 20px;
            overflow: hidden;
            position: relative;
        }

        .ticker-content {
            display: inline-block;
            white-space: nowrap;
            animation: ticker 40s linear infinite;
        }

        @keyframes ticker {
            0% { transform: translateX(100%); }
            100% { transform: translateX(-100%); }
        }

        /* Enhanced Welcome Section */
        .welcome-title {
            font-size: 4rem;
            font-weight: 900;
            margin-bottom: 20px;
            text-shadow: 3px 3px 6px rgba(0, 0, 0, 0.3);
            background: linear-gradient(135deg, #fff, #e3f2fd);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        /* Achievement Badges */
        .achievement-badge {
            background: linear-gradient(135deg, #ffd700, #ffed4e);
            color: #333;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: 700;
            margin: 0 10px 10px 0;
            display: inline-block;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        /* Floating Action Buttons */
        .floating-action {
            position: fixed;
            bottom: 30px;
            right: 30px;
            z-index: 1000;
        }

        .action-btn {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border: none;
            font-size: 1.5rem;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            transition: all 0.3s ease;
            margin-bottom: 15px;
        }

        .action-btn:hover {
            transform: scale(1.1) rotate(15deg);
        }

        /* Industry Cards */
        .industry-card {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 20px;
            color: white;
            text-align: center;
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .industry-card:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-8px);
        }

        /* Skill Progress */
        .skill-bar {
            background: rgba(255, 255, 255, 0.2);
            border-radius: 10px;
            height: 8px;
            margin-bottom: 15px;
            overflow: hidden;
        }

        .skill-progress {
            height: 100%;
            background: linear-gradient(90deg, #667eea, #764ba2);
            border-radius: 10px;
            transition: width 2s ease;
        }

        /* Event Calendar */
        .event-card {
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            padding: 15px;
            color: white;
            margin-bottom: 10px;
            border-left: 4px solid #e73c7e;
            transition: all 0.3s ease;
        }

        .event-card:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateX(5px);
        }

        /* Enhanced Particles */
        .particles {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -2;
        }

        .particle {
            position: absolute;
            background: rgba(255, 255, 255, 0.4);
            border-radius: 50%;
            animation: particle-float 10s linear infinite;
        }

        @keyframes particle-float {
            0% {
                transform: translateY(100vh) rotate(0deg);
                opacity: 0;
            }
            10% {
                opacity: 1;
            }
            90% {
                opacity: 1;
            }
            100% {
                transform: translateY(-100px) rotate(360deg);
                opacity: 0;
            }
        }

        /* Additional styles for new sections */
        .section-title {
            color: white;
            font-weight: 700;
            margin-bottom: 30px;
            text-align: center;
            font-size: 2.5rem;
        }

        .subsection-title {
            color: white;
            font-weight: 600;
            margin-bottom: 20px;
            border-bottom: 2px solid rgba(255,255,255,0.3);
            padding-bottom: 10px;
        }
    </style>
</head>
<body>
    <!-- Animated Background Elements -->
    <div class="floating-shapes">
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
        <div class="shape"></div>
    </div>

    <!-- Floating Particles -->
    <div class="particles" id="particles"></div>

    <!-- Floating Action Buttons -->
    <div class="floating-action">
        <button class="action-btn" onclick="scrollToTop()" title="Scroll to Top">
            <i class="fas fa-arrow-up"></i>
        </button>
        <button class="action-btn" onclick="scrollToStats()" title="View Statistics">
            <i class="fas fa-chart-bar"></i>
        </button>
        <button class="action-btn" onclick="scrollToLogin()" title="Quick Login">
            <i class="fas fa-sign-in-alt"></i>
        </button>
        <button class="action-btn" onclick="showHelp()" title="Help & Support">
            <i class="fas fa-question"></i>
        </button>
    </div>

    <div class="container mt-5">
        <!-- Enhanced News Ticker -->
        <div class="news-ticker">
            <div class="ticker-content">
                🎉 <strong>Breaking:</strong> Google hires 25 students with packages up to ₹42 LPA! • 
                📢 <strong>New Drive:</strong> Microsoft campus recruitment on March 15th - Register now! • 
                🏆 <strong>Record:</strong> Platform achieves 98.7% accuracy in job-student matching! •
                💼 <strong>Opportunity:</strong> Amazon Summer Internships 2024 - Applications open! •
                🌟 <strong>Achievement:</strong> 500+ international offers processed this year! •
                📈 <strong>Growth:</strong> Platform user base crosses 25,000 active students!
            </div>
        </div>

        <!-- Welcome Section -->
        <div class="welcome-section text-center mb-5">
            <h1 class="welcome-title">🎓 Placement Management System</h1>
            <p class="text-white fs-4 mb-4">Premier Career Development Platform Trusted by 150+ Companies & 25,000+ Students</p>
            
            <!-- Achievement Badges -->
            <div class="mb-4">
                <span class="achievement-badge">🏆 Top Rated Platform 2024</span>
                <span class="achievement-badge">⭐ 95.8% Placement Accuracy</span>
                <span class="achievement-badge">🚀 Industry Leader</span>
                <span class="achievement-badge">🔒 Enterprise Security</span>
                <span class="achievement-badge">💫 Award Winning AI</span>
                <span class="achievement-badge">🌍 Global Reach</span>
            </div>
        </div>

        <!-- Comprehensive Statistics Section -->
        <div class="row mb-5" id="stats-section">
            <div class="col-md-3 col-6 mb-4">
                <div class="stat-card">
                    <span class="stat-number countup" data-count="2567">0</span>
                    <span class="stat-label">Students Placed</span>
                    <small class="text-success">+127 this month</small>
                </div>
            </div>
            <div class="col-md-3 col-6 mb-4">
                <div class="stat-card">
                    <span class="stat-number countup" data-count="158">0</span>
                    <span class="stat-label">Companies Registered</span>
                    <small class="text-info">Fortune 500: 45+</small>
                </div>
            </div>
            <div class="col-md-3 col-6 mb-4">
                <div class="stat-card">
                    <span class="stat-number countup" data-count="95.8">0</span>
                    <span class="stat-label">% Placement Rate</span>
                    <small class="text-warning">Industry Leading</small>
                </div>
            </div>
            <div class="col-md-3 col-6 mb-4">
                <div class="stat-card">
                    <span class="stat-number countup" data-count="8.7">0</span>
                    <span class="stat-label">Avg Package (LPA)</span>
                    <small class="text-danger">Highest: ₹42 LPA</small>
                </div>
            </div>
        </div>

        <!-- Department-wise Placement Statistics -->
        <div class="glass-card mb-5">
            <div class="card-body p-4">
                <h3 class="section-title">📊 Department-wise Placement Analysis</h3>
                <div class="row">
                    <div class="col-md-3 col-6 mb-3">
                        <div class="department-card">
                            <h5>Computer Science</h5>
                            <div class="stat-number">98.2%</div>
                            <small>Placement Rate</small>
                            <div class="mt-2">Avg: ₹12.5 LPA</div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6 mb-3">
                        <div class="department-card">
                            <h5>Electronics</h5>
                            <div class="stat-number">94.5%</div>
                            <small>Placement Rate</small>
                            <div class="mt-2">Avg: ₹8.2 LPA</div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6 mb-3">
                        <div class="department-card">
                            <h5>Mechanical</h5>
                            <div class="stat-number">91.8%</div>
                            <small>Placement Rate</small>
                            <div class="mt-2">Avg: ₹7.5 LPA</div>
                        </div>
                    </div>
                    <div class="col-md-3 col-6 mb-3">
                        <div class="department-card">
                            <h5>Civil</h5>
                            <div class="stat-number">89.3%</div>
                            <small>Placement Rate</small>
                            <div class="mt-2">Avg: ₹6.8 LPA</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <!-- Left Column - Main Content -->
            <div class="col-lg-8">
                <!-- Login Portal -->
                <div class="glass-card mb-4" id="login-section">
                    <div class="card-body p-4">
                        <div class="text-center mb-4">
                            <h3 class="text-white mb-2">🔐 Secure Login Portal</h3>
                            <p class="text-white-50">Access your personalized dashboard</p>
                        </div>
                        
                        <% if (request.getParameter("error") != null) { %>
                            <div class="alert alert-danger glass-card border-0">
                                <i class="fas fa-exclamation-triangle me-2"></i><%= request.getParameter("error") %>
                            </div>
                        <% } %>
                        <% if (request.getParameter("message") != null) { %>
                            <div class="alert alert-success glass-card border-0">
                                <i class="fas fa-check-circle me-2"></i><%= request.getParameter("message") %>
                            </div>
                        <% } %>
                        
                        <ul class="nav nav-tabs mb-4" id="myTab" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="admin-tab" data-bs-toggle="tab" 
                                    data-bs-target="#admin" type="button" role="tab">
                                    <i class="fas fa-user-shield me-2"></i>Admin
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="student-tab" data-bs-toggle="tab" 
                                    data-bs-target="#student" type="button" role="tab">
                                    <i class="fas fa-user-graduate me-2"></i>Student
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="company-tab" data-bs-toggle="tab" 
                                    data-bs-target="#company" type="button" role="tab">
                                    <i class="fas fa-building me-2"></i>Company
                                </button>
                            </li>
                        </ul>
                        
                        <div class="tab-content">
                            <!-- Admin Login -->
                            <div class="tab-pane fade show active" id="admin" role="tabpanel">
                                <form action="AdminLoginServlet" method="post">
                                    <div class="mb-4">
                                        <label class="form-label">👤 Administrator Username</label>
                                        <input type="text" class="form-control" name="username" required 
                                               placeholder="Enter your admin username">
                                    </div>
                                    <div class="mb-4">
                                        <label class="form-label">🔒 Secure Password</label>
                                        <input type="password" class="form-control" name="password" required 
                                               placeholder="Enter your secure password">
                                    </div>
                                    <button type="submit" class="btn btn-primary w-100 py-3">
                                        <i class="fas fa-sign-in-alt me-2"></i>Access Admin Dashboard
                                    </button>
                                </form>
                            </div>
                            
                            <!-- Student Login -->
                            <div class="tab-pane fade" id="student" role="tabpanel">
                                <form action="StudentLoginServlet" method="post">
                                    <div class="mb-4">
                                        <label class="form-label">📧 Student Email</label>
                                        <input type="email" class="form-control" name="email" required 
                                               placeholder="Enter your registered email">
                                    </div>
                                    <div class="mb-4">
                                        <label class="form-label">🔒 Account Password</label>
                                        <input type="password" class="form-control" name="password" required 
                                               placeholder="Enter your password">
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <a href="#" class="text-white-50">Forgot Password?</a>
                                        <a href="#" class="text-white-50">New Student? Register</a>
                                    </div>
                                    <button type="submit" class="btn btn-success w-100 py-3">
                                        <i class="fas fa-graduation-cap me-2"></i>Enter Student Portal
                                    </button>
                                </form>
                            </div>
                            
                            <!-- Company Login -->
                            <div class="tab-pane fade" id="company" role="tabpanel">
                                <form action="CompanyLoginServlet" method="post">
                                    <div class="mb-4">
                                        <label class="form-label">📧 Company Email</label>
                                        <input type="email" class="form-control" name="email" required 
                                               placeholder="Enter company email address">
                                    </div>
                                    <div class="mb-4">
                                        <label class="form-label">🔒 Corporate Password</label>
                                        <input type="password" class="form-control" name="password" required 
                                               placeholder="Enter your corporate password">
                                    </div>
                                    <div class="d-flex justify-content-between align-items-center mb-3">
                                        <a href="#" class="text-white-50">Recovery Options</a>
                                        <a href="#" class="text-white-50">Partner with Us</a>
                                    </div>
                                    <button type="submit" class="btn btn-warning w-100 py-3">
                                        <i class="fas fa-briefcase me-2"></i>Access Company Dashboard
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Package Comparison -->
                <div class="glass-card mb-4">
                    <div class="card-body p-4">
                        <h4 class="subsection-title">💰 Package Comparison 2024</h4>
                        <div class="row">
                            <div class="col-md-4">
                                <div class="package-card">
                                    <h6>Highest Package</h6>
                                    <div class="stat-number">₹42 LPA</div>
                                    <small>Google</small>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="package-card">
                                    <h6>Average Package</h6>
                                    <div class="stat-number">₹8.7 LPA</div>
                                    <small>All Companies</small>
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="package-card">
                                    <h6>Internship Stipend</h6>
                                    <div class="stat-number">₹85K
                                    month</div>
                                    <small>Microsoft</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Placement Timeline -->
                <div class="glass-card mb-4">
                    <div class="card-body p-4">
                        <h4 class="subsection-title">📅 Academic Year Placement Timeline</h4>
                        <div class="timeline">
                            <div class="timeline-item">
                                <h6>July - August: Pre-Placement Training</h6>
                                <p>Resume building, aptitude tests, technical workshops</p>
                            </div>
                            <div class="timeline-item">
                                <h6>September: Company Registrations</h6>
                                <p>Companies register for campus recruitment drives</p>
                            </div>
                            <div class="timeline-item">
                                <h6>October - December: Core Placement Drive</h6>
                                <p>Major companies conduct recruitment process</p>
                            </div>
                            <div class="timeline-item">
                                <h6>January - March: Internship Drive</h6>
                                <p>Summer internship opportunities for pre-final year</p>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Industry-wise Opportunities -->
                <div class="glass-card mb-4">
                    <div class="card-body p-4">
                        <h4 class="subsection-title">🏭 Industry-wise Opportunities</h4>
                        <div class="row">
                            <div class="col-md-4 mb-3">
                                <div class="industry-card">
                                    <i class="fas fa-laptop-code fa-2x mb-2"></i>
                                    <h6>IT/Software</h6>
                                    <div class="stat-number">45%</div>
                                    <small>of total offers</small>
                                </div>
                            </div>
                            <div class="col-md-4 mb-3">
                                <div class="industry-card">
                                    <i class="fas fa-chart-line fa-2x mb-2"></i>
                                    <h6>Analytics</h6>
                                    <div class="stat-number">20%</div>
                                    <small>growing sector</small>
                                </div>
                            </div>
                            <div class="col-md-4 mb-3">
                                <div class="industry-card">
                                    <i class="fas fa-robot fa-2x mb-2"></i>
                                    <h6>AI/ML</h6>
                                    <div class="stat-number">15%</div>
                                    <small>emerging field</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Column - Additional Information -->
            <div class="col-lg-4">
                <!-- Upcoming Events -->
                <div class="glass-card mb-4">
                    <div class="card-body p-4">
                        <h4 class="subsection-title">📢 Upcoming Events</h4>
                        <div class="event-card">
                            <h6>Google Technical Interview</h6>
                            <small>March 15, 2024 | 10:00 AM</small>
                            <p>Location: CS Department Lab</p>
                        </div>
                        <div class="event-card">
                            <h6>Microsoft Coding Test</h6>
                            <small>March 18, 2024 | 2:00 PM</small>
                            <p>Platform: HackerRank</p>
                        </div>
                        <div class="event-card">
                            <h6>Amazon HR Session</h6>
                            <small>March 20, 2024 | 11:00 AM</small>
                            <p>Auditorium A</p>
                        </div>
                        <div class="event-card">
                            <h6>Infosys Recruitment Drive</h6>
                            <small>March 25, 2024 | 9:00 AM</small>
                            <p>Main Campus</p>
                        </div>
                    </div>
                </div>

                <!-- Skill Demand Analysis -->
                <div class="glass-card mb-4">
                    <div class="card-body p-4">
                        <h4 class="subsection-title">💡 In-Demand Skills 2024</h4>
                        <div class="skill-item mb-3">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Java Programming</span>
                                <span>92%</span>
                            </div>
                            <div class="skill-bar">
                                <div class="skill-progress" style="width: 92%"></div>
                            </div>
                        </div>
                        <div class="skill-item mb-3">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Data Structures</span>
                                <span>88%</span>
                            </div>
                            <div class="skill-bar">
                                <div class="skill-progress" style="width: 88%"></div>
                            </div>
                        </div>
                        <div class="skill-item mb-3">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Machine Learning</span>
                                <span>85%</span>
                            </div>
                            <div class="skill-bar">
                                <div class="skill-progress" style="width: 85%"></div>
                            </div>
                        </div>
                        <div class="skill-item mb-3">
                            <div class="d-flex justify-content-between mb-2">
                                <span>Cloud Computing</span>
                                <span>82%</span>
                            </div>
                            <div class="skill-bar">
                                <div class="skill-progress" style="width: 82%"></div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- International Opportunities -->
                <div class="glass-card mb-4">
                    <div class="card-body p-4">
                        <h4 class="subsection-title">🌍 International Placements</h4>
                        <div class="row text-center">
                            <div class="col-6 mb-3">
                                <div class="stat-card">
                                    <span class="stat-number">45</span>
                                    <span class="stat-label">INDIA</span>
                                </div>
                            </div>
                            <div class="col-6 mb-3">
                                <div class="stat-card">
                                    <span class="stat-number">28</span>
                                    <span class="stat-label">Germany</span>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="stat-card">
                                    <span class="stat-number">22</span>
                                    <span class="stat-label">Japan</span>
                                </div>
                            </div>
                            <div class="col-6">
                                <div class="stat-card">
                                    <span class="stat-number">18</span>
                                    <span class="stat-label">Russia</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Quick Support -->
                <div class="glass-card">
                    <div class="card-body p-4">
                        <h4 class="subsection-title">🆘 Quick Support</h4>
                        <div class="row text-center">
                            <div class="col-6 mb-3">
                                <div class="department-card">
                                    <i class="fas fa-phone-alt fa-2x mb-2"></i>
                                    <h6>Help Desk</h6>
                                    <small>+91-7847079626</small>
                                </div>
                            </div>
                            <div class="col-6 mb-1">
                                <div class="department-card">
                                    <i class="fas fa-envelope fa-2x mb-2"></i>
                                    <h6>Email</h6>
                                 <small>placement@help.com</small>
                                </div>
                            </div>
                            <div class="col-12">
                                <div class="department-card">
                                    <i class="fas fa-clock fa-2x mb-2"></i>
                                    <h6>Support Hours</h6>
                                    <small>Mon-Sat: 9AM-6PM</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Additional Comprehensive Sections -->
        
        <!-- Top Recruiters Grid -->
        <div class="glass-card mb-5">
            <div class="card-body p-4">
                <h3 class="section-title">🏆 Our Premier Recruiting Partners</h3>
                <div class="row g-4">
                    <div class="col-md-2 col-4">
                        <div class="recruiter-logo">Microsoft</div>
                    </div>
                    <div class="col-md-2 col-4">
                        <div class="recruiter-logo">Amazon</div>
                    </div>
                    <div class="col-md-2 col-4">
                        <div class="recruiter-logo">Apple</div>
                    </div>
                    <div class="col-md-2 col-4">
                        <div class="recruiter-logo">Meta</div>
                    </div>
                    <div class="col-md-2 col-4">
                        <div class="recruiter-logo">Asus</div>
                    </div> 
                    <div class="col-md-2 col-4">
                        <div class="recruiter-logo">Oracle</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Platform Features Grid -->
        <div class="glass-card mb-5">
            <div class="card-body p-4">
                <h3 class="section-title">✨ Platform Features & Capabilities</h3>
                <div class="row">
                    <div class="col-md-6">
                        <div class="feature-item">
                            <i class="feature-icon fas fa-robot"></i>
                            <div class="feature-title">AI-Powered Job Matching</div>
                            <div class="feature-desc">Advanced algorithms analyze skills, preferences, and company requirements to provide perfect job matches with 95% accuracy.</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="feature-item">
                            <i class="feature-icon fas fa-chart-line"></i>
                            <div class="feature-title">Real-time Analytics Dashboard</div>
                            <div class="feature-desc">Comprehensive analytics with live placement statistics, predictive trends, and performance metrics for informed decisions.</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="feature-item">
                            <i class="feature-icon fas fa-bolt"></i>
                            <div class="feature-title">Instant Application Processing</div>
                            <div class="feature-desc">Lightning-fast processing with automated resume parsing, smart filtering, and instant application status updates.</div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="feature-item">
                            <i class="feature-icon fas fa-shield-alt"></i>
                            <div class="feature-title">Enterprise Security</div>
                            <div class="feature-desc">Bank-level security with end-to-end encryption, secure data storage, and compliance with international data protection standards.</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Final Call to Action -->
        <div class="glass-card text-center p-5 mb-5">
            <h2 class="text-white mb-3">🚀 Ready to Transform Your Career?</h2>
            <p class="text-white-50 mb-4 fs-5">Join 25,000+ successful students and 150+ top companies already achieving their goals with our platform</p>
            <div class="row justify-content-center">
                <div class="col-md-4 mb-3">
                    <button class="btn btn-primary btn-lg w-100" onclick="scrollToLogin()">
                        <i class="fas fa-rocket me-2"></i>Start Your Journey
                    </button>
                </div>
                <div class="col-md-4 mb-3">
                    <button class="btn btn-success btn-lg w-100">
                        <i class="fas fa-play-circle me-2"></i>Watch Platform Demo
                    </button>
                </div>
                <div class="col-md-4 mb-3">
                    <button class="btn btn-info btn-lg w-100">
                        <i class="fas fa-download me-2"></i>Download Brochure
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Comprehensive Footer -->
    <footer class="text-center text-white py-5">
        <div class="container">
            <div class="row">
                <div class="col-md-4 mb-4">
                    <h5>Placement Management System</h5>
                    <p class="text-white-50">Empowering careers, building futures since 2010. Trusted by educational institutions worldwide.</p>
                </div>
                <div class="col-md-4 mb-4">
                    <h5>Quick Links</h5>
                    <div class="row">
                        <div class="col-6">
                            <a href="#" class="text-white-50 d-block">About Us</a>
                            <a href="#" class="text-white-50 d-block">Contact</a>
                            <a href="#" class="text-white-50 d-block">Privacy Policy</a>
                        </div>
                        <div class="col-6">
                            <a href="#" class="text-white-50 d-block">Terms of Service</a>
                            <a href="#" class="text-white-50 d-block">FAQ</a>
                            <a href="#" class="text-white-50 d-block">Support</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <h5>Connect With Us</h5>
                    <div class="mt-3">
                        <a href="#" class="text-white-50 me-3 fs-4"><i class="fab fa-linkedin"></i></a>
                        <a href="#" class="text-white-50 me-3 fs-4"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="text-white-50 me-3 fs-4"><i class="fab fa-facebook"></i></a>
                        <a href="#" class="text-white-50 fs-4"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
            </div>
            <hr class="my-4" style="border-color: rgba(255,255,255,0.1);">
            <p>&copy; 2024 Placement Management System. All rights reserved. | 🎓 Building Careers, Creating Futures</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function createParticles() {
            const particlesContainer = document.getElementById('particles');
            const particleCount = 80;
            
            for (let i = 0; i < particleCount; i++) {
                const particle = document.createElement('div');
                particle.classList.add('particle');
                
                const size = Math.random() * 10 + 2;
                const left = Math.random() * 100;
                const animationDuration = Math.random() * 20 + 5;
                const animationDelay = Math.random() * 10;
                
                particle.style.width = `${size}px`;
                particle.style.height = `${size}px`;
                particle.style.left = `${left}vw`;
                particle.style.animationDuration = `${animationDuration}s`;
                particle.style.animationDelay = `${animationDelay}s`;
                
                particlesContainer.appendChild(particle);
            }
        }

        function startCountUp() {
            const countElements = document.querySelectorAll('.countup');
            
            countElements.forEach(element => {
                const target = parseFloat(element.getAttribute('data-count'));
                const duration = 3000;
                const step = target / (duration / 16);
                let current = 0;
                
                const timer = setInterval(() => {
                    current += step;
                    if (current >= target) {
                        if (element.getAttribute('data-count').includes('.')) {
                            element.textContent = target.toFixed(1);
                        } else {
                            element.textContent = target;
                        }
                        clearInterval(timer);
                    } else {
                        if (element.getAttribute('data-count').includes('.')) {
                            element.textContent = current.toFixed(1);
                        } else {
                            element.textContent = Math.floor(current);
                        }
                    }
                }, 16);
            });
        }
        function scrollToTop() {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        }

        function scrollToStats() {
            document.getElementById('stats-section').scrollIntoView({ behavior: 'smooth' });
        }

        function scrollToLogin() {
            document.getElementById('login-section').scrollIntoView({ behavior: 'smooth' });
        }

        function showHelp() {
            alert('Need help? Contact our support team at support@help.com or call +91-7847079626');
        }

        document.addEventListener('DOMContentLoaded', function() {
            createParticles();
            setTimeout(startCountUp, 1000);
           
            const skillBars = document.querySelectorAll('.skill-progress');
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        const width = entry.target.style.width;
                        entry.target.style.width = '0%';
                        setTimeout(() => {
                            entry.target.style.width = width;
                        }, 500);
                    }
                });
            });

            skillBars.forEach(bar => observer.observe(bar));

            setInterval(() => {
                const randomStat = document.querySelector('.countup');
                if (randomStat) {
                    randomStat.style.transform = 'scale(1.1)';
                    setTimeout(() => {
                        randomStat.style.transform = 'scale(1)';
                    }, 300);
                }
            }, 5000);
        });
        function updateLiveClock() {
            const now = new Date();
            const timeString = now.toLocaleTimeString('en-US', { 
                hour12: true,
                hour: '2-digit',
                minute: '2-digit',
                second: '2-digit'
            });
            const dateString = now.toLocaleDateString('en-US', {
                weekday: 'long',
                year: 'numeric',
                month: 'long',
                day: 'numeric'
            });
         
            console.log(`Live: ${dateString} | ${timeString}`);
        }

        setInterval(updateLiveClock, 1000);
        updateLiveClock();
    </script>
</body>
</html>