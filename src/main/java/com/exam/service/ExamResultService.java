package com.exam.service;

import com.exam.dao.ExamResultDAO;
import com.exam.entity.ExamResult;
import com.exam.entity.Exam;
import com.exam.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class ExamResultService {
    
    @Autowired
    private ExamResultDAO examResultDAO;
    
    public void saveResult(ExamResult result) {
        examResultDAO.save(result);
    }
    
    public ExamResult findById(Long id) {
        return examResultDAO.findById(id).orElse(null);
    }
    
    public ExamResult findByStudentAndExam(User student, Exam exam) {
        return examResultDAO.findByStudentAndExam(student, exam).orElse(null);
    }
    
    public List<ExamResult> getResultsByStudent(User student) {
        return examResultDAO.findByStudentOrderBySubmissionTimeDesc(student);
    }
    
    public List<ExamResult> getResultsByExam(Exam exam) {
        return examResultDAO.findByExamOrderByScoreDesc(exam);
    }
    
    public List<ExamResult> getAllResults() {
        return examResultDAO.findAllByOrderBySubmissionTimeDesc();
    }
    
    public void updateResult(ExamResult result) {
        examResultDAO.save(result);
    }
    
    public void deleteResult(Long id) {
        examResultDAO.deleteById(id);
    }
    
    public boolean hasStudentTakenExam(User student, Exam exam) {
        return examResultDAO.findByStudentAndExam(student, exam).isPresent();
    }
    
    public double getAverageScore(Exam exam) {
        List<ExamResult> results = examResultDAO.findByExamOrderByScoreDesc(exam);
        if (results.isEmpty()) {
            return 0.0;
        }
        
        double totalPercentage = 0.0;
        for (ExamResult result : results) {
            totalPercentage += result.getPercentage();
        }
        
        return totalPercentage / results.size();
    }
}