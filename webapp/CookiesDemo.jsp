<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.Cookie" %>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<title>Session Management using Cookies</title>
</head>

<body>

<h2>Session Management using Cookies</h2>

<%
String username = request.getParameter("usernm");

Cookie[] cookies = request.getCookies();
int visitCount = 0;

if (cookies != null) {
    for (Cookie cookie : cookies) {
        if ("visitCount".equals(cookie.getName())) {
            visitCount = Integer.parseInt(cookie.getValue());
        }
    }
}

visitCount++;

Cookie visitCookie = new Cookie("visitCount", String.valueOf(visitCount));
visitCookie.setMaxAge(60 * 60 * 24);  // cookie valid for 1 day
response.addCookie(visitCookie);
%>

<p>Hello <%= (username != null) ? username : "Guest" %></p>

<p>You have visited this page <%= visitCount %> time(s).</p>

<a href="CookiesDemo.jsp?usernm=<%= username %>">Hit Again</a>

</body>
</html>