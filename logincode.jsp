<%@include file="security.jsp"%>
<%@include file="destroysession.jsp"%>

<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>


<%
    String custid = request.getParameter("custid");
    String password = request.getParameter("pass");
   
    
    
    Class.forName("com.mysql.cj.jdbc.Driver");
            
    Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
               
    PreparedStatement ps = connection.prepareStatement("select * from custsignup where custId=? and password=?");
 
    ps.setString(1,custid);
    ps.setString(2,password);
 
    ResultSet rs = ps.executeQuery();
    if(rs.next())
    {
        response.sendRedirect("client_dashboard.jsp");
    }
    else
    {
        out.println(" Invalid ID/Password ");
    }
    
    connection.close();
    
%>