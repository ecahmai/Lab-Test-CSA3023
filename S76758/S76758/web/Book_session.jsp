<%-- 
    Document   : Book_session
    Created on : 16 Jun 2026, 2:37:43 PM
    Author     : MP3 LECT
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Book Training Session - DriveSmart</title>
    </head>
    <style>
        /* Base reset and layout setup */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f6f9;
            color: #333;
            margin: 0;
            padding: 40px 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Container styling */
        .form-container {
            background-color: #ffffff;
            width: 100%;
            max-width: 500px;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            box-sizing: border-box;
        }

        /* Heading profile */
        h2 {
            color: #1a365d;
            text-align: center;
            margin-top: 0;
            margin-bottom: 25px;
            font-size: 24px;
            border-bottom: 2px solid #ebf0f7;
            padding-bottom: 15px;
        }

        /* Input groups layout layout */
        .form-group {
            margin-bottom: 20px;
            display: flex;
            flex-direction: column;
        }

        /* Label formatting */
        label {
            font-weight: 600;
            margin-bottom: 8px;
            color: #4a5568;
            font-size: 14px;
        }

        /* Input elements and Select custom dropdown inputs */
        input[type="text"], select {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e0;
            border-radius: 6px;
            font-size: 15px;
            background-color: #fff;
            color: #2d3748;
            transition: all 0.3s ease;
            box-sizing: border-box;
        }

        /* Input active state glow */
        input[type="text"]:focus, select:focus {
            outline: none;
            border-color: #3182ce;
            box-shadow: 0 0 0 3px rgba(66, 153, 225, 0.25);
        }

        /* Action Buttons containment panel */
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }

        /* Generic uniform operational button attributes */
        button {
            flex: 1;
            padding: 12px;
            font-size: 16px;
            font-weight: 600;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        /* Dynamic primary submission button style action */
        button[type="submit"] {
            background-color: #3182ce;
            color: white;
        }

        button[type="submit"]:hover {
            background-color: #2b6cb0;
        }

        /* Form interface wipe configuration button style */
        button[type="reset"] {
            background-color: #e2e8f0;
            color: #4a5568;
        }

        button[type="reset"]:hover {
            background-color: #cbd5e0;
        }
    </style>
    <body>

        <h2>DriveSmart Driving School - Book a Training Session</h2>
        <form action="BookSessionServlet" method="POST">

            <div>
                <label for="studentName">Student Name:</label>
                <input type="text" id="studentName" name="student_name" required>
            </div>
            <br>

            <div>
                <label for="branchLocation">Branch Location:</label>
                <select id="branchLocation" name="branch_location" required>
                    <option value="">-- Select Location --</option>
                    <option value="Kuala Lumpur">Kuala Lumpur</option>
                    <option value="Penang">Penang</option>
                    <option value="Johor">Johor</option>
                    <option value="Pahang">Pahang</option>
                    <option value="Kelantan">Kelantan</option>
                </select>
            </div>
            <br>

            <div>
                <label for="lessonType">Lesson Type:</label>
                <select id="lessonType" name="lesson_type" required>
                    <option value="">-- Select Lesson Type --</option>
                    <option value="Manual Car">Manual Car</option>
                    <option value="Automatic Car">Automatic Car</option>
                    <option value="Motorcycle">Motorcycle</option>
                </select>
            </div>
            <br>

            <div>
                <button type="submit">Book Session</button>
                <button type="reset">Clear Form</button>
            </div>

        </form>

    </body>
</html>

