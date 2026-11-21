
<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>


<%
    String name1 = request.getParameter("fnm");
    String mailId = request.getParameter("mail");
    String contact = request.getParameter("cont");
    String dOB = request.getParameter("dob");
    String gender = request.getParameter("gen");
    String custId = request.getParameter("id");
    String password = request.getParameter("pass");
    String address = request.getParameter("add");
    String city = request.getParameter("city");
    
    
    Class.forName("com.mysql.cj.jdbc.Driver");
            
    String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
    String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
    String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
    String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
    String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
    Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
               
    PreparedStatement ps = connection.prepareStatement("insert into custsignup values(?,?,?,?,?,?,?,?,?)");
    ps.setString(1,name1);
    ps.setString(2,mailId);
    ps.setString(3,contact);
    ps.setString(4,dOB);
    ps.setString(5,gender);
    ps.setString(6,custId);
    ps.setString(7,password);
    ps.setString(8,address);
    ps.setString(9,city);
            
    ps.executeUpdate();
    
    response.sendRedirect("login.jsp");
            
    connection.close();
    
%>