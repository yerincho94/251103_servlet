<%@ page import="java.util.Random" %>
<%@ page import="javax.swing.text.html.HTML" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%-- 선언부 <%! %> : 뒤에 나올 변수/메서드를 선언해야 되는 경우, 멤버변수나 메서드를 현재 jsp를 통해 만들어질 서블릿 클래스에 포함시킴.  --%>
<%! Random rd = new Random(); %>
<%! void hello() {
    System.out.println("Hello");
} %>
<html>
<head>
    <title>.jsp로 못들어옴</title>
</head>
<body>
<!-- HTML 주석 : HTML 문서의 일부 -->
<%-- JSP 주석 : 자바코드로 취급이 돼서 최종적으로는 삭제됨. --%>
<h1>못 들어오게찌~?</h1>
<%-- 스크리틀릿(scriptlet) --%>
<% // 주석을 써도 된다.! Servlet 취급이 되어서
    System.out.println("반가워요~!!"); // 일종의 Servlet
// %>
<% for (int i = 0; i < 10; i++) { %>
<%-- response.getWriter().println(....) --%>
<%--    <p>반복! 반복!!</p>--%>
<%--<p><% response.getWriter().println(i); %></p>--%>
<%-- 변수나 값을 현재 위치에서 출력   --%>
<%--  표현식(Expression) : <%= %>   --%>
<p><%= i %>
</p>
<% } %>
<%
    //    Random rd = new Random();
    if (rd.nextBoolean()) { // true가 나오면..
        hello();
%>
<p>당첨!!</p>
<% } else { %>
<p>탈락!!</p>
<% } %>
</body>
</html>
