<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Image Test</title>
    </head>

    <body>
        <h2>Image Test</h2>
        <p>Loading Groom 1 via relative path: <img src="images/groom1.jpg" width="100"></p>
        <p>Loading Groom 1 via Context Path: <img src="<%= request.getContextPath() %>/images/groom1.jpg" width="100">
        </p>
        <p>Loading Bride 1 via Context Path: <img src="<%= request.getContextPath() %>/images/bride1.jpg" width="100">
        </p>
    </body>

    </html>