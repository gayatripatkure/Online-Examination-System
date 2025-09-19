<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Result Details - Online Examination System</title>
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
            max-width: 800px;
            margin: 20px auto;
            padding: 0 20px;
        }
        .result-card {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
        .score-display {
            font-size: 48px;
            font-weight: bold;
            text-align: center;
            margin: 20px 0;
        }
        .score-excellent { color: #28a745; }
        .score-good { color: #17a2b8; }
        .score-average { color: #ffc107; }
        .score-poor { color: #dc3545; }
        .details-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin: 20px 0;
        }
        .detail-item {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 5px;
        }
        .detail-label {
            font-weight: bold;
            color: #666;
            font-size: 14px;
        }
        .detail-value {
            font-size: 18px;
            color: #333;
            margin-top: 5px;
        }
        .btn {
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            display: inline-block;
            margin: 10px 5px;
        }
        .btn:hover {
            background: #5a6fd8;
        }
        .logout {
            color: white;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Result Details</h1>
        <div>
            <a href="/student/results" class="logout">Back to Results</a>
            <a href="/logout" class="logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="result-card">
            <h2>Exam: ${result.exam.title}</h2>
            
            <div class="score-display 
                <c:choose>
                    <c:when test="${result.percentage >= 80}">score-excellent</c:when>
                    <c:when test="${result.percentage >= 60}">score-good</c:when>
                    <c:when test="${result.percentage >= 40}">score-average</c:when>
                    <c:otherwise>score-poor</c:otherwise>
                </c:choose>">
                <fmt:formatNumber value="${result.percentage}" maxFractionDigits="1"/>%
            </div>
            
            <div class="details-grid">
                <div class="detail-item">
                    <div class="detail-label">Score</div>
                    <div class="detail-value">${result.score} / ${result.totalMarks}</div>
                </div>
                
                <div class="detail-item">
                    <div class="detail-label">Time Taken</div>
                    <div class="detail-value">${result.timeTaken} minutes</div>
                </div>
                
                <div class="detail-item">
                    <div class="detail-label">Exam Duration</div>
                    <div class="detail-value">${result.exam.duration} minutes</div>
                </div>
                
                <div class="detail-item">
                    <div class="detail-label">Submission Time</div>
                    <div class="detail-value">${result.submissionTime}</div>
                </div>
            </div>
            
            <div style="text-align: center;">
                <a href="/student/results" class="btn">Back to All Results</a>
                <a href="/student/dashboard" class="btn">Dashboard</a>
            </div>
        </div>
    </div>
</body>
</html>