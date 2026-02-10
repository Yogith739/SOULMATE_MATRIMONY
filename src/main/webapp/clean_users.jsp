<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.sql.*, com.soulnest.util.DBConnection, java.io.File" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>Clean Users Data</title>
            <style>
                body {
                    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                    padding: 40px;
                    background: #fff5f5;
                    color: #333;
                }

                .container {
                    max-width: 600px;
                    margin: 0 auto;
                    background: white;
                    padding: 30px;
                    border-radius: 20px;
                    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
                }

                h2 {
                    color: #e63946;
                }

                .success {
                    color: #2d6a4f;
                    background: #d8f3dc;
                    padding: 15px;
                    border-radius: 10px;
                    margin-bottom: 20px;
                }

                .info {
                    color: #1d3557;
                    background: #f1faee;
                    padding: 15px;
                    border-radius: 10px;
                    margin-bottom: 20px;
                }

                .btn {
                    display: inline-block;
                    padding: 12px 24px;
                    background: #e63946;
                    color: white;
                    text-decoration: none;
                    border-radius: 50px;
                    font-weight: bold;
                    transition: 0.3s;
                }

                .btn:hover {
                    background: #c92532;
                    transform: translateY(-2px);
                }
            </style>
        </head>

        <body>
            <div class="container">
                <h2>Cleaning User Data...</h2>
                <% int deletedCount=0; int filesDeleted=0; try (Connection conn=DBConnection.getConnection(); Statement
                    stmt=conn.createStatement()) { // 1. Delete all users except admin
                    deletedCount=stmt.executeUpdate("DELETE FROM users WHERE role !='ADMIN'");
                
                // 2. Clean up uploads folder
                String uploadPath = application.getRealPath(" /") + "uploads" ; File uploadDir=new File(uploadPath); if
                    (uploadDir.exists() && uploadDir.isDirectory()) { File[] files=uploadDir.listFiles(); if (files
                    !=null) { for (File file : files) { if (file.isFile()) { if (file.delete()) { filesDeleted++; } } }
                    } } out.println("<div class='success'>");
                    out.println("✅ Successfully removed <b>" + deletedCount + "</b> users from the database.<br>");
                    out.println("✅ Purged <b>" + filesDeleted + "</b> profile photos from the server storage.");
                    out.println("
            </div>");

            } catch (Exception e) {
            out.println("<div style='color:red; background:#ffe3e3; padding:15px; border-radius:10px;'>");
                out.println("❌ Error cleaning data: " + e.getMessage());
                out.println("</div>");
            e.printStackTrace();
            }
            %>

            <div class="info">
                <b>Status:</b> System is now blank and ready for fresh registration testing.
            </div>

            <div style="text-align: center; margin-top: 30px;">
                <a href="register.jsp" class="btn">Go to New Registration →</a>
            </div>
            </div>
        </body>

        </html>