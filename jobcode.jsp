<%@page import="java.sql.DriverManager" %>
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>


<%
    String name = request.getParameter("fnm");
    String mailId = request.getParameter("mail");
    String contact = request.getParameter("cont");
    String dOB = request.getParameter("dob");
    String gender = request.getParameter("gen");
    String armyrank = request.getParameter("ran");
    String address = request.getParameter("add");
    String city = request.getParameter("city");
    
    
    Class.forName("com.mysql.cj.jdbc.Driver");
            
    Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
               
    PreparedStatement ps = connection.prepareStatement("insert into armysignup values(?,?,?,?,?,?,?,?)");
    ps.setString(1,name);
    ps.setString(2,mailId);
    ps.setString(3,contact);
    ps.setString(4,dOB);
    ps.setString(5,gender);
    ps.setString(6,armyrank);
    ps.setString(7,address);
    ps.setString(8,city);
            
    ps.executeUpdate();
    
    response.sendRedirect("job.jsp");
            
    connection.close();
    
%>