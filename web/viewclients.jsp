

<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>
<%@page import="java.sql.Connection,java.sql.PreparedStatement,java.util.ArrayList" %>


<%
    Class.forName("com.mysql.cj.jdbc.Driver");
            
    String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
    String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
    String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
    String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
    String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
    Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
               
    PreparedStatement ps = connection.prepareStatement("select * from custsignup");
    
    ResultSet rs = ps.executeQuery();
    ArrayList list1 = new ArrayList();
    ArrayList list2 = new ArrayList();
    ArrayList list3 = new ArrayList();
    ArrayList list4 = new ArrayList();
    ArrayList list5 = new ArrayList();
    ArrayList list6 = new ArrayList();
    ArrayList list7 = new ArrayList();
    ArrayList list8 = new ArrayList();
    ArrayList list9 = new ArrayList();
    
    while(rs.next())
    {
        list1.add(rs.getString(1));
        list2.add(rs.getString(2));
        list3.add(rs.getString(3));
        list4.add(rs.getString(4));
        list5.add(rs.getString(5));
        list6.add(rs.getString(6));
        list7.add(rs.getString(7));
        list8.add(rs.getString(8));
        list9.add(rs.getString(9));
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
                <td class='current'><a href="viewclients.jsp">Clients</a></td> 
                                <td class='box'><a href="viewrequests.jsp">Requests</a></td>

                <td class='box'><a href="settings.jsp">Settings</a></td>
                <td class='box'><a href="viewcomplains.jsp">Complains</a></td>
                <td class='box'><a href="viewfeedback.jsp">Feedback</a></td>

            </tr>
        </table>
        </div>
        
        <div  class="option">
                 
            <table cellspacing="10px" cellpadding="10px">
            <tr align='center'>
                <td  class='logintheme' width=100%><a  href="login.jsp"  style="color:white;font-size: 20px">Log Out</a></td>
            </tr>
        </table>
            
        </div>
        </div>
        
        <div class="slogan">
            <h1 style=color:black>Clients Sign Up Details </h1>
            <br>
	
        </div>
        
        
        <table width="80%" align="center" style="margin-top:30px" cellspacing="20px">
            
            <tr align="center" style="background-color: bisque;font-size: 30px">
                
                <td>name1</td>
                <td>mailId</td>
                <td>contact</td>
                <td>dOB</td>
                <td>gender</td>
                <td>custId</td>
                <td>password</td>
                <td>address</td>
                <td>city</td>
  
            </tr>
            
            <%for(int i=0;i<list1.size();i++)
            {%>
            <tr align="center" style="color: chocolate;font-size: 20px">
                
                <td><strong><%=list1.get(i)%></strong></td>
                <td><strong><%=list2.get(i)%></strong></td>
                <td><strong><%=list3.get(i)%></strong></td>
                <td><strong><%=list4.get(i)%></strong></td>
                <td><strong><%=list5.get(i)%></strong></td>
                <td><strong><%=list6.get(i)%></strong></td>
                <td><strong><%=list7.get(i)%></strong></td>
                <td><strong><%=list8.get(i)%></strong></td>
                <td><strong><%=list9.get(i)%></strong></td>
                
            </tr>
            <%}%>
            
        </table>



	
    </body>
</html>    