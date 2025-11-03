<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>나의 첫 jsp!!</title>
</head>
<body>
<h1>오랜만이야 JSP</h1>

<p>잘 지내보쟈~</p>
<p>
    <% response.getWriter().println(request.getAttribute("name")); %>
</p>
</body>
</html>
