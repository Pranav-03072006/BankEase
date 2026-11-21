<%@page import="java.sql.DriverManager, java.sql.ResultSet" %>
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>


<%
    String name = request.getParameter("fnm1");
    String email = request.getParameter("mail1");
    String contact = request.getParameter("cont1");
    String complain = request.getParameter("comp1");
        
    
    Class.forName("com.mysql.cj.jdbc.Driver");
            
    String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
    String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
    String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
    String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
    String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
    Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
               
    PreparedStatement ps = connection.prepareStatement("insert into custfeedback values(?,?,?,?)");
    ps.setString(1,name);
    ps.setString(2,email);
    ps.setString(3,contact);
    ps.setString(4,complain);
            
    ps.executeUpdate();
    
    response.sendRedirect("feedback.jsp");
            
    connection.close();
    
%>