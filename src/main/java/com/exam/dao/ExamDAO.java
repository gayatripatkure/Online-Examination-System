package com.exam.dao;

import com.exam.entity.Exam;
import com.exam.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface ExamDAO extends JpaRepository<Exam, Long> {
    
    List<Exam> findAllByOrderByStartTimeDesc();
    
    List<Exam> findByInstructorOrderByStartTimeDesc(User instructor);
    
    @Query("SELECT e FROM Exam e WHERE e.startTime <= :now AND e.endTime >= :now")
    List<Exam> findActiveExams(@Param("now") LocalDateTime now);
    
    @Query("SELECT e FROM Exam e WHERE e.startTime > :now ORDER BY e.startTime ASC")
    List<Exam> findUpcomingExams(@Param("now") LocalDateTime now);
}