<%@include file="security.jsp" %>

<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>   
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>   

<%
    String button = request.getParameter("sub");
    int RESULT=0;
    
    if(button!=null && button.equals("Submit"))
    {
    String custId = request.getParameter("cid");
    String custName = request.getParameter("fNm");
    String custcontact = request.getParameter("cont");
    String custamount = request.getParameter("amt");
    String custmethod = request.getParameter("met");    
    String custaddress = request.getParameter("add");
    String custpassword = request.getParameter("pass");

    Class.forName("com.mysql.cj.jdbc.Driver");
            
    String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
    String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
    String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
    String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
    String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
    Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);                
    
    PreparedStatement ps = connection.prepareStatement("insert into custamtwith values(?,?,?,?,?,?,?)");
 
    ps.setString(1, custId);
    ps.setString(2, custName);
    ps.setString(3, custcontact);
    ps.setString(4, custamount);
    ps.setString(5, custmethod);
    ps.setString(6, custaddress);
    ps.setString(7, custpassword);
    
    ps.executeUpdate();
    
    response.sendRedirect("account.jsp");
        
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

    margin-left:500px;
    background-color:rgba(255,239,230,0.6);
    color:white;
    width:550px;
    height: 470px;
    margin-top:40px;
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
                <td class='current'><a href="account.jsp">account</a></td>              
                <td class='box'><a href="passwordchange.jsp">settings</a></td>
                <td class='box'><a href="deleteacc.jsp">delete</a></td>
                <td class='box'><a href="complain.jsp">complain</a></td>
                
            </tr>
        </table>
        </div>
        
        <div  class="option">
            
            <form action="">
                 
            <table cellspacing="10px" cellpadding="10px">
            <tr align='center'>
                <td  class='logintheme' width=100%><a  href="destroysession.jsp"  style="color:white;font-size: 20px">Log Out</a></td>
            </tr>
        </table>
            
        </div>
        </div>
        
        <div class="slogan">
            <h2 style=color:black>ENTER AMOUNT FOR EITHER WITHDRAWN OR DEPOSIT</h2>
        </div>

	
        
        <div  class="formtheme">
            
            
            <table  cellspacing="25px"   align="center" style="color:black">
                
                
                <tr>
                    <td><strong>ID</strong></td>
                    <td><input type="text"  class="texttheme" name="cid" placeholder="Enter ID" style="height:30px;width:100%" required></td>
                </tr>
                
                
                <tr>
                    <td><strong>Name</strong></td>
                    <td><input type="text" class="texttheme" name="fNm" placeholder="Enter Name" style="height:30px;width:100%" required></td>
                </tr>
                
                
                
             
                  <tr>
                    <td><strong>Contact</strong></td>
                    <td><input type="number"  class="texttheme" name="cont" placeholder="Enter Contact" style="height:30px;width:100%" required></td>
                </tr>
             
                <tr>
                    <td><strong>Amount</strong></td>
                    <td><input type="number"  class="texttheme" name="amt" placeholder="Enter Amount" style="height:30px;width:100%" required></td>
                </tr>
                
                
                <tr>
                    <td><strong>Method</strong></td>
                        <td><select class="texttheme" name="met">
                                   <option>Select Method</option>
                                   <option>Withdrawn</option>
                                   <option>Deposit</option>
                        </select></td>
                </tr>
                
                
                <tr>
                    <td><strong>Address</strong></td>
                    <td><input type="text"  class="texttheme" name="add" placeholder="Enter Address" style="height:30px;width:100%" required></td>
                </tr>
                

                <tr>
                    <td><strong>Password</strong></td>
                    <td><input type="password"  class="texttheme" name="pass" placeholder="Enter Password" style="height:30px;width:100%" required></td>
                </tr>
                
                
             
                 

                <tr align="center">
                    <td colspan="2"><input type="submit" name="sub" value="Submit"  class="btntheme"></td>
                </tr>
                
        
            </table>      
                
            </form>
   
        </div>
        
       






	
    </body>
</html>    