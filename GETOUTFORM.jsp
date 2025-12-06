<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>GET METHOD TO READ FORM DATA</title>
</head>
<body>
<center>
<ul>
<li><p><b>FirstName:</b><%=request.getParameter("first_name")%></p></li>
<li><p><b>LastName:</b><%=request.getParameter("last_name")%></p></li>
</ul>
</center>
</body>
</html>
