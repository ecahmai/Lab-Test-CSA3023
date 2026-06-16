/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.lab.dao;
/**
 *
 * @author MP3 LECT
 */
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.lab.model.SessionBean;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class SessionDAO {

    private static final String URL = "jdbc:mysql://localhost:3306/drivesmart_db";
    private static final String USER = "root";
    private static final String PASSWORD = "";

    public Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
    
    public int bookSession(SessionBean session) throws ClassNotFoundException, SQLException {
        String sql = "INSERT INTO Training_Sessions (student_name, branch_location, lesson_type, status) VALUES (?, ?, ?, ?)";
        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, session.getStudentName());
            ps.setString(2, session.getBranchLocation());
            ps.setString(3, session.getLessonType());
            ps.setString(4, session.getStatus()); // "Booked"
            return ps.executeUpdate();
        }
    }
    
    public List<SessionBean> getAllSessions() throws ClassNotFoundException, SQLException {
        List<SessionBean> list = new ArrayList<>();
        String sql = "SELECT * FROM Training_Sessions ORDER BY branch_location ASC";
        try (Connection conn = getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                SessionBean bean = new SessionBean();
                bean.setSessionId(rs.getInt("session_id"));
                bean.setStudentName(rs.getString("student_name"));
                bean.setBranchLocation(rs.getString("branch_location"));
                bean.setLessonType(rs.getString("lesson_type"));
                bean.setStatus(rs.getString("status"));
                list.add(bean);
            }
        }
        return list;
    }
}

