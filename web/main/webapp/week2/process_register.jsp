<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head><title>Registration Result</title></head>
<body>
<h2>Registration Received!</h2>
<p>Method Used: <strong><%= request.getMethod() %></strong></p>
<hr>
<p>Username: <%= request.getParameter("username") %></p>
<p>Password: <%= request.getParameter("password") %></p>
<p>Email: <%= request.getParameter("email") %></p>
<p>Birthdate: <%= request.getParameter("birthdate") %></p>
<p>Gender: <%= request.getParameter("gender") %></p>

<br>
<a href="register.jsp">Back to Register</a> |
<a href="../personal">Go to Personal Info (Old Task)</a>
</body>
</html>