# Online Examination System

A secure platform for conducting online exams built with Spring MVC, Hibernate, JSP, and MySQL.

## Features

### For Instructors:
- Create and manage exams
- Add multiple-choice questions
- Set exam duration and time limits
- View detailed analytics and student performance
- Monitor exam results in real-time

### For Students:
- Take available exams
- Real-time timer during exams
- View exam results and performance history
- Progress tracking during exams

## Technologies Used

- **Backend**: Spring MVC, Hibernate
- **Frontend**: JSP, HTML, CSS, JavaScript
- **Database**: MySQL
- **Build Tool**: Maven
- **Server**: Apache Tomcat (embedded)

## Prerequisites

- Java 17 or higher
- MySQL 8.0 or higher
- Maven 3.6 or higher

## Setup Instructions

### 1. Prerequisites
- Java 17 or higher
- MySQL 8.0 or higher (running on localhost:3306)
- Maven 3.6 or higher

### 2. Quick Setup

1. **Update database password** in `src/main/resources/application.properties`:
   ```properties
   spring.datasource.password=your_mysql_password
   ```

2. **Run the application** using one of these methods:

   **Option A: Using Spring Tools Suite (Eclipse)**
   - Right-click project → Run As → Spring Boot App

   **Option B: Using Command Line**
   ```bash
   mvn spring-boot:run
   ```

   **Option C: Using the provided script**
   ```bash
   run.bat
   ```

3. **Access the application**: `http://localhost:8080`

### 3. Automatic Setup
- Database `new_exam` will be created automatically
- Tables will be created automatically
- Sample data will be inserted automatically

## Default Login Credentials

### Instructor Account:
- Username: `instructor1`
- Password: `password123`

### Student Accounts:
- Username: `student1`, Password: `password123`
- Username: `student2`, Password: `password123`
- Username: `student3`, Password: `password123`

## Usage Guide

### For Instructors:

1. **Login** with instructor credentials
2. **Create Exam**: Click "Create New Exam" and fill in exam details
3. **Add Questions**: After creating an exam, add multiple-choice questions
4. **Monitor Results**: View student performance and analytics
5. **Analytics**: Access detailed performance metrics

### For Students:

1. **Login** with student credentials
2. **Take Exam**: Click on available active exams
3. **Submit**: Complete the exam within the time limit
4. **View Results**: Check your performance and scores

## Project Structure

```
src/
├── main/
│   ├── java/com/exam/
│   │   ├── config/          # Spring configuration
│   │   ├── controller/      # MVC controllers
│   │   ├── dao/            # Data access objects
│   │   ├── entity/         # JPA entities
│   │   └── service/        # Business logic
│   ├── resources/
│   │   └── application.properties
│   └── webapp/WEB-INF/views/
│       ├── instructor/     # Instructor JSP pages
│       ├── student/        # Student JSP pages
│       └── *.jsp          # Common pages
```

## Key Features Implementation

### Security
- Session-based authentication
- Role-based access control (Instructor/Student)
- Exam time validation
- Prevent multiple submissions

### Real-time Features
- Live countdown timer during exams
- Progress tracking
- Auto-submit when time expires

### Analytics
- Student performance metrics
- Exam statistics
- Average scores and completion rates

## Database Schema

### Tables:
- `users` - Store user accounts (instructors and students)
- `exams` - Store exam information
- `questions` - Store exam questions with multiple choices
- `exam_results` - Store student exam results

## Troubleshooting

### Common Issues:

1. **Database Connection Error**:
   - Verify MySQL is running
   - Check database credentials in application.properties
   - Ensure database `new_exam` exists

2. **Port Already in Use**:
   - Change server port in application.properties:
     ```properties
     server.port=8081
     ```

3. **JSP Pages Not Loading**:
   - Ensure JSP dependencies are included in pom.xml
   - Check view resolver configuration

## Future Enhancements

- Question bank management
- Bulk question import
- Advanced analytics with charts
- Email notifications
- Question randomization
- Multiple question types (essay, fill-in-the-blank)
- Exam scheduling
- Certificate generation

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test thoroughly
5. Submit a pull request

## License

This project is open source and available under the MIT License.