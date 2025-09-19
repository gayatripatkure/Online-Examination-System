<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Question - Online Examination System</title>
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
        .form-container {
            background: white;
            padding: 30px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-weight: bold;
        }
        input[type="text"], input[type="number"], textarea, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
            resize: vertical;
        }
        .options-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }
        .btn {
            padding: 12px 30px;
            background: #667eea;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            margin-right: 10px;
        }
        .btn:hover {
            background: #5a6fd8;
        }
        .btn-secondary {
            background: #6c757d;
        }
        .btn-secondary:hover {
            background: #5a6268;
        }
        .logout {
            color: white;
            text-decoration: none;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1>Add Question to: ${exam.title}</h1>
        <div>
            <a href="/instructor/exam/${exam.id}" class="logout">Back to Exam</a>
            <a href="/logout" class="logout">Logout</a>
        </div>
    </div>
    
    <div class="container">
        <div class="form-container">
            <h2>Question Details</h2>
            
            <form method="post" action="/instructor/exam/${exam.id}/add-question">
                <div class="form-group">
                    <label for="questionText">Question:</label>
                    <textarea id="questionText" name="questionText" required placeholder="Enter your question here..."></textarea>
                </div>
                
                <div class="options-grid">
                    <div class="form-group">
                        <label for="optionA">Option A:</label>
                        <input type="text" id="optionA" name="optionA" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="optionB">Option B:</label>
                        <input type="text" id="optionB" name="optionB" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="optionC">Option C:</label>
                        <input type="text" id="optionC" name="optionC" required>
                    </div>
                    
                    <div class="form-group">
                        <label for="optionD">Option D:</label>
                        <input type="text" id="optionD" name="optionD" required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="correctAnswer">Correct Answer:</label>
                    <select id="correctAnswer" name="correctAnswer" required>
                        <option value="">Select correct answer</option>
                        <option value="A">A</option>
                        <option value="B">B</option>
                        <option value="C">C</option>
                        <option value="D">D</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="marks">Marks:</label>
                    <input type="number" id="marks" name="marks" min="1" required>
                </div>
                
                <div>
                    <button type="submit" class="btn">Add Question</button>
                    <a href="/instructor/exam/${exam.id}" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>