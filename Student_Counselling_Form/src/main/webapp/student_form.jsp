<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Counselling Registration</title>
<style>
    /* Basic Reset and Font */
    body {
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        /* Fallback color if image fails */
        background-color: #f4f7f6;
        display: flex;
        flex-direction: column;
        align-items: center;
        padding: 30px;
        
        /* --- BACKGROUND IMAGE SETUP (CORRECTED PATH) --- */
        /* You MUST place 'pieces-blue-stationery.jpg' inside your 'images' folder in the webapp root. */
        background-image: url('https://t4.ftcdn.net/jpg/00/81/32/45/360_F_81324535_JCfbuvzOsk90FIiBmEZfp64ovkII4nxE.jpg'); 
        background-size: cover; /* Ensures the image covers the entire background */
        background-position: center; /* Centers the image */
        background-repeat: no-repeat; /* Prevents tiling */
        background-attachment: fixed; /* Keeps the background fixed when scrolling */
    }
    /* Main Container */
    .container {
        /* Set to a slight transparency (0.95 opacity) so the background image peeks through */
        background-color: rgba(255, 255, 255, 0.95); 
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2); /* Slightly stronger shadow for depth */
        width: 100%;
        max-width: 550px;
    }
    h1 {
        text-align: center;
        color: #007bff;
        margin-bottom: 30px;
        font-weight: 600;
    }
    /* Form Group Styling */
    .form-group {
        margin-bottom: 18px;
    }
    label {
        display: block;
        margin-bottom: 5px;
        color: #333;
        font-weight: 500;
    }
    input[type="text"], input[type="email"], select {
        width: 100%;
        padding: 10px 12px;
        border: 1px solid #ced4da;
        border-radius: 5px;
        box-sizing: border-box; 
        transition: border-color 0.3s;
    }
    input:focus, select:focus {
        border-color: #007bff;
        outline: none;
        box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
    }
    
    /* --- Button Styling Adjustment for size and look (Same Length) --- */
    .btn-group {
        display: flex;
        flex-direction: column;
        align-items: center;
        margin-top: 25px;
    }

    .btn-submit, .btn-view {
        /* Uses the full width of the container, ensuring they are the same length */
        width: 100%; 
        max-width: 500px; /* Use max-width for better responsiveness */
        padding: 15px 20px; 
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-size: 18px; 
        font-weight: 600;
        text-align: center;
        text-decoration: none; 
        transition: background-color 0.3s, transform 0.2s;
        margin-bottom: 15px; 
    }

    /* Submit Button (Green) */
    .btn-submit {
        background-color: #28a745;
        color: white;
    }
    .btn-submit:hover {
        background-color: #218838;
        transform: translateY(-1px);
    }

    /* View Button (Gray) */
    .btn-view {
        background-color: #6c757d;
        color: white;
    }
    .btn-view:hover {
        background-color: #5a6268;
        transform: translateY(-1px);
    }
    /* Message Styling */
    .message { 
        padding: 12px; 
        border: 1px solid; 
        border-radius: 5px; 
        margin-bottom: 20px;
        text-align: center;
    }
    .success {
        background-color: #d4edda;
        border-color: #c3e6cb;
        color: #155724;
    }
    .failure {
        background-color: #f8d7da;
        border-color: #f5c6cb;
        color: #721c24;
    }
</style>
</head>
<body>
    <div class="container">
        <h1>Student Counselling Registration</h1>
        
        <%-- Display status message --%>
        <% 
            String message = (String) request.getAttribute("message");
            String style = (String) request.getAttribute("style");
            if (message != null) {
                String msgClass = style.contains("green") ? "success" : "failure";
                out.println("<p class='message " + msgClass + "'>" + message + "</p>");
            }
        %>

        <form action="submitForm" method="post">
            
            <div class="form-group"><label for="name">Name:</label><input type="text" id="name" name="name" required></div>
            <div class="form-group"><label for="rollNumber">Roll Number:</label><input type="text" id="rollNumber" name="rollNumber" required></div>
            <div class="form-group">
                <label for="gender">Gender:</label>
                <select id="gender" name="gender" required>
                    <option value="">-- Select Gender --</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                </select>
            </div>
            <div class="form-group"><label for="branch">Branch:</label><input type="text" id="branch" name="branch" required></div>
            <div class="form-group"><label for="yearSemester">Year/Semester:</label><input type="text" id="yearSemester" name="yearSemester" placeholder="e.g., 3rd Year / 6th Sem" required></div>
            <div class="form-group"><label for="contactNumber">Contact Number:</label><input type="text" id="contactNumber" name="contactNumber"></div>

            <div class="btn-group">
                <input type="submit" value="Submit Details" class="btn-submit">
                <a href="viewStudents" class="btn-view">View All Records</a>
            </div>
        </form>
    </div>
</body>
</html>
