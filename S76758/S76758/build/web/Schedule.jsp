<%-- 
    Document   : Schedule
    Created on : 16 Jun 2026, 2:38:59 PM
    Author     : MP3 LECT
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Training Schedule - DriveSmart Academy</title>
</head>
<style>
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
        .dashboard-container {
            background-color: #ffffff;
            width: 100%;
            max-width: 900px;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            box-sizing: border-box;
        }
        h2 {
            color: #1a365d;
            margin-top: 0;
            margin-bottom: 25px;
            font-size: 24px;
            border-bottom: 2px solid #ebf0f7;
            padding-bottom: 15px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 25px;
            background-color: #fff;
            overflow: hidden;
            border-radius: 6px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.05);
        }
        th {
            background-color: #1a365d;
            color: #ffffff;
            text-align: left;
            font-weight: 600;
            padding: 14px 16px;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        td {
            padding: 14px 16px;
            border-bottom: 1px solid #e2e8f0;
            color: #4a5568;
            font-size: 15px;
        }
        tbody tr:nth-child(even) {
            background-color: #f8fafc;
        }
        tbody tr:hover {
            background-color: #edf2f7;
        }
        .status-badge {
            display: inline-block;
            padding: 4px 10px;
            font-size: 12px;
            font-weight: 600;
            border-radius: 20px;
            text-transform: uppercase;
        }
        
        .status-booked {
            background-color: #ebf8ff;
            color: #2b6cb0;
        }
        
        .status-completed {
            background-color: #f0fff4;
            color: #22543d;
        }
        .btn-back {
            display: inline-block;
            text-decoration: none;
            background-color: #e2e8f0;
            color: #4a5568;
            padding: 10px 20px;
            font-size: 14px;
            font-weight: 600;
            border-radius: 6px;
            transition: background-color 0.2s;
        }

        .btn-back:hover {
            background-color: #cbd5e0;
        }
</style>
<body>
    <h2>All Training Sessions</h2>
    <table border="1" cellpadding="8">
        <thead>
            <tr>
                <th>Session ID</th>
                <th>Student Name</th>
                <th>Branch Location</th>
                <th>Lesson Type</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${sessionList}" var="session">
                <tr>
                    <td>${session.sessionId}</td>
                    <td>${session.studentName}</td>
                    <td>${session.branchLocation}</td>
                    <td>${session.lessonType}</td>
                    <td>${session.status}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    <br><a href="index.jsp">Back to Home</a>
</body>
</html>