<%--<%@include file="security.jsp"%>--%>

<%@page import="java.sql.DriverManager, java.sql.ResultSet" %>
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>


<%
    String name1 = request.getParameter("fnm");
    String email = request.getParameter("mail");
    String contact = request.getParameter("cont");
    String complain = request.getParameter("enq");
        
    
    Class.forName("com.mysql.cj.jdbc.Driver");
            
    String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
    String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
    String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
    String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
    String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
    Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
               
    PreparedStatement ps = connection.prepareStatement("insert into custcomplain values(?,?,?,?)");
    ps.setString(1,name1);
    ps.setString(2,email);
    ps.setString(3,contact);
    ps.setString(4,complain);
            
    ps.executeUpdate();
    
    response.sendRedirect("contact.jsp");
            
    connection.close();
    
%>