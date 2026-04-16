<%@page import="test_SecE.ConnectionCall"%>
<%@page import="java.sql.Connection"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Result</title>
</head>
<body>
<%
try {
    Connection connection = null;
    connection = ConnectionCall.getConnection();

    if (connection != null)
        out.println("<h2>Connection Success</h2>");
    else
        out.println("<h2>Connection Failed</h2>");
}
catch(Exception e) {
    out.println(e);
}
%>
</body>
</html>
