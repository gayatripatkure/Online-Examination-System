package com.exam.service;

import com.exam.dao.UserDAO;
import com.exam.entity.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@Transactional
public class UserService {
    
    @Autowired
    private UserDAO userDAO;
    
    public void registerUser(User user) {
        userDAO.save(user);
    }
    
    public User authenticateUser(String username, String password) {
        return userDAO.authenticate(username, password).orElse(null);
    }
    
    public User findByUsername(String username) {
        return userDAO.findByUsername(username).orElse(null);
    }
    
    public User findById(Long id) {
        return userDAO.findById(id).orElse(null);
    }
    
    public List<User> getAllStudents() {
        return userDAO.findByRole("STUDENT");
    }
    
    public List<User> getAllInstructors() {
        return userDAO.findByRole("INSTRUCTOR");
    }
    
    public List<User> getAllUsers() {
        return userDAO.findAll();
    }
    
    public void updateUser(User user) {
        userDAO.save(user);
    }
    
    public void deleteUser(Long id) {
        userDAO.deleteById(id);
    }
    
    public boolean isUsernameExists(String username) {
        return userDAO.findByUsername(username).isPresent();
    }
}