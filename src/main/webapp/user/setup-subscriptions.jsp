<%@ page import="java.sql.*" %>
<%@ page import="com.soulnest.util.DBConnection" %>
<%
    String result = "";
    try {
        Connection conn = DBConnection.getConnection();
        
        // Check if subscriptions table exists
        DatabaseMetaData meta = conn.getMetaData();
        ResultSet rs = meta.getTables(null, null, "subscriptions", null);
        
        if (!rs.next()) {
            // Table doesn't exist, create it
            String createTable = "CREATE TABLE subscriptions (" +
                "subscription_id INT PRIMARY KEY AUTO_INCREMENT," +
                "user_id INT NOT NULL," +
                "plan_name VARCHAR(50) NOT NULL," +
                "amount DECIMAL(10,2) NOT NULL," +
                "start_date DATE NOT NULL," +
                "expiry_date DATE NOT NULL," +
                "status VARCHAR(20) DEFAULT 'ACTIVE'," +
                "created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP," +
                "FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE" +
            ")";
            
            Statement stmt = conn.createStatement();
            stmt.executeUpdate(createTable);
            result = "SUCCESS: Subscriptions table created!";
        } else {
            result = "INFO: Subscriptions table already exists.";
        }
        
        rs.close();
        conn.close();
    } catch (Exception e) {
        result = "ERROR: " + e.getMessage();
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head><title>Database Setup</title></head>
<body>
    <h2>Database Setup Result:</h2>
    <p style="font-size: 18px; padding: 20px; background: <%= result.startsWith("SUCCESS") ? "#d4edda" : (result.startsWith("ERROR") ? "#f8d7da" : "#d1ecf1") %>; border-radius: 5px;">
        <%= result %>
    </p>
    <a href="plans.jsp" style="display: inline-block; margin-top: 20px; padding: 10px 20px; background: #e53e3e; color: white; text-decoration: none; border-radius: 5px;">Back to Plans</a>
</body>
</html>
