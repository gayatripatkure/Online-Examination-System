<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Take Exam: ${exam.title} - Online Examination System</title>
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
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            z-index: 1000;
        }
        .timer {
            font-size: 18px;
            font-weight: bold;
            color: #ffc107;
        }
        .container {
            max-width: 800px;
            margin: 80px auto 20px;
            padding: 0 20px;
        }
        .exam-info {
            background: white;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .question-container {
            background: white;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        .question-number {
            background: #667eea;
            color: white;
            padding: 5px 10px;
            border-radius: 3px;
            display: inline-block;
            margin-bottom: 15px;
        }
        .question-text {
            font-size: 16px;
            margin-bottom: 20px;
            line-height: 1.5;
        }
        .options {
            margin-left: 20px;
        }
        .option {
            margin-bottom: 10px;
        }
        .option input[type="radio"] {
            margin-right: 10px;
        }
        .option label {
            cursor: pointer;
            display: block;
            padding: 10px;
            border-radius: 3px;
            transition: background 0.2s;
        }
        .option label:hover {
            background: #f8f9fa;
        }
        .submit-section {
            background: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            text-align: center;
        }
        .btn {
            padding: 12px 30px;
            background: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn:hover {
            background: #218838;
        }
        .warning {
            color: #dc3545;
            margin-bottom: 15px;
        }
        .progress {
            background: #e9ecef;
            border-radius: 3px;
            height: 20px;
            margin-bottom: 20px;
        }
        .progress-bar {
            background: #667eea;
            height: 100%;
            border-radius: 3px;
            transition: width 0.3s;
        }
    </style>
    <script>
        let timeLeft = ${exam.duration} * 60; // Convert minutes to seconds
        let startTime = new Date().getTime();
        
        function updateTimer() {
            const minutes = Math.floor(timeLeft / 60);
            const seconds = timeLeft % 60;
            document.getElementById('timer').textContent = 
                minutes.toString().padStart(2, '0') + ':' + seconds.toString().padStart(2, '0');
            
            if (timeLeft <= 0) {
                alert('Time is up! Submitting exam automatically.');
                document.getElementById('examForm').submit();
                return;
            }
            
            timeLeft--;
        }
        
        function submitExam() {
            const timeTaken = Math.floor((new Date().getTime() - startTime) / 60000); // Convert to minutes
            document.getElementById('timeTaken').value = timeTaken;
            
            if (confirm('Are you sure you want to submit the exam? You cannot change your answers after submission.')) {
                document.getElementById('examForm').submit();
            }
        }
        
        function updateAnswer(questionIndex, answer) {
            document.getElementById('hiddenAnswer_' + questionIndex).value = answer;
            updateProgress();
        }
        
        function updateProgress() {
            const totalQuestions = ${questions.size()};
            const answeredQuestions = document.querySelectorAll('input[type="radio"]:checked').length;
            const progress = (answeredQuestions / totalQuestions) * 100;
            document.getElementById('progressBar').style.width = progress + '%';
            document.getElementById('progressText').textContent = 
                answeredQuestions + ' of ' + totalQuestions + ' questions answered';
        }
        
        window.onload = function() {
            setInterval(updateTimer, 1000);
            
            // Add event listeners to radio buttons
            const radioButtons = document.querySelectorAll('input[type="radio"]');
            radioButtons.forEach(radio => {
                radio.addEventListener('change', updateProgress);
            });
            
            updateProgress();
        };
        
        // Prevent page refresh/back button
        window.addEventListener('beforeunload', function(e) {
            e.preventDefault();
            e.returnValue = '';
        });
    </script>
</head>
<body>
    <div class="header">
        <h1>Exam: ${exam.title}</h1>
        <div class="timer" id="timer">00:00</div>
    </div>
    
    <div class="container">
        <div class="exam-info">
            <h2>${exam.title}</h2>
            <p><strong>Description:</strong> ${exam.description}</p>
            <p><strong>Duration:</strong> ${exam.duration} minutes</p>
            <p><strong>Total Marks:</strong> ${totalMarks}</p>
            
            <div class="progress">
                <div class="progress-bar" id="progressBar" style="width: 0%"></div>
            </div>
            <div id="progressText">0 of ${questions.size()} questions answered</div>
        </div>
        
        <form id="examForm" method="post" action="/student/exam/${exam.id}/submit">
            <input type="hidden" id="timeTaken" name="timeTaken" value="0">
            
            <!-- Hidden inputs for answers -->
            <c:forEach var="question" items="${questions}" varStatus="status">
                <input type="hidden" id="hiddenAnswer_${status.index}" name="answer_${status.index}" value="">
            </c:forEach>
            
            <c:forEach var="question" items="${questions}" varStatus="status">
                <div class="question-container">
                    <div class="question-number">Question ${status.index + 1}</div>
                    <div class="question-text">${question.questionText}</div>
                    <div class="options">
                        <div class="option">
                            <input type="radio" id="q${status.index}_a" name="question_${status.index}" value="A" onchange="updateAnswer(${status.index}, 'A')">
                            <label for="q${status.index}_a">A) ${question.optionA}</label>
                        </div>
                        <div class="option">
                            <input type="radio" id="q${status.index}_b" name="question_${status.index}" value="B" onchange="updateAnswer(${status.index}, 'B')">
                            <label for="q${status.index}_b">B) ${question.optionB}</label>
                        </div>
                        <div class="option">
                            <input type="radio" id="q${status.index}_c" name="question_${status.index}" value="C" onchange="updateAnswer(${status.index}, 'C')">
                            <label for="q${status.index}_c">C) ${question.optionC}</label>
                        </div>
                        <div class="option">
                            <input type="radio" id="q${status.index}_d" name="question_${status.index}" value="D" onchange="updateAnswer(${status.index}, 'D')">
                            <label for="q${status.index}_d">D) ${question.optionD}</label>
                        </div>
                    </div>
                </div>
            </c:forEach>
            
            <div class="submit-section">
                <div class="warning">
                    <strong>Warning:</strong> Once you submit the exam, you cannot change your answers.
                </div>
                <button type="button" onclick="submitExam()" class="btn">Submit Exam</button>
            </div>
        </form>
    </div>
</body>
</html>