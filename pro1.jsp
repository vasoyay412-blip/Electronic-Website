<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <%
        out.println("JSP in head section<br>");
    %>
</head>
<body>
    html part of Document
    <%
        out.println("<br>Jsp part of document");
    %>    
</body>
</html>
<%
    out.println("<br>JSP out of html document");
%>