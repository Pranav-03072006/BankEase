<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>   
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>   

<%
    String button = request.getParameter("log");
    int RESULT=0;
    if(button!=null && button.equals("Log In"))
    {
        String adminId = request.getParameter("adid");
        String password = request.getParameter("pass");
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
        PreparedStatement ps = connection.prepareStatement("select * from authtable where id=? and password=?");
        ps.setString(1,adminId);
        ps.setString(2,password);
        ResultSet rs = ps.executeQuery();
        if(rs.next())
        {
            response.sendRedirect("auth_dashboard.jsp");
        }
        else
        {
         RESULT=1;
        }
        connection.close();
    }
%>