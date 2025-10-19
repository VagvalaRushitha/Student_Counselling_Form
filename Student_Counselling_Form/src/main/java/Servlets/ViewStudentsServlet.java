package Servlets;

import java.io.IOException;
import java.util.List;
import java.util.Map; // NEW IMPORT

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Beans.Student;
import Dao.StudentDAO;

@WebServlet("/viewStudents")
public class ViewStudentsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDao;

    public void init() {
        studentDao = new StudentDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Retrieve all students from the database (for the table)
        List<Student> studentList = studentDao.selectAllStudents();
        
        // 2. Retrieve gender counts (NEW FEATURE)
        Map<String, Integer> genderCounts = studentDao.countStudentsByGender();
        
        // 3. Store both the list and the counts in the request scope
        request.setAttribute("studentList", studentList);
        request.setAttribute("genderCounts", genderCounts); // NEW ATTRIBUTE
        
        // 4. Forward to the JSP page to display the data
        request.getRequestDispatcher("view_students.jsp").forward(request, response);
    }
}