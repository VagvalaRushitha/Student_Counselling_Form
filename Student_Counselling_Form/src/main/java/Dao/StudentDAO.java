package Dao;

import Beans.Student;
import Factory.DBConn;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class StudentDAO {

    private static final String INSERT_STUDENT_SQL = 
        "INSERT INTO students (name, roll_number, gender, branch, year_semester, contact_number) VALUES (?, ?, ?, ?, ?, ?)";
    private static final String SELECT_ALL_STUDENTS = "SELECT * FROM students ORDER BY roll_number";
    private static final String COUNT_BY_GENDER_SQL = 
        "SELECT gender, COUNT(*) AS count FROM students GROUP BY gender";

    // 1. Method to insert a student
    public boolean insertStudent(Student student) {
        boolean rowInserted = false;
        try (Connection connection = DBConn.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_STUDENT_SQL)) {
            
            preparedStatement.setString(1, student.getName());
            preparedStatement.setString(2, student.getRollNumber());
            preparedStatement.setString(3, student.getGender());
            preparedStatement.setString(4, student.getBranch());
            preparedStatement.setString(5, student.getYearSemester());
            preparedStatement.setString(6, student.getContactNumber());

            rowInserted = preparedStatement.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return rowInserted;
    }

    // 2. Method to select all students
    public List<Student> selectAllStudents() {
        List<Student> students = new ArrayList<>();
        try (Connection connection = DBConn.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_STUDENTS);
             ResultSet rs = preparedStatement.executeQuery()) {

            while (rs.next()) {
                Student student = new Student();
                student.setId(rs.getInt("id"));
                student.setName(rs.getString("name"));
                student.setRollNumber(rs.getString("roll_number"));
                student.setGender(rs.getString("gender"));
                student.setBranch(rs.getString("branch"));
                student.setYearSemester(rs.getString("year_semester"));
                student.setContactNumber(rs.getString("contact_number"));
                
                students.add(student);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return students;
    }
    
    // 3. Method to count students by gender (ADDED FEATURE)
    public Map<String, Integer> countStudentsByGender() {
        Map<String, Integer> genderCounts = new HashMap<>();
        
        try (Connection connection = DBConn.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(COUNT_BY_GENDER_SQL);
             ResultSet rs = preparedStatement.executeQuery()) {

            while (rs.next()) {
                String gender = rs.getString("gender");
                int count = rs.getInt("count");
                genderCounts.put(gender, count);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return genderCounts;
    }
}