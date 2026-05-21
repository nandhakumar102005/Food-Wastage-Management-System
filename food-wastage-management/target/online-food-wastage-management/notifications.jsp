<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.foodwastage.model.Notification" %>
<%
    List<Notification> notifications = (List<Notification>) request.getAttribute("notifications");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Notifications</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4">
    <h3 class="text-success mb-3">Notifications</h3>
    <ul class="list-group">
        <%
            if (notifications != null) {
                for (Notification n : notifications) {
        %>
        <li class="list-group-item"><%= n.getMessage() %></li>
        <%
                }
            }
        %>
    </ul>
</div>
</body>
</html>

