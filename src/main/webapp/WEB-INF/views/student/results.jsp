<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Results - Online Examination System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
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
        .section {
            background: white;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background: #f8f9fa;
            font-weight: bold;
        }
        .btn {
            padding: 8px 16px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 3px;
            font-size: 14px;
        }
        .btn:hover {
            background: #5a6fd8;
        }
        .percentage {
            font-weight: bold;
        }
        .percentage.excellent {
            color: #28a745;
        }
        .percentage.good {
            color: #17a2b8;
        }
        .percentage.average {
            color: #ffc107;
        }
        .percentage.poor {
            color: #dc3545;
        }
        .stats {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 20px;
        }
        .stat-card {
            background: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
        }
        .stat-number {
            font-size: 24px;
            font-weight: bold;
            color: #667eea;
        }
        .logout {
            color: white;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>My Exam Results</h1>
        <div>
            <a href="/student/dashboard" class="logout">Dashboard</a>
            <a href="/logout" class="logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <c:if test="${not empty results}">
            <div class="stats">
                <div class="stat-card">
                    <div class="stat-number">${results.size()}</div>
                    <div>Total Exams Taken</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">
                        <c:set var="totalPercentage" value="0" />
                        <c:forEach var="result" items="${results}">
                            <c:set var="totalPercentage" value="${totalPercentage + result.percentage}" />
                        </c:forEach>
                        <fmt:formatNumber value="${totalPercentage / results.size()}" maxFractionDigits="1"/>%
                    </div>
                    <div>Average Score</div>
                </div>
                <div class="stat-card">
                    <div class="stat-number">
                        <c:set var="excellentCount" value="0" />
                        <c:forEach var="result" items="${results}">
                            <c:if test="${result.percentage >= 80}">
                                <c:set var="excellentCount" value="${excellentCount + 1}" />
                            </c:if>
                        </c:forEach>
                        ${excellentCount}
                    </div>
                    <div>Excellent Scores (80%+)</div>
                </div>
            </div>
        </c:if>
        
        <div class="section">
            <h3>All Results</h3>
            <c:choose>
                <c:when test="${empty results}">
                    <p>No exam results yet. <a href="/student/dashboard">Take an exam</a> to see your results here.</p>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>Exam Title</th>
                                <th>Score</th>
                                <th>Percentage</th>
                                <th>Time Taken</th>
                                <th>Submission Date</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="result" items="${results}">
                                <tr>
                                    <td>${result.exam.title}</td>
                                    <td>${result.score}/${result.totalMarks}</td>
                                    <td>
                                        <span class="percentage 
                                            <c:choose>
                                                <c:when test="${result.percentage >= 80}">excellent</c:when>
                                                <c:when test="${result.percentage >= 60}">good</c:when>
                                                <c:when test="${result.percentage >= 40}">average</c:when>
                                                <c:otherwise>poor</c:otherwise>
                                            </c:choose>">
                                            <fmt:formatNumber value="${result.percentage}" maxFractionDigits="1"/>%
                                        </span>
                                    </td>
                                    <td>${result.timeTaken} minutes</td>
                                    <td>${result.submissionTime}</td>
                                    <td><a href="/student/result/${result.id}" class="btn">View Details</a></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>