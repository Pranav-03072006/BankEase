<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>   
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>   

<%
    String btn = request.getParameter("log");
    int RESULT=0;
    if(btn!=null && btn.equals("Log In"))
    {
        String adminId = request.getParameter("adid");
        String password = request.getParameter("pass");
        Class.forName("com.mysql.cj.jdbc.Driver");
        String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
        String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
        String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
        String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
        String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
        Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
        PreparedStatement ps = connection.prepareStatement("select * from authtable where id=? and password=?");
        ps.setString(1,adminId);
        ps.setString(2,password);
        ResultSet rs = ps.executeQuery();
        if(rs.next())
        {
            response.sendRedirect("auth_dashboard.jsp");
        }
        else
        {
         RESULT=1;
        }
        connection.close();
    }
%>





<html>
    <style>
        body
        {
          background-image:url('images/back.gif'); 
          background-repeat:no-repeat;
          background-size:100%;
        }
        
        
        .tabtheme1{
            font-size: 25px;
            font-family: arial;
            height: 60px;
            margin-left: 370px;
            margin-top: 650px;
            position: relative;
            animation: bankease1 1s;
            color: black;
        }
        
        @keyframes bankease1
        {
            from{left:-100%}
            to{left:0%}
        }
       
    .box1{
        background-color: #b402dc;
        color: white;
        border-color: darkmagenta;
        border-radius:40px;
        }
    .box1:hover
    {
        background-color: #190149;
        color: darkmagenta;
        border-color: #190149;
    }
        
    .box{
        background-color: #b402dc;
        color: white;
        border-color: darkmagenta;
        border-radius:40px;
    }   
    .box:hover
    {
        background-color: #190149;
        color: darkmagenta;
        border-color: #190149;
    }
  
    a{
        color: white;
        text-decoration: none;
    }
    .formtheme{
    margin-left:480px;
    background-color:rgba(255,239,230,0.6);
    color:white;
    width:550px;
    height: 380px;
    margin-top:-500px;
    font-family: arial;
    font-size:12px;
    border:double;
    position: relative;
    animation: bankease5 1s;
}
@keyframes bankease5
{
    from{top:100%}
    to{top:0%}
}
.buttontheme{
    margin-top: -20px;
    font-size: 18px;
    width:300px;
    background-color:  rgba(139,105,20,1.0);
    color:white;
    height: 30px;
}
.buttontheme:hover
{
    background-color: rgba(139,105,20,0.5);
    color: white;
}
   
    
  
        
    </style>
    <body>
        
       
            
        <table>        
        <table width='10%' class='tabtheme1'>
            <tr align='center'>
            </tr>
            
         
        </table> 
            
            
            
            <form action="">
            
                
            <div  class="formtheme">
            <table  cellspacing="45px"   align="center" style="color: black">
                
                <tr align="center">
                    <td colspan="2"  style="text-transform: uppercase;color: chocolate;font-size:20px"><strong>Developer Log In</strong></td>
                </tr>
                
                <tr>
                    <td><strong>ID</strong></td>
                    <td><input type="text" class="texttheme" name="adid"  placeholder="Enter ID" style="width:100%;height:30px"  required></td>
                </tr>
                
                <tr>
                    <td><strong>Password</strong></td>
                    <td><input type="password"  class="texttheme" name="pass" placeholder="Enter Password" style="width:100%;height:30px"  required></td>
                </tr>
                
                  <tr align="center">
                    <td>
                        <%
                        if(btn!=null &&  RESULT==1)
                        { %>
                            <font color=red style="font-size:20px">Invalid Id/Password</font>
                       <% }
                        %>
                    </td>
                    </tr>
                    
                    
                <tr align="center">
                    <td colspan="2"><input type="submit" name="log" value="Log In" class="buttontheme">
        
                    </td>
                </tr>
                
                
            </table>            
            </div>
                    
       </form>
            
            

                

       
        
    
         
         
         
         
         
    </body>
</html>    