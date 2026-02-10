<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection, com.soulnest.util.PasswordUtil" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>DB Fix</title>
            <style>
                body {
                    font-family: sans-serif;
                    padding: 2rem;
                    background: #f4f7f6
                }

                .box {
                    background: #fff;
                    padding: 1.5rem;
                    border-radius: 10px;
                    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1)
                }

                .s {
                    color: green;
                    font-weight: bold
                }

                .e {
                    color: red;
                    font-weight: bold
                }
            </style>
        </head>

        <body>
            <div class="box">
                <h2>Database Update</h2>
                <hr>
                <% try(Connection c=DBConnection.getConnection(); Statement s=c.createStatement()){ String
                    m1="Checking columns..." ; out.println("<p>"+m1+"</p>");
                    try{
                    s.executeUpdate("ALTER TABLE profiles ADD COLUMN is_verified BOOLEAN DEFAULT FALSE");
                    out.println("<p class='s'>Added is_verified column.</p>");
                    }catch(Exception ex){
                    out.println("<p>Column is_verified status: " + ex.getMessage() + "</p>");
                    }
                    out.println("<p>Migrating passwords...</p>");
                    ResultSet rs=s.executeQuery("SELECT user_id, password FROM users");
                    java.util.Map<Integer,String> upd=new java.util.HashMap<>();
                            while(rs.next()){
                            int id=rs.getInt(1);
                            String p=rs.getString(2);
                            if(p!=null && p.length()!=44){
                            upd.put(id, PasswordUtil.hashPassword(p));
                            }
                            }
                            if(!upd.isEmpty()){
                            PreparedStatement ps=c.prepareStatement("UPDATE users SET password=? WHERE user_id=?");
                            int count=0;
                            for(java.util.Map.Entry<Integer,String> entry : upd.entrySet()){
                                ps.setString(1, entry.getValue());
                                ps.setInt(2, entry.getKey());
                                ps.addBatch();
                                count++;
                                }
                                ps.executeBatch();
                                out.println("<p class='s'>Successfully hashed " + count + " passwords!</p>");
                                } else {
                                out.println("<p class='s'>All passwords already secure.</p>");
                                }
                                out.println("<h3 class='s'>System Updated!</h3>");
                                }catch(Exception ex){
                                out.println("<p class='e'>Error: " + ex.getMessage() + "</p>");
                                ex.printStackTrace(new java.io.PrintWriter(out));
                                }
                                %><br><a href="login.jsp">Go to Login</a>
            </div>
        </body>

        </html>