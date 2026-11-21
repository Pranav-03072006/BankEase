<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>   
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>   

<%
    String passId = request.getParameter("pid");
    String oldPass = request.getParameter("opass");
    String newPass = request.getParameter("npass");
    String confirmPass = request.getParameter("cpass");
    

    Class.forName("com.mysql.cj.jdbc.Driver");
            
    String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
    String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
    String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
    String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
    String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
    Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
               
    PreparedStatement ps = connection.prepareStatement("select * from custsignup where custId=? and password=?");
 
    ps.setString(1,passId);
    ps.setString(2,oldPass);
 
    
    ResultSet rs = ps.executeQuery();
    if(rs.next())
    {
        if(newPass.equals(confirmPass))
        {
            PreparedStatement ps1=connection.prepareStatement("update custsignup set password=? where custId=?");
            ps1.setString(1,newPass);
            ps1.setString(2,passId);
            ps1.executeUpdate();
            response.sendRedirect("login.jsp");
        }
            
        else
        {
            out.println(" New Password and Confirm Password does not match ");
        }
    }
    
    else
    {
        out.println(" Invalid Id/Password ");
    }
    

     connection.close();
     
%>