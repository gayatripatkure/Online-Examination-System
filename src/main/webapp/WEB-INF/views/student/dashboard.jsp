<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard - Online Examination System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-image: url("images/student-examination.jpg");
            
            margin: 0;
            padding: 0;
            background: #f4f4f4;
        }
        .header {
            background: #333;
            color: white;
            padding: 1rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .container {
            max-width: 1200px;
            margin: 20px auto;
            padding: 0 20px;
        }
        .welcome {
            background: white;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .section {
            background: white;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .exams-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        .exam-card {
            border: 1px solid #ddd;
            padding: 20px;
            border-radius: 5px;
            background: #f9f9f9;
        }
        .exam-card.active {
            border-color: #28a745;
            background: #d4edda;
        }
        .exam-card.upcoming {
            border-color: #ffc107;
            background: #fff3cd;
        }
        .exam-title {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 10px;
            color: #333;
        }
        .exam-info {
            color: #666;
            margin-bottom: 15px;
        }
        .btn {
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            display: inline-block;
        }
        .btn:hover {
            background: #5a6fd8;
        }
        .btn-success {
            background: #28a745;
        }
        .btn-success:hover {
            background: #218838;
        }
        .btn-warning {
            background: #ffc107;
            color: #212529;
        }
        .btn-warning:hover {
            background: #e0a800;
        }
        .status-badge {
            padding: 4px 8px;
            border-radius: 3px;
            font-size: 12px;
            font-weight: bold;
        }
        .status-active {
            background: #28a745;
            color: white;
        }
        .status-upcoming {
            background: #ffc107;
            color: #212529;
        }
        .status-completed {
            background: #6c757d;
            color: white;
        }
        .logout {
            color: white;
            text-decoration: none;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #f8f9fa;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Student Dashboard</h1>
        <div>
            <span>Welcome, ${user.fullName}</span>
            <a href="/student/results" class="logout">My Results</a>
            <a href="/logout" class="logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="welcome">
            <h2>Welcome to your Dashboard</h2>
            <p>Take available exams and view your results.</p>
        </div>
        
        <div class="section">
            <h3>Active Exams</h3>
            <c:choose>
                <c:when test="${empty activeExams}">
                    <p>No active exams available at the moment.</p>
                </c:when>
                <c:otherwise>
                    <div class="exams-grid">
                        <c:forEach var="exam" items="${activeExams}">
                            <div class="exam-card active">
                                <div class="exam-title">${exam.title}</div>
                                <div class="exam-info">
                                    <p><strong>Duration:</strong> ${exam.duration} minutes</p>
                                    <p><strong>End Time:</strong> ${exam.endTime}</p>
                                    <p><strong>Description:</strong> ${exam.description}</p>
                                    <span class="status-badge status-active">ACTIVE</span>
                                </div>
                                <a href="/student/exam/${exam.id}" class="btn btn-success">Take Exam</a>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <div class="section">
            <h3>Upcoming Exams</h3>
            <c:choose>
                <c:when test="${empty upcomingExams}">
                    <p>No upcoming exams scheduled.</p>
                </c:when>
                <c:otherwise>
                    <div class="exams-grid">
                        <c:forEach var="exam" items="${upcomingExams}">
                            <div class="exam-card upcoming">
                                <div class="exam-title">${exam.title}</div>
                                <div class="exam-info">
                                    <p><strong>Duration:</strong> ${exam.duration} minutes</p>
                                    <p><strong>Start Time:</strong> ${exam.startTime}</p>
                                    <p><strong>End Time:</strong> ${exam.endTime}</p>
                                    <p><strong>Description:</strong> ${exam.description}</p>
                                    <span class="status-badge status-upcoming">UPCOMING</span>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
        
        <div class="section">
            <h3>Recent Results</h3>
            <c:choose>
                <c:when test="${empty myResults}">
                    <p>No exam results yet. Take an exam to see your results here.</p>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>Exam</th>
                                <th>Score</th>
                                <th>Percentage</th>
                                <th>Date</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="result" items="${myResults}" end="4">
                                <tr>
                                    <td>${result.exam.title}</td>
                                    <td>${result.score}/${result.totalMarks}</td>
                                    <td><fmt:formatNumber value="${result.percentage}" maxFractionDigits="1"/>%</td>
                                    <td>${result.submissionTime}</td>
                                    <td><a href="/student/result/${result.id}" class="btn">View Details</a></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                    <c:if test="${myResults.size() > 5}">
                        <p><a href="/student/results">View all results</a></p>
                    </c:if>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>