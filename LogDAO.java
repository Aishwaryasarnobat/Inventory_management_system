package com.mypackage.DAO;

import com.mypackage.db.DBConnection;
import com.mypackage.model.Log;
import java.sql.*;
import java.util.*;

public class LogDAO {

    public void addLog(int userId, String action, String description) {
        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO logs (action, description, log_time) VALUES (?, ?, CURRENT_TIMESTAMP)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, action);
            ps.setString(2, description);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<Log> getAllLogs() {
        List<Log> logs = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT log_id, action, description, log_time FROM logs ORDER BY log_time DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Log log = new Log();
                log.setId(rs.getInt("log_id"));
                log.setDescription(rs.getString("description"));
                log.setLogTime(rs.getTimestamp("log_time"));
                logs.add(log);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return logs;
    }
}