package com.exam.service;

import com.exam.dao.QuestionDAO;
import com.exam.entity.Question;
import com.exam.entity.Exam;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class QuestionService {
    
    @Autowired
    private QuestionDAO questionDAO;
    
    public void addQuestion(Question question) {
        questionDAO.save(question);
    }
    
    public Question findById(Long id) {
        return questionDAO.findById(id).orElse(null);
    }
    
    public List<Question> getQuestionsByExam(Exam exam) {
        return questionDAO.findByExam(exam);
    }
    
    public List<Question> getAllQuestions() {
        return questionDAO.findAll();
    }
    
    public void updateQuestion(Question question) {
        questionDAO.save(question);
    }
    
    public void deleteQuestion(Long id) {
        questionDAO.deleteById(id);
    }
    
    public int calculateScore(List<Question> questions, String[] answers) {
        int score = 0;
        for (int i = 0; i < questions.size() && i < answers.length; i++) {
            Question question = questions.get(i);
            String studentAnswer = answers[i];
            if (studentAnswer != null && studentAnswer.equals(question.getCorrectAnswer())) {
                score += question.getMarks();
            }
        }
        return score;
    }
    
    public int getTotalMarks(Exam exam) {
        return questionDAO.getTotalMarksByExam(exam);
    }
}