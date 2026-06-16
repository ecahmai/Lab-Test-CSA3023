<%-- 
    Document   : index
    Created on : 16 Jun 2026, 2:49:54 PM
    Author     : MP3 LECT
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Dashboard - DriveSmart Academy</title>
        <style>
            body{
                margin: 0;
                padding: 0;
                background-color: #f7fafc;     
            }
            .menu-container {
                max-width: 600px;
                margin: 50px auto;
                text-align: center;
                font-family: Arial, sans-serif;
            }
            .menu-title {
                color: #2d3748;
                margin-bottom: 30px;
            }
            .nav-links {
                display: flex;
                justify-content: space-around;
                gap: 20px;
            }
            .nav-card {
                flex: 1;
                padding: 25px;
                border: 1px solid #e2e8f0;
                border-radius: 8px;
                background-color: #fff;
                text-decoration: none;
                color: #2b6cb0;
                font-weight: bold;
                font-size: 18px;
                box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
                transition: transform 0.2s, background-color 0.2s;
            }
            .nav-card:hover {
                background-color: #ebf8ff;
                transform: translateY(-2px);
            }
        </style>
    </head>
    <body>

        <!-- Strict requirement: Merge static header using include directive -->
        <%@ include file="header.html" %>

        <div class="menu-container">
            <h2 class="menu-title">Central Management Dashboard</h2>

            <!-- Standard HTML anchor tags mapping to both modules -->
            <div class="nav-links">
                <a href="Book_session.jsp" class="nav-card">
                    📝 <br><br> Book Training Session
                </a>

                <a href="ScheduleServlet" class="nav-card">
                    📅 <br><br> View Central Schedule
                </a>
            </div>
        </div>

        <!-- Strict requirement: Merge dynamic footer using include directive -->
        <%@ include file="footer.jsp" %>

    </body>
</html>

