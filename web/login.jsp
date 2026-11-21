


<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>


<%
    String btn = request.getParameter("logg");
    int RESULT=0;
    if(btn!=null && btn.equals("Log In"))
    {
    String custid = request.getParameter("cid");
    String password = request.getParameter("pass");
   

    Class.forName("com.mysql.cj.jdbc.Driver");
            
    String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
    String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
    String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
    String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
    String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
    Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
               
    PreparedStatement ps = connection.prepareStatement("select * from custsignup where custId=? and password=?");
 
    ps.setString(1,custid);
    ps.setString(2,password);
 
    ResultSet rs = ps.executeQuery();
    if(rs.next())
    {
        Cookie ck=new Cookie("Bankease_1",custid);
        ck.setMaxAge(100000);
        response.addCookie(ck);
        
        session.setAttribute("CALL",custid);
        response.sendRedirect("client_dashboard.jsp");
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
            margin-left:550px;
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
            font-size: 18px;
            width:300px;
           margin-left:1200px;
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
        text-transform: uppercase;
        font-size:18px;
        font-family: arial;
        height: 40px;
        margin-top:-60px;
        width:550px;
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
    margin-top:100px;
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

    margin-left:550px;
    background-color:rgba(255,239,230,0.6);
    color:white;
    width:550px;
    height: 330px;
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
        <div  class="frontdiv">
	
        <div  style="background-color:rgba(255,255,255,0.6);width:100%;height:80px;">
                         <div class="logo">
            <a href="home.jsp"><img src="images/logo1.png" width="150px"  height="80px">     </a>
        </div>
        
        <div  class="menu">
                 
            <table   class='tabtheme'  >
            <tr align='center'>
                <td class='box' ><a  href="home.jsp">home</a></td>
                <td  class='box'><a  href="about.jsp">about</a></td>
                <td class='box'><a  href="services.jsp">services</a></td>
                <td class='box'><a  href="contact.jsp">contact</a></td>
                <td class='box'><a  href="job.jsp">jobs</a></td>
            </tr>
        </table>
        </div>
        
        <div  class="option">
                 
            <table cellspacing="10px" cellpadding="10px">
            <tr align='center'>
                <td class='signuptheme' width=50%><a  href="signup.jsp"  style="color:white;font-size: 20px">Sign up</a></td>
                <td  class='logintheme' width=50%><a  href="destroysession.jsp"  style="color:white;font-size: 20px">Log in</a></td>
            </tr>
        </table>
            
        </div>
        </div>
        
        <div class="slogan">
            <h2 style=color:black>YOU ARE ONE STEP AWAY TO ENJOY OUR FAST SERVICES</h2>
          
        </div>
            
        

        <div  class="formtheme">
            
            <form action="">
            
            <table  cellspacing="25px"   align="center" style="color:black">
                <%
                    Cookie ck[]=request.getCookies();
                    String custid=" ";
                    if(ck!=null)
                    {
                        for(int i=0;i<ck.length;i++)
                        if(ck[i].getName().equals("Bankease_1"))
                        custid=ck[i].getValue();
                    }
                %>
                
                <tr>
                    <td><strong>ID</strong></td>
                    <td><input type="text" value="<%=custid%>" class="texttheme" name="cid" placeholder="Enter ID" style="height:30px;width:100%" required></td>
                </tr>
                
                <tr>
                    <td><strong>Password</strong></td>
                    <td><input type="password"  class="texttheme" name="pass" placeholder="Enter Password" style="height:30px;width:100%" required></td>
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
                    <td colspan="2"><input type="submit" value="Log In" name="logg" class="btntheme"></td>
                </tr>
                <br>
                <tr align="center">
                    <td colspan="2" style="font-size: 18px;color:red">Don't have an Account: <br><a href="signup.jsp" style="color:blue"><br>Click Here</a></td>
                </tr>
                
            </table>      
                
            </form>
   
        </div>
       

        
        </div>

	

	
    </body>
</html>