<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Invalidate the session
    session.invalidate();
    // Redirect to login page
    response.sendRedirect("login.jsp");
%>