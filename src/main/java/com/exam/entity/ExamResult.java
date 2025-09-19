package com.exam.entity;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "exam_results")
public class ExamResult {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne
    @JoinColumn(name = "student_id", nullable = false)
    private User student;
    
    @ManyToOne
    @JoinColumn(name = "exam_id", nullable = false)
    private Exam exam;
    
    @Column(nullable = false)
    private int score;
    
    @Column(nullable = false)
    private int totalMarks;
    
    @Column(nullable = false)
    private LocalDateTime submissionTime;
    
    @Column(nullable = false)
    private int timeTaken; // in minutes
    
    // Constructors
    public ExamResult() {}
    
    public ExamResult(User student, Exam exam, int score, int totalMarks, LocalDateTime submissionTime, int timeTaken) {
        this.student = student;
        this.exam = exam;
        this.score = score;
        this.totalMarks = totalMarks;
        this.submissionTime = submissionTime;
        this.timeTaken = timeTaken;
    }
    
    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }
    
    public User getStudent() { return student; }
    public void setStudent(User student) { this.student = student; }
    
    public Exam getExam() { return exam; }
    public void setExam(Exam exam) { this.exam = exam; }
    
    public int getScore() { return score; }
    public void setScore(int score) { this.score = score; }
    
    public int getTotalMarks() { return totalMarks; }
    public void setTotalMarks(int totalMarks) { this.totalMarks = totalMarks; }
    
    public LocalDateTime getSubmissionTime() { return submissionTime; }
    public void setSubmissionTime(LocalDateTime submissionTime) { this.submissionTime = submissionTime; }
    
    public int getTimeTaken() { return timeTaken; }
    public void setTimeTaken(int timeTaken) { this.timeTaken = timeTaken; }
    
    public double getPercentage() {
        return totalMarks > 0 ? (double) score / totalMarks * 100 : 0;
    }
}