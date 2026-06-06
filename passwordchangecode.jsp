<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>   
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>   

<%
    String passId = request.getParameter("pid");
    String oldPass = request.getParameter("opass");
    String newPass = request.getParameter("npass");
    String confirmPass = request.getParameter("cpass");
    

    Class.forName("com.mysql.cj.jdbc.Driver");
            
    Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
               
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