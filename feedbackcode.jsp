<%@page import="java.sql.DriverManager, java.sql.ResultSet" %>
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>


<%
    String name = request.getParameter("fnm1");
    String email = request.getParameter("mail1");
    String contact = request.getParameter("cont1");
    String complain = request.getParameter("comp1");
        
    
    Class.forName("com.mysql.cj.jdbc.Driver");
            
    Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
               
    PreparedStatement ps = connection.prepareStatement("insert into custfeedback values(?,?,?,?)");
    ps.setString(1,name);
    ps.setString(2,email);
    ps.setString(3,contact);
    ps.setString(4,complain);
            
    ps.executeUpdate();
    
    response.sendRedirect("feedback.jsp");
            
    connection.close();
    
%>