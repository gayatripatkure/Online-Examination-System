package com.exam.controller;

import com.exam.entity.Exam;
import com.exam.entity.Question;
import com.exam.entity.User;
import com.exam.entity.ExamResult;
import com.exam.service.ExamService;
import com.exam.service.QuestionService;
import com.exam.service.ExamResultService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.HttpServletRequest;
import java.time.LocalDateTime;
import java.util.List;

@Controller
@RequestMapping("/student")
public class StudentController {
    
    @Autowired
    private ExamService examService;
    
    @Autowired
    private QuestionService questionService;
    
    @Autowired
    private ExamResultService examResultService;
    
    @RequestMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"STUDENT".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        List<Exam> activeExams = examService.getActiveExams();
        List<Exam> upcomingExams = examService.getUpcomingExams();
        List<ExamResult> myResults = examResultService.getResultsByStudent(user);
        
        model.addAttribute("activeExams", activeExams);
        model.addAttribute("upcomingExams", upcomingExams);
        model.addAttribute("myResults", myResults);
        model.addAttribute("user", user);
        
        return "student/dashboard";
    }
    
    @RequestMapping("/exam/{id}")
    public String takeExam(@PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"STUDENT".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        Exam exam = examService.findById(id);
        if (exam == null) {
            return "redirect:/student/dashboard";
        }
        
        // Check if student has already taken this exam
        if (examResultService.hasStudentTakenExam(user, exam)) {
            model.addAttribute("error", "You have already taken this exam.");
            return "redirect:/student/dashboard";
        }
        
        // Check if exam is active
        if (!examService.canTakeExam(exam)) {
            model.addAttribute("error", "This exam is not currently available.");
            return "redirect:/student/dashboard";
        }
        
        List<Question> questions = questionService.getQuestionsByExam(exam);
        
        model.addAttribute("exam", exam);
        model.addAttribute("questions", questions);
        model.addAttribute("totalMarks", questionService.getTotalMarks(exam));
        
        return "student/take-exam";
    }
    
    @PostMapping("/exam/{id}/submit")
    public String submitExam(@PathVariable Long id,
                            @RequestParam(required = false) Integer timeTaken,
                            HttpSession session,
                            HttpServletRequest request,
                            Model model) {
        
        User user = (User) session.getAttribute("user");
        if (user == null || !"STUDENT".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        Exam exam = examService.findById(id);
        if (exam == null) {
            return "redirect:/student/dashboard";
        }
        
        // Check if student has already taken this exam
        if (examResultService.hasStudentTakenExam(user, exam)) {
            return "redirect:/student/dashboard";
        }
        
        List<Question> questions = questionService.getQuestionsByExam(exam);
        
        // Extract answers from request parameters
        String[] answers = new String[questions.size()];
        for (int i = 0; i < questions.size(); i++) {
            String answer = request.getParameter("answer_" + i);
            answers[i] = answer; // Can be null if not answered
        }
        
        int score = questionService.calculateScore(questions, answers);
        int totalMarks = questionService.getTotalMarks(exam);
        int actualTimeTaken = (timeTaken != null) ? timeTaken : 0;
        
        ExamResult result = new ExamResult(user, exam, score, totalMarks, LocalDateTime.now(), actualTimeTaken);
        examResultService.saveResult(result);
        
        model.addAttribute("result", result);
        model.addAttribute("exam", exam);
        
        return "student/exam-result";
    }
    
    @RequestMapping("/results")
    public String viewResults(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"STUDENT".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        List<ExamResult> results = examResultService.getResultsByStudent(user);
        model.addAttribute("results", results);
        model.addAttribute("user", user);
        
        return "student/results";
    }
    
    @RequestMapping("/result/{id}")
    public String viewResult(@PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"STUDENT".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        ExamResult result = examResultService.findById(id);
        if (result == null || !result.getStudent().getId().equals(user.getId())) {
            return "redirect:/student/results";
        }
        
        model.addAttribute("result", result);
        return "student/result-details";
    }
}