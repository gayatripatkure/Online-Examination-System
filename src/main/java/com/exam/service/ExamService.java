package com.exam.service;

import com.exam.dao.ExamDAO;
import com.exam.dao.QuestionDAO;
import com.exam.entity.Exam;
import com.exam.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

@Service
@Transactional
public class ExamService {
    
    @Autowired
    private ExamDAO examDAO;
    
    @Autowired
    private QuestionDAO questionDAO;
    
    public void createExam(Exam exam) {
        examDAO.save(exam);
    }
    
    public Exam findById(Long id) {
        return examDAO.findById(id).orElse(null);
    }
    
    public List<Exam> getAllExams() {
        return examDAO.findAllByOrderByStartTimeDesc();
    }
    
    public List<Exam> getExamsByInstructor(User instructor) {
        return examDAO.findByInstructorOrderByStartTimeDesc(instructor);
    }
    
    public List<Exam> getActiveExams() {
        return examDAO.findActiveExams(LocalDateTime.now());
    }
    
    public List<Exam> getUpcomingExams() {
        return examDAO.findUpcomingExams(LocalDateTime.now());
    }
    
    public void updateExam(Exam exam) {
        examDAO.save(exam);
    }
    
    public void deleteExam(Long id) {
        examDAO.deleteById(id);
    }
    
    public boolean isExamActive(Exam exam) {
        LocalDateTime now = LocalDateTime.now();
        return now.isAfter(exam.getStartTime()) && now.isBefore(exam.getEndTime());
    }
    
    public boolean canTakeExam(Exam exam) {
        LocalDateTime now = LocalDateTime.now();
        return now.isAfter(exam.getStartTime()) && now.isBefore(exam.getEndTime());
    }
    
    public int getTotalMarks(Exam exam) {
        return questionDAO.getTotalMarksByExam(exam);
    }
}