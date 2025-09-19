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
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@Controller
@RequestMapping("/instructor")
public class InstructorController {
    
    @Autowired
    private ExamService examService;
    
    @Autowired
    private QuestionService questionService;
    
    @Autowired
    private ExamResultService examResultService;
    
    @RequestMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"INSTRUCTOR".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        List<Exam> exams = examService.getExamsByInstructor(user);
        model.addAttribute("exams", exams);
        model.addAttribute("user", user);
        
        return "instructor/dashboard";
    }
    
    @RequestMapping("/create-exam")
    public String createExamPage(HttpSession session) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"INSTRUCTOR".equals(user.getRole())) {
            return "redirect:/login";
        }
        return "instructor/create-exam";
    }
    
    @PostMapping("/create-exam")
    public String createExam(@RequestParam String title,
                            @RequestParam String description,
                            @RequestParam int duration,
                            @RequestParam String startTime,
                            @RequestParam String endTime,
                            HttpSession session,
                            Model model) {
        
        User user = (User) session.getAttribute("user");
        if (user == null || !"INSTRUCTOR".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        try {
            DateTimeFormatter formatter = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");
            LocalDateTime start = LocalDateTime.parse(startTime, formatter);
            LocalDateTime end = LocalDateTime.parse(endTime, formatter);
            
            Exam exam = new Exam(title, description, duration, start, end, user);
            examService.createExam(exam);
            
            return "redirect:/instructor/dashboard";
        } catch (Exception e) {
            model.addAttribute("error", "Error creating exam: " + e.getMessage());
            return "instructor/create-exam";
        }
    }
    
    @GetMapping("/exam/{id}")
    public String viewExam(@PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"INSTRUCTOR".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        Exam exam = examService.findById(id);
        if (exam == null || !exam.getInstructor().getId().equals(user.getId())) {
            return "redirect:/instructor/dashboard";
        }
        
        List<Question> questions = questionService.getQuestionsByExam(exam);
        List<ExamResult> results = examResultService.getResultsByExam(exam);
        
        model.addAttribute("exam", exam);
        model.addAttribute("questions", questions);
        model.addAttribute("results", results);
        model.addAttribute("totalMarks", questionService.getTotalMarks(exam));
        model.addAttribute("averageScore", examResultService.getAverageScore(exam));
        
        return "instructor/exam-details";
    }
    
    @RequestMapping("/exam/{id}/add-question")
    public String addQuestionPage(@PathVariable Long id, HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"INSTRUCTOR".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        Exam exam = examService.findById(id);
        if (exam == null || !exam.getInstructor().getId().equals(user.getId())) {
            return "redirect:/instructor/dashboard";
        }
        
        model.addAttribute("exam", exam);
        return "instructor/add-question";
    }
    
    @PostMapping("/exam/{id}/add-question")
    public String addQuestion(@PathVariable Long id,
                             @RequestParam String questionText,
                             @RequestParam String optionA,
                             @RequestParam String optionB,
                             @RequestParam String optionC,
                             @RequestParam String optionD,
                             @RequestParam String correctAnswer,
                             @RequestParam int marks,
                             HttpSession session,
                             Model model) {
        
        User user = (User) session.getAttribute("user");
        if (user == null || !"INSTRUCTOR".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        try {
            Exam exam = examService.findById(id);
            if (exam == null || !exam.getInstructor().getId().equals(user.getId())) {
                return "redirect:/instructor/dashboard";
            }
            
            Question question = new Question(questionText, optionA, optionB, optionC, optionD, correctAnswer, marks, exam);
            questionService.addQuestion(question);
            
            return "redirect:/instructor/exam/" + id;
        } catch (Exception e) {
            model.addAttribute("error", "Error adding question: " + e.getMessage());
            model.addAttribute("exam", examService.findById(id));
            return "instructor/add-question";
        }
    }
    
    @RequestMapping("/analytics")
    public String analytics(HttpSession session, Model model) {
        User user = (User) session.getAttribute("user");
        if (user == null || !"INSTRUCTOR".equals(user.getRole())) {
            return "redirect:/login";
        }
        
        List<Exam> exams = examService.getExamsByInstructor(user);
        model.addAttribute("exams", exams);
        model.addAttribute("user", user);
        
        return "instructor/analytics";
    }

}