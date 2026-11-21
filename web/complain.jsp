<%@include file="security.jsp" %>


<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>   
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>   
<%@page import="java.util.Date,java.text.DateFormat"%>
<%

    String button = request.getParameter("sen");
    if(button!=null && button.equals("Send"))
    {
        String custName = request.getParameter("fNm");
        String contact = request.getParameter("cont");
        String complain = request.getParameter("comp");

        Date date = new Date();
        DateFormat df = DateFormat.getDateInstance(DateFormat.FULL);
        String dateValue = df.format(date);
        
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
        String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
        String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
        String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
        String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
        Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
        
        PreparedStatement ps=connection.prepareStatement("insert into custcomplain1(custname,custcontact,complain,dateofcomplain,status) values(?,?,?,?,?)");
        ps.setString(1,custName);
        ps.setString(2,contact);
        ps.setString(3,complain);
        ps.setString(4,dateValue);
        ps.setString(5,"Under Work");      
        
        ps.executeUpdate();
        
        connection.close();
        
        response.sendRedirect("complain.jsp");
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

    margin-left:480px;
    background-color:rgba(255,239,230,0.6);
    color:white;
    width:550px;
    height: 380px;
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
	
        <div  style="background-color:rgba(255,255,255,0.6);width:100%;height:80px;">
                         <div class="logo">
            <a href="home.jsp"><img src="images/logo1.png" width="150px"  height="80px">     </a>
        </div>
        
        <div  class="menu">
                 
            <table   class='tabtheme'  >
            <tr align='center'>
                <td class='box'><a  href="client_dashboard.jsp">dashboard</a></td>
                <td class='box'><a href="account.jsp">account</a></td>              
                <td class='box'><a href="passwordchange.jsp">settings</a></td>
                <td class='box'><a href="deleteacc.jsp">delete</a></td>
                <td class='current'><a href="complain.jsp">complain</a></td>
                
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
            <h2 style=color:black>WHAT PROBLEMS ARE YOU FACING!!</h2>
        </div>

	
        
        <div  class="formtheme">
            
            <form action="">
            
            <table  cellspacing="40px"   align="center" style="color:black">
                
               
                <tr>
                    <td><strong>Name</strong></td>
                    <td><input type="text" class="texttheme" name="fNm" placeholder="Enter Name" style="height:30px;width:100%" required></td>
                </tr>
                
                
                  <tr>
                    <td><strong>Contact</strong></td>
                    <td><input type="number"  class="texttheme" name="cont" placeholder="Enter Contact" style="height:30px;width:100%" required></td>
                </tr>
             
                  <tr>
                    <td><strong>Complain</strong></td>
                    <td><input type="text"  class="texttheme" name="comp" placeholder="Enter Complain" style="height:60px;width:100%" required></td>
                </tr>
             
              
       

                <tr align="center">
                    <td colspan="2"><input type="submit" name="sen" value="Send"  class="btntheme"></td>
                </tr>
                
        
            </table>      
                
            </form>
   
        </div>
        
       






	
    </body>
</html>    