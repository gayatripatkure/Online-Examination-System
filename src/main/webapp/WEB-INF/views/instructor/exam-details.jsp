<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Exam Details - Online Examination System</title>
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
        .exam-info {
            background: white;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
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
        .section {
            background: white;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .btn {
            padding: 10px 20px;
            background: #667eea;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            display: inline-block;
            margin-right: 10px;
        }
        .btn:hover {
            background: #5a6fd8;
        }
        .question-item {
            border: 1px solid #ddd;
            padding: 15px;
            margin-bottom: 10px;
            border-radius: 5px;
        }
        .question-text {
            font-weight: bold;
            margin-bottom: 10px;
        }
        .options {
            margin-left: 20px;
        }
        .correct-answer {
            color: green;
            font-weight: bold;
        }
        .result-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px;
            border-bottom: 1px solid #eee;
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
        <h1>Exam Details: ${exam.title}</h1>
        <div>
            <a href="/instructor/dashboard" class="logout">Back to Dashboard</a>
            <a href="/logout" class="logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="exam-info">
            <h2>${exam.title}</h2>
            <p><strong>Description:</strong> ${exam.description}</p>
            <p><strong>Duration:</strong> ${exam.duration} minutes</p>
            <p><strong>Start Time:</strong> ${exam.startTime}</p>
            <p><strong>End Time:</strong> ${exam.endTime}</p>
        </div>
        
        <div class="stats">
            <div class="stat-card">
                <div class="stat-number">${questions.size()}</div>
                <div>Total Questions</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${totalMarks}</div>
                <div>Total Marks</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${results.size()}</div>
                <div>Students Attempted</div>
            </div>
            <div class="stat-card">
                <div class="stat-number"><fmt:formatNumber value="${averageScore}" maxFractionDigits="1"/>%</div>
                <div>Average Score</div>
            </div>
        </div>
        
        <div class="section">
            <h3>Actions</h3>
            <a href="/instructor/exam/${exam.id}/add-question" class="btn">Add Question</a>
        </div>
        
        <div class="section">
            <h3>Questions (${questions.size()})</h3>
            <c:choose>
                <c:when test="${empty questions}">
                    <p>No questions added yet. <a href="/instructor/exam/${exam.id}/add-question">Add your first question</a></p>
                </c:when>
                <c:otherwise>
                    <c:forEach var="question" items="${questions}" varStatus="status">
                        <div class="question-item">
                            <div class="question-text">${status.index + 1}. ${question.questionText}</div>
                            <div class="options">
                                <div>A) ${question.optionA}</div>
                                <div>B) ${question.optionB}</div>
                                <div>C) ${question.optionC}</div>
                                <div>D) ${question.optionD}</div>
                                <div class="correct-answer">Correct Answer: ${question.correctAnswer} (${question.marks} marks)</div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
        
        <div class="section">
            <h3>Student Results (${results.size()})</h3>
            <c:choose>
                <c:when test="${empty results}">
                    <p>No students have taken this exam yet.</p>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>Student Name</th>
                                <th>Score</th>
                                <th>Percentage</th>
                                <th>Time Taken</th>
                                <th>Submission Time</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="result" items="${results}">
                                <tr>
                                    <td>${result.student.fullName}</td>
                                    <td>${result.score}/${result.totalMarks}</td>
                                    <td><fmt:formatNumber value="${result.percentage}" maxFractionDigits="1"/>%</td>
                                    <td>${result.timeTaken} minutes</td>
                                    <td>${result.submissionTime}</td>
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