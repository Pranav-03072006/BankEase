


<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>   
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>   

<%
    String button = request.getParameter("sub");
    int RESULT=0;
    
    if(button!=null && button.equals("Submit"))
    {
    String authId = request.getParameter("pid");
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
               
    PreparedStatement ps = connection.prepareStatement("select * from authtable where id=? and password=?");
 
    ps.setString(1,authId);
    ps.setString(2,oldPass);
 
    
    ResultSet rs = ps.executeQuery();
    if(rs.next())
    {
        //session.setAttribute("CALL","ID");
        
        if(newPass.equals(confirmPass))
        {
            PreparedStatement ps1=connection.prepareStatement("update authtable set password=? where id=?");
            ps1.setString(1,newPass);
            ps1.setString(2,authId);
            ps1.executeUpdate();
            response.sendRedirect("auth.jsp");
        }
            
        else
        {
            RESULT=1;
        }
    }
    
    else
    {
        RESULT=2;
    }
    

     connection.close();
     
    } 
    
%>






<html>
    
    <style>
body
    {
        background-image:url('images/dashboard_ background.jpg');
        background-repeat:no-repeat;
        background-size:cover;   
	height:100%;
	width:100%;
    }
.frontdiv
    {
	background-color:rgba(255,239,230,0.6);
	width:100%;
	height:100%;
    }
        
    .logo
    {
            width:300px;
            margin-left:100px;
            position: relative;
            animation: bankease3 1s;
    }
    @keyframes bankease3
    {
        from{top:-100%}
        to{top: 0%}
    }
    .menu
    {
            
            margin-left:480px;
            margin-top:-45px;
            position: relative;
            animation: bankease1 1s;
    }
    @keyframes bankease1
    {
        from{top:-100%}
        to{top: 0%}
    }
        
    .option
    {    
            font-size: 20px;
            width:200px;
            margin-left:1350px;
            margin-top:-55px;
            position: relative;
            animation: bankease4 1s;
    }
    @keyframes bankease4
    {
        from{top:-100%}
        to{top: 0%}
    }
           
    .tabtheme
    {
        font-size:20px;
        font-family: arial;
        height: 40px;
        margin-top:-60px;
        width:700px;
        margin-left: -80px;
    }
    a
    {
        color:black;
        text-decoration: none;
    }
    .box:hover
    {
	 background-color:rgba(139,105,20,0.5);
    }
    .current
    {
        background-color:rgba(139,105,20,0.5);
	color:white;
    }
    .signuptheme
    {
         border:double;  /*dotted,inset,outset,ridge,soild*/
        background-color:rgba(139,105,20,1.0);
        color:white;
        transition:transform  .2s;
	font-size:12px;
    }
    .signuptheme:hover
    {

	background-color:rgba(139,105,20,0.5);	
        transform:scale(1.3);
    }
    .logintheme
    {
        background-color:rgba(139,105,20,1.0);
        color:white;
        border:double; /* //dotted,inset,outset,ridge,soild*/
        transition:transform  .2s;
	font-size:12px;
    }
    .logintheme:hover
{
    transform:scale(1.3);
	    background-color:rgba(139,105,20,0.5);
    color:white;
}

.slogan
{
    margin-top:50px;
    text-align: center;   
    font-family: Arial Rounded MT;
    color:8B6914;
    font-size: 24px;
}
.frontimage{
    text-align: center;
}
.services
{
	width:100%;
	height:50px;
        position: relative;
        animation: bankease2 1s;
}
@keyframes bankease2
{
    from{top:100%}
    to{top:0%}
}

.formtheme{

    margin-left:500px;
    background-color:rgba(255,239,230,0.6);
    color:white;
    width:550px;
    height: 450px;
    margin-top:80px;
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

.btntheme{
    margin-top: -50px;
    font-size: 18px;
    width:300px;
    background-color:  rgba(139,105,20,1.0);
    color:white;
    height: 30px;
}
.btntheme:hover
{
    background-color: rgba(139,105,20,0.5);
    color: white;
}

    </style>
    <body>
	
        <div  style="background-color:rgba(255,255,255,0.6);width:100%;height:80px;">
                         <div class="logo">
            <a href="home.jsp"><img src="images/logo1.png" width="150px"  height="80px">     </a>
        </div>
        
        <div  class="menu">
                 
            <table   class='tabtheme'  >
            <tr align='center'>
                
                <td class='box'><a  href="auth_dashboard.jsp">Dashboard</a></td>
                <td class='box'><a href="viewclients.jsp">Clients</a></td>    
                <td class='box'><a href="viewrequests.jsp">Requests</a></td>
                <td class='current'><a href="settings.jsp">Settings</a></td>
                <td class='box'><a href="viewcomplains.jsp">Complains</a></td>
                <td class='box'><a href="viewfeedback.jsp">Feedback</a></td>
                
            </tr>
        </table>
        </div>
        
        <div  class="option">
                 
            <table cellspacing="10px" cellpadding="10px">
            <tr align='center'>
                <td  class='logintheme' width=100%><a  href="destroysession.jsp"  style="color:white;font-size: 20px">Log Out</a></td>
            </tr>
        </table>
            
        </div>
        </div>
        
        <div class="slogan">
            <h2 style=color:black>CHANGE YOUR PASSWORD IN ONE CLICK</h2>
        </div>

	
        
        <div  class="formtheme">
            
            <form action="">
            
            <table  cellspacing="40px"   align="center" style="color:black">
                
               
                <tr>
                    <td><strong>ID</strong></td>
                    <td><input type="text" class="texttheme" name="pid" placeholder="Enter ID" style="height:30px;width:100%" required></td>
                </tr>
                
                
                  <tr>
                    <td><strong>Old Password</strong></td>
                    <td><input type="password"  class="texttheme" name="opass" placeholder="Enter Old Password" style="height:30px;width:100%" required></td>
                </tr>
             
                  <tr>
                    <td><strong>New Password</strong></td>
                    <td><input type="password"  class="texttheme" name="npass" placeholder="Enter New Password" style="height:30px;width:100%" required></td>
                </tr>
             
                  <tr>
                    <td><strong>Confirm Password</strong></td>
                    <td><input type="password"  class="texttheme" name="cpass" placeholder="Enter Confirm Password" style="height:30px;width:100%" required></td>
                </tr>
             
                 <tr align="center">
                    <td>
                        <%
                        if(button!=null &&  RESULT==1)
                        { %>
                        
                        
                            <font color=red>Old $ New not match</font>
                       <% }
                        %>
                    </td>
                    </tr>
                    
                  <tr align="center">
                    <td>
                        <%
                        if(button!=null &&  RESULT==2)
                        { %>
                        
                        
                            <font color=red>Invalid Id/Password</font>
                       <% }
                        %>
                    </td>
                    </tr>   

                <tr align="center">
                    <td colspan="2"><input type="submit" name="sub" value="Submit"  class="btntheme"></td>
                </tr>
                
        
            </table>      
                
            </form>
   
        </div>
        
       






	
    </body>
</html>    