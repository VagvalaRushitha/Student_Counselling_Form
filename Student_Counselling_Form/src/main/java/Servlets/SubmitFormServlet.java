package Servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Beans.Student;
import Dao.StudentDAO;

// Map this servlet to the URL /submitForm
@WebServlet("/submitForm")
public class SubmitFormServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDao;

    public void init() {
        studentDao = new StudentDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Retrieve form parameters
        String name = request.getParameter("name");
        String rollNumber = request.getParameter("rollNumber");
        String gender = request.getParameter("gender");
        String branch = request.getParameter("branch");
        String yearSemester = request.getParameter("yearSemester");
        String contactNumber = request.getParameter("contactNumber");

        // 2. Create the Student Bean
        Student newStudent = new Student();
        newStudent.setName(name);
        newStudent.setRollNumber(rollNumber);
        newStudent.setGender(gender);
        newStudent.setBranch(branch);
        newStudent.setYearSemester(yearSemester);
        newStudent.setContactNumber(contactNumber);

        // 3. Insert into DB and set message
        boolean success = studentDao.insertStudent(newStudent);
        
        if (success) {
            request.setAttribute("message", "Student record submitted successfully! 🎉");
            request.setAttribute("style", "color: green;");
        } else {
            request.setAttribute("message", "Submission failed. Roll Number might already exist.");
            request.setAttribute("style", "color: red;");
        }
        
        // Forward back to the form page to display the message
        request.getRequestDispatcher("student_form.jsp").forward(request, response);
    }
}