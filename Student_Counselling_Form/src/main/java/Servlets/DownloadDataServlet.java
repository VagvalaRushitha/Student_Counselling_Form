package Servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import Beans.Student;
import Dao.StudentDAO;

// Map this servlet to the URL /downloadStudents
@WebServlet("/downloadStudents")
public class DownloadDataServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private StudentDAO studentDao;

    public void init() {
        studentDao = new StudentDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Retrieve all students from the database
        List<Student> studentList = studentDao.selectAllStudents();

        // 2. Set the response headers for file download
        // Set content type to CSV
        response.setContentType("text/csv");
        // Set header to force download and suggest a filename
        response.setHeader("Content-Disposition", "attachment; filename=\"students_data.csv\"");

        // 3. Write the CSV data to the response output stream
        try (PrintWriter writer = response.getWriter()) {
            
            // Write CSV Header
            writer.println("Name,RollNumber,Gender,Branch,YearSemester,ContactNumber");

            // Write student data rows
            for (Student student : studentList) {
                // Escape and format data for CSV
                String csvLine = String.format("%s,%s,%s,%s,%s,%s",
                        // Simple escaping by replacing quotes, more robust logic might be needed
                        // for production environments depending on data complexity.
                        escapeCsv(student.getName()),
                        escapeCsv(student.getRollNumber()),
                        escapeCsv(student.getGender()),
                        escapeCsv(student.getBranch()),
                        escapeCsv(student.getYearSemester()),
                        escapeCsv(student.getContactNumber())
                );
                writer.println(csvLine);
            }
        }
        // The try-with-resources block automatically closes the PrintWriter.
    }
    
    /**
     * Basic CSV escaping function: 
     * Encloses the value in double quotes if it contains a comma, double quote, 
     * or newline, and doubles up internal double quotes.
     */
    private String escapeCsv(String value) {
        if (value == null) {
            return "";
        }
        // Check if quoting is necessary
        if (value.contains(",") || value.contains("\"") || value.contains("\n") || value.contains("\r")) {
            // Replace internal double quotes with two double quotes
            String escapedValue = value.replaceAll("\"", "\"\"");
            // Enclose the entire value in double quotes
            return "\"" + escapedValue + "\"";
        }
        return value;
    }
}