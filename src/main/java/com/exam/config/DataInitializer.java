package com.exam.config;

import com.exam.entity.User;
import com.exam.entity.Exam;
import com.exam.entity.Question;
import com.exam.dao.UserDAO;
import com.exam.dao.ExamDAO;
import com.exam.dao.QuestionDAO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;

@Component
public class DataInitializer implements CommandLineRunner {
    
    @Autowired
    private UserDAO userDAO;
    
    @Autowired
    private ExamDAO examDAO;
    
    @Autowired
    private QuestionDAO questionDAO;
    
    @Override
    public void run(String... args) throws Exception {
        // Check if data already exists
        if (userDAO.count() > 0) {
            return; // Data already initialized
        }
        
        // Create sample instructor
        User instructor = new User("instructor1", "password123", "instructor@example.com", "INSTRUCTOR", "John Instructor");
        userDAO.save(instructor);
        
        // Create sample students
        User student1 = new User("student1", "password123", "student1@example.com", "STUDENT", "Alice Student");
        User student2 = new User("student2", "password123", "student2@example.com", "STUDENT", "Bob Student");
        User student3 = new User("student3", "password123", "student3@example.com", "STUDENT", "Charlie Student");
        
        userDAO.save(student1);
        userDAO.save(student2);
        userDAO.save(student3);
        
        // Create sample exam
        Exam exam = new Exam("Java Basics Quiz", "A basic quiz on Java programming fundamentals", 30, 
                           LocalDateTime.now().minusDays(1), LocalDateTime.now().plusDays(30), instructor);
        examDAO.save(exam);
        
        // Create sample questions
        Question q1 = new Question("What is the main method signature in Java?", 
                                 "public static void main(String args[])", 
                                 "public void main(String args[])", 
                                 "static void main(String args[])", 
                                 "public main(String args[])", 
                                 "A", 5, exam);
        
        Question q2 = new Question("Which of the following is NOT a Java primitive data type?", 
                                 "int", "String", "boolean", "char", "B", 5, exam);
        
        Question q3 = new Question("What does JVM stand for?", 
                                 "Java Virtual Machine", "Java Variable Method", 
                                 "Java Verified Module", "Java Version Manager", "A", 5, exam);
        
        questionDAO.save(q1);
        questionDAO.save(q2);
        questionDAO.save(q3);
        
        System.out.println("=================================");
        System.out.println("✅ Online Examination System Ready!");
        System.out.println("=================================");
        System.out.println("🎓 INSTRUCTOR LOGIN:");
        System.out.println("   Username: instructor1");
        System.out.println("   Password: password123");
        System.out.println("👨‍🎓 STUDENT LOGIN:");
        System.out.println("   Username: student1");
        System.out.println("   Password: password123");
        System.out.println("=================================");
        System.out.println("🌐 Application: http://localhost:8080");
        System.out.println("=================================");
    }
}