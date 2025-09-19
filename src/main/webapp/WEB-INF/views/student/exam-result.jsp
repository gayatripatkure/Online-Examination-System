<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exam Result - Online Examination System</title>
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
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            text-align: center;
            margin-bottom: 20px;
        }
        .result-title {
            font-size: 24px;
            margin-bottom: 20px;
            color: #333;
        }
        .score-display {
            font-size: 48px;
            font-weight: bold;
            margin: 20px 0;
        }
        .score-excellent {
            color: #28a745;
        }
        .score-good {
            color: #17a2b8;
        }
        .score-average {
            color: #ffc107;
        }
        .score-poor {
            color: #dc3545;
        }
        .result-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin: 30px 0;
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
            padding: 12px 30px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            display: inline-block;
            margin: 10px;
        }
        .btn:hover {
            background: #5a6fd8;
        }
        .congratulations {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        .logout {
            color: white;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Exam Result</h1>
        <div>
            <a href="/student/dashboard" class="logout">Dashboard</a>
            <a href="/logout" class="logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <c:choose>
            <c:when test="${result.percentage >= 80}">
                <div class="congratulations">
                    <h2>🎉 Congratulations!</h2>
                    <p>Excellent performance! You scored <fmt:formatNumber value="${result.percentage}" maxFractionDigits="1"/>% in ${exam.title}.</p>
                </div>
            </c:when>
            <c:when test="${result.percentage >= 60}">
                <div class="congratulations">
                    <h2>👍 Well Done!</h2>
                    <p>Good job! You scored <fmt:formatNumber value="${result.percentage}" maxFractionDigits="1"/>% in ${exam.title}.</p>
                </div>
            </c:when>
        </c:choose>
        
        <div class="result-card">
            <div class="result-title">Your Result for: ${exam.title}</div>
            
            <div class="score-display 
                <c:choose>
                    <c:when test="${result.percentage >= 80}">score-excellent</c:when>
                    <c:when test="${result.percentage >= 60}">score-good</c:when>
                    <c:when test="${result.percentage >= 40}">score-average</c:when>
                    <c:otherwise>score-poor</c:otherwise>
                </c:choose>">
                <fmt:formatNumber value="${result.percentage}" maxFractionDigits="1"/>%
            </div>
            
            <div class="result-details">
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
                    <div class="detail-value">${exam.duration} minutes</div>
                </div>
                
                <div class="detail-item">
                    <div class="detail-label">Submission Time</div>
                    <div class="detail-value">${result.submissionTime}</div>
                </div>
            </div>
            
            <div>
                <a href="/student/dashboard" class="btn">Back to Dashboard</a>
                <a href="/student/results" class="btn">View All Results</a>
            </div>
        </div>
    </div>
</body>
</html>