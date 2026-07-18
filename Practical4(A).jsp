index.jsp:

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<html>
<head>
    <title>JSP Page</title>
</head>
<body
<h1>Use of Intrinsic Objects in JSP</h1>
<h2>Request Object</h2>
Query String: <%=request.getQueryString() %><br>
Context Path: <%=request.getContextPath() %><br>
Remote Host: <%=request.getRemoteHost() %><br>

<h2>Response Object</h2>
Character Encoding Type: <%=response.getCharacterEncoding() %><br>
Content Type: <%=response.getContentType() %><br>
Locale: <%=response.getLocale() %><br>

<h2>Session Object</h2>
ID: <%=session.getId() %><br>
Creation Time: <%=new java.util.Date(session.getCreationTime()) %><br>
Last Access Time: <%=new java.util.Date(session.getLastAccessedTime()) %><br>
<h2>Siddhesh Kamble(T009)</h2>
</body>
</html>
