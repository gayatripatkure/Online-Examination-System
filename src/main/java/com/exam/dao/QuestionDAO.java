package com.exam.dao;

import com.exam.entity.Question;
import com.exam.entity.Exam;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface QuestionDAO extends JpaRepository<Question, Long> {
    
    List<Question> findByExam(Exam exam);
    
    @Query("SELECT COALESCE(SUM(q.marks), 0) FROM Question q WHERE q.exam = :exam")
    int getTotalMarksByExam(@Param("exam") Exam exam);
}