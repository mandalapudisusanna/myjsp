<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Swap</title>
</head>
<body>
<% int a=5,b=3;
out.println("Values before swap a="+a+"\t"+"b="+b+"<br>");
a=a+b;
b=a-b;
a=a-b;
out.println("Values before swap a="+a+"\t"+"b="+b);
%>
</body>
</html>