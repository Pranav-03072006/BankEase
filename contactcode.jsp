<%--<%@include file="security.jsp"%>--%>

<%@page import="java.sql.DriverManager, java.sql.ResultSet" %>
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>


<%
    String name1 = request.getParameter("fnm");
    String email = request.getParameter("mail");
    String contact = request.getParameter("cont");
    String complain = request.getParameter("enq");
        
    
    Class.forName("com.mysql.cj.jdbc.Driver");
            
    Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
               
    PreparedStatement ps = connection.prepareStatement("insert into custcomplain values(?,?,?,?)");
    ps.setString(1,name1);
    ps.setString(2,email);
    ps.setString(3,contact);
    ps.setString(4,complain);
            
    ps.executeUpdate();
    
    response.sendRedirect("contact.jsp");
            
    connection.close();
    
%>