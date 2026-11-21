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
        String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
        String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
        String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
        String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
        String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
        Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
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