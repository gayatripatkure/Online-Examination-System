-- Create database
CREATE DATABASE IF NOT EXISTS new_exam;
USE new_exam;

-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create exams table
CREATE TABLE IF NOT EXISTS exams (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    duration INT NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    instructor_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (instructor_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Create questions table
CREATE TABLE IF NOT EXISTS questions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a VARCHAR(500) NOT NULL,
    option_b VARCHAR(500) NOT NULL,
    option_c VARCHAR(500) NOT NULL,
    option_d VARCHAR(500) NOT NULL,
    correct_answer CHAR(1) NOT NULL,
    marks INT NOT NULL,
    exam_id BIGINT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE
);

-- Create exam_results table
CREATE TABLE IF NOT EXISTS exam_results (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    student_id BIGINT NOT NULL,
    exam_id BIGINT NOT NULL,
    score INT NOT NULL,
    total_marks INT NOT NULL,
    submission_time DATETIME NOT NULL,
    time_taken INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (exam_id) REFERENCES exams(id) ON DELETE CASCADE,
    UNIQUE KEY unique_student_exam (student_id, exam_id)
);

-- Insert sample data
-- Sample instructor
INSERT INTO users (username, password, email, role, full_name) VALUES 
('instructor1', 'password123', 'instructor@example.com', 'INSTRUCTOR', 'John Instructor');

-- Sample students
INSERT INTO users (username, password, email, role, full_name) VALUES 
('student1', 'password123', 'student1@example.com', 'STUDENT', 'Alice Student'),
('student2', 'password123', 'student2@example.com', 'STUDENT', 'Bob Student'),
('student3', 'password123', 'student3@example.com', 'STUDENT', 'Charlie Student');

-- Sample exam
INSERT INTO exams (title, description, duration, start_time, end_time, instructor_id) VALUES 
('Java Basics Quiz', 'A basic quiz on Java programming fundamentals', 30, 
 '2024-01-01 10:00:00', '2024-12-31 23:59:59', 1);

-- Sample questions
INSERT INTO questions (question_text, option_a, option_b, option_c, option_d, correct_answer, marks, exam_id) VALUES 
('What is the main method signature in Java?', 
 'public static void main(String args[])', 
 'public void main(String args[])', 
 'static void main(String args[])', 
 'public main(String args[])', 
 'A', 5, 1),

('Which of the following is NOT a Java primitive data type?', 
 'int', 
 'String', 
 'boolean', 
 'char', 
 'B', 5, 1),

('What does JVM stand for?', 
 'Java Virtual Machine', 
 'Java Variable Method', 
 'Java Verified Module', 
 'Java Version Manager', 
 'A', 5, 1);

-- Show tables
SHOW TABLES;

-- Show sample data
SELECT 'Users:' as Info;
SELECT * FROM users;

SELECT 'Exams:' as Info;
SELECT * FROM exams;

SELECT 'Questions:' as Info;
SELECT * FROM questions;