package com.exam.dao;

import com.exam.entity.ExamResult;
import com.exam.entity.Exam;
import com.exam.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ExamResultDAO extends JpaRepository<ExamResult, Long> {
    
    Optional<ExamResult> findByStudentAndExam(User student, Exam exam);
    
    List<ExamResult> findByStudentOrderBySubmissionTimeDesc(User student);
    
    List<ExamResult> findByExamOrderByScoreDesc(Exam exam);
    
    List<ExamResult> findAllByOrderBySubmissionTimeDesc();
}