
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
            
    Connection connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/mysql","root","root");
               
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