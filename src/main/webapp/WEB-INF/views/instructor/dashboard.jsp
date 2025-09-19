<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Instructor Dashboard - Online Examination System</title>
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
        .welcome {
            background: white;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .actions {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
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
        .exams-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }
        .exam-card {
            background: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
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
        .exam-actions {
            display: flex;
            gap: 10px;
        }
        .btn-small {
            padding: 5px 10px;
            font-size: 14px;
        }
        .logout {
            color: white;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Instructor Dashboard</h1>
        <div>
            <span>Welcome, ${user.fullName}</span>
            <a href="/logout" class="logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="welcome">
            <h2>Welcome to your Dashboard</h2>
            <p>Manage your exams, create questions, and view student analytics.</p>
        </div>
        
        <div class="actions">
            <a href="/instructor/create-exam" class="btn">Create New Exam</a>
            <a href="/instructor/analytics" class="btn">View Analytics</a>
        </div>
        
        <h3>Your Exams</h3>
        
        <c:choose>
            <c:when test="${empty exams}">
                <div class="exam-card">
                    <p>No exams created yet. <a href="/instructor/create-exam">Create your first exam</a></p>
                </div>
            </c:when>
            <c:otherwise>
                <div class="exams-grid">
                    <c:forEach var="exam" items="${exams}">
                        <div class="exam-card">
                            <div class="exam-title">${exam.title}</div>
                            <div class="exam-info">
                                <p><strong>Duration:</strong> ${exam.duration} minutes</p>
                                <p><strong>Start:</strong> ${exam.startTime}</p>
                                <p><strong>End:</strong> ${exam.endTime}</p>
                                <p><strong>Description:</strong> ${exam.description}</p>
                            </div>
                            <div class="exam-actions">
                                <a href="/instructor/exam/${exam.id}" class="btn btn-small">View Details</a>
                                <a href="/instructor/exam/${exam.id}/add-question" class="btn btn-small">Add Questions</a>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>