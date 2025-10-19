<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>  <%-- NEW IMPORT for genderCounts Map --%>
<%@ page import="Beans.Student" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Records</title>
<style>
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f4f7f6;
        display: flex;
        flex-direction: column;
        align-items: center;
        padding: 20px;
    }
    .container {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 1000px;
        margin-top: 20px;
    }
    h1 {
        text-align: center;
        color: #007bff;
        margin-bottom: 30px;
        font-weight: 600;
    }
    /* Data Summary Styling */
    .summary-stats {
        display: flex;
        justify-content: center;
        gap: 20px;
        margin-bottom: 30px;
    }
    .stat-box {
        padding: 15px 25px;
        border-radius: 8px;
        text-align: center;
        font-weight: 600;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
        font-size: 1.1em;
    }
    .stat-total { background-color: #e0f7fa; color: #007bff; }
    .stat-male { background-color: #e6e6ff; color: #1e88e5; }
    .stat-female { background-color: #ffe6f2; color: #ff4081; }
    .stat-other { background-color: #fff3e0; color: #ff9800; }

    /* Table Styling */
    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
    }
    th, td {
        padding: 12px 15px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }
    th {
        background-color: #007bff;
        color: white;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    tr:nth-child(even) {
        background-color: #f8f9fa;
    }
    tr:hover {
        background-color: #e9ecef;
    }

    /* Button Group and Styling */
    .action-buttons {
        display: flex;
        justify-content: flex-end; /* Align buttons to the right */
        gap: 15px;
        margin-top: 30px;
        margin-bottom: 10px;
    }
    .btn {
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 1em;
        font-weight: 600;
        text-decoration: none;
        transition: background-color 0.3s, transform 0.2s;
        text-align: center;
    }
    .btn-download-csv {
        background-color: #28a745; /* Green color for download */
        color: white;
    }
    .btn-download-csv:hover {
        background-color: #218838;
        transform: translateY(-1px);
    }
    .btn-back {
        background-color: #6c757d; /* Gray color for back */
        color: white;
    }
    .btn-back:hover {
        background-color: #5a6268;
        transform: translateY(-1px);
    }
</style>
</head>
<body>
    <div class="container">
        <h1>Student Counselling Records Overview</h1>

        <%
            // Retrieve list of students and the gender counts Map
            List<Student> students = (List<Student>) request.getAttribute("studentList");
            Map<String, Integer> genderCounts = (Map<String, Integer>) request.getAttribute("genderCounts");

            // Extract counts using the Map (more efficient/reliable if calculated in Servlet)
            int totalStudents = (students != null) ? students.size() : 0;
            
            // Note: Keys should match the values returned by StudentDAO.countStudentsByGender()
            int males = (genderCounts != null && genderCounts.containsKey("Male")) ? genderCounts.get("Male") : 0;
            int females = (genderCounts != null && genderCounts.containsKey("Female")) ? genderCounts.get("Female") : 0;
            // The "Others" count is Total - Male - Female
            int others = totalStudents - males - females; 
        %>
        
        <div class="summary-stats">
            <div class="stat-box stat-total">Total Students: **<%= totalStudents %>**</div>
            <div class="stat-box stat-male">♂️ Males: **<%= males %>**</div>
            <div class="stat-box stat-female">♀️ Females: **<%= females %>**</div>
            <div class="stat-box stat-other">? Others: **<%= others %>**</div>
        </div>

        <div class="action-buttons">
            <a href="downloadStudents" class="btn btn-download-csv">⬇️ Download All Records (CSV)</a>
            <a href="student_form.jsp" class="btn btn-back">⬅️ Back to Registration</a>
        </div>

        <% if (students != null && !students.isEmpty()) { %>
        
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Roll Number</th>
                        <th>Gender</th>
                        <th>Branch</th>
                        <th>Year/Semester</th>
                        <th>Contact Number</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Student student : students) { %>
                    <tr>
                        <td><%= student.getId() %></td>
                        <td><%= student.getName() %></td>
                        <td><%= student.getRollNumber() %></td>
                        <td><%= student.getGender() %></td>
                        <td><%= student.getBranch() %></td>
                        <td><%= student.getYearSemester() %></td>
                        <td><%= student.getContactNumber() %></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            
        <% } else { %>
            <p style="text-align: center; margin-top: 50px; font-size: 1.2em; color: #e74c3c;">No student records found in the database.</p>
        <% } %>
    </div>
</body>
</html>