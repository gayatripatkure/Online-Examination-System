<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Analytics - Online Examination System</title>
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
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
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
            font-size: 32px;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 5px;
        }
        .stat-label {
            color: #666;
            font-size: 14px;
        }
        .exam-analytics {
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
        .exam-title {
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 15px;
            color: #333;
        }
        .metric {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            padding: 5px 0;
            border-bottom: 1px solid #eee;
        }
        .metric:last-child {
            border-bottom: none;
        }
        .metric-label {
            color: #666;
        }
        .metric-value {
            font-weight: bold;
            color: #333;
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
        .logout {
            color: white;
            text-decoration: none;
        }
        .chart-placeholder {
            background: #f8f9fa;
            border: 2px dashed #dee2e6;
            padding: 40px;
            text-align: center;
            color: #6c757d;
            border-radius: 5px;
            margin: 20px 0;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Analytics Dashboard</h1>
        <div>
            <a href="/instructor/dashboard" class="logout">Dashboard</a>
            <a href="/logout" class="logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number">${exams.size()}</div>
                <div class="stat-label">Total Exams Created</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-number">
                    <c:set var="totalStudents" value="0" />
                    <c:forEach var="exam" items="${exams}">
                        <c:set var="totalStudents" value="${totalStudents + exam.results.size()}" />
                    </c:forEach>
                    ${totalStudents}
                </div>
                <div class="stat-label">Total Student Attempts</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-number">
                    <c:set var="totalQuestions" value="0" />
                    <c:forEach var="exam" items="${exams}">
                        <c:set var="totalQuestions" value="${totalQuestions + exam.questions.size()}" />
                    </c:forEach>
                    ${totalQuestions}
                </div>
                <div class="stat-label">Total Questions Created</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-number">${exams.size()}</div>
                <div class="stat-label">Total Exams</div>
            </div>
        </div>
        

        
        <div class="section">
            <h3>Individual Exam Analytics</h3>
            <c:choose>
                <c:when test="${empty exams}">
                    <p>No exams created yet. <a href="/instructor/create-exam">Create your first exam</a> to see analytics.</p>
                </c:when>
                <c:otherwise>
                    <div class="exam-analytics">
                        <c:forEach var="exam" items="${exams}">
                            <div class="exam-card">
                                <div class="exam-title">${exam.title}</div>
                                
                                <div class="metric">
                                    <span class="metric-label">Students Attempted:</span>
                                    <span class="metric-value">${exam.results.size()}</span>
                                </div>
                                
                                <div class="metric">
                                    <span class="metric-label">Total Questions:</span>
                                    <span class="metric-value">${exam.questions.size()}</span>
                                </div>
                                
                                <div class="metric">
                                    <span class="metric-label">Average Score:</span>
                                    <span class="metric-value">
                                        <c:choose>
                                            <c:when test="${not empty exam.results}">
                                                <c:set var="totalPercentage" value="0" />
                                                <c:forEach var="result" items="${exam.results}">
                                                    <c:set var="totalPercentage" value="${totalPercentage + result.percentage}" />
                                                </c:forEach>
                                                <fmt:formatNumber value="${totalPercentage / exam.results.size()}" maxFractionDigits="1"/>%
                                            </c:when>
                                            <c:otherwise>N/A</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                                
                                <div class="metric">
                                    <span class="metric-label">Highest Score:</span>
                                    <span class="metric-value">
                                        <c:choose>
                                            <c:when test="${not empty exam.results}">
                                                <c:set var="highestScore" value="0" />
                                                <c:forEach var="result" items="${exam.results}">
                                                    <c:if test="${result.percentage > highestScore}">
                                                        <c:set var="highestScore" value="${result.percentage}" />
                                                    </c:if>
                                                </c:forEach>
                                                <fmt:formatNumber value="${highestScore}" maxFractionDigits="1"/>%
                                            </c:when>
                                            <c:otherwise>N/A</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                                
                                <div class="metric">
                                    <span class="metric-label">Status:</span>
                                    <span class="metric-value">Active</span>
                                </div>
                                
                                <div style="margin-top: 15px;">
                                    <a href="/instructor/exam/${exam.id}" class="btn">View Details</a>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>