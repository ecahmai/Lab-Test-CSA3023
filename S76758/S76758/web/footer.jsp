<%-- 
    Document   : footer
    Created on : 16 Jun 2026, 2:46:16 PM
    Author     : MP3 LECT
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<style>
    hr{
        border: 0; 
        height: 1px; 
        background: #ccc; 
        margin: 0;
    }
    div{
        background-color: #f7fafc; 
        color: #4a5568; 
        padding: 15px; 
        text-align: center; 
        font-family: Arial, sans-serif; 
        font-size: 13px;
    }
    p{
        margin: 0 0 5px 0;
        font-style: italic; 
        color: #718096;
    }
</style>
<hr>
<div>
    <p>&copy; <%= java.util.Calendar.getInstance().get(java.util.Calendar.YEAR)%> DriveSmart Academy. All Rights Reserved.</p>
    <p>
        Current Server Time: <%= new java.util.Date()%>
    </p>
</div>
