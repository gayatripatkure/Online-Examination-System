package com.exam;

import com.exam.dao.*;
import com.exam.entity.*;
import com.exam.service.*;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@SpringBootTest
@ActiveProfiles("test")
@Transactional
public class ApplicationTest {

    @Autowired
    private UserService userService;
    
    @Autowired
    private ExamService examService;
    
    @Autowired
    private QuestionService questionService;
    
    @Autowired
    private ExamResultService examResultService;

    @Test
    public void testCompleteWorkflow() {
        // Test user creation
        User instructor = new User("testinstructor", "password", "test@example.com", "INSTRUCTOR", "Test Instructor");
        userService.registerUser(instructor);
        assertNotNull(instructor.getId());

        User student = new User("teststudent", "password", "student@example.com", "STUDENT", "Test Student");
        userService.registerUser(student);
        assertNotNull(student.getId());

        // Test authentication
        User authUser = userService.authenticateUser("testinstructor", "password");
        assertNotNull(authUser);
        assertEquals("INSTRUCTOR", authUser.getRole());

        // Test exam creation
        Exam exam = new Exam("Test Exam", "Test Description", 60, 
                           LocalDateTime.now(), LocalDateTime.now().plusHours(2), instructor);
        examService.createExam(exam);
        assertNotNull(exam.getId());

        // Test question creation
        Question question = new Question("What is 2+2?", "3", "4", "5", "6", "B", 5, exam);
        questionService.addQuestion(question);
        assertNotNull(question.getId());

        // Test question retrieval
        List<Question> questions = questionService.getQuestionsByExam(exam);
        assertEquals(1, questions.size());

        // Test exam result
        ExamResult result = new ExamResult(student, exam, 5, 5, LocalDateTime.now(), 30);
        examResultService.saveResult(result);
        assertNotNull(result.getId());

        // Test result retrieval
        List<ExamResult> results = examResultService.getResultsByExam(exam);
        assertEquals(1, results.size());
        assertEquals(100.0, results.get(0).getPercentage());
    }

    @Test
    public void testScoreCalculation() {
        // Create test data
        User instructor = new User("instructor", "password", "test@example.com", "INSTRUCTOR", "Instructor");
        userService.registerUser(instructor);

        Exam exam = new Exam("Math Test", "Basic Math", 30, 
                           LocalDateTime.now(), LocalDateTime.now().plusHours(1), instructor);
        examService.createExam(exam);

        Question q1 = new Question("2+2=?", "3", "4", "5", "6", "B", 10, exam);
        Question q2 = new Question("3+3=?", "5", "6", "7", "8", "B", 10, exam);
        questionService.addQuestion(q1);
        questionService.addQuestion(q2);

        List<Question> questions = questionService.getQuestionsByExam(exam);
        
        // Test correct answers
        String[] correctAnswers = {"B", "B"};
        int score = questionService.calculateScore(questions, correctAnswers);
        assertEquals(20, score);

        // Test partial correct answers
        String[] partialAnswers = {"B", "A"};
        score = questionService.calculateScore(questions, partialAnswers);
        assertEquals(10, score);

        // Test no correct answers
        String[] wrongAnswers = {"A", "A"};
        score = questionService.calculateScore(questions, wrongAnswers);
        assertEquals(0, score);
    }
}