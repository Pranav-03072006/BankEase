<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>
    <%@page import="java.sql.Connection,java.sql.PreparedStatement" %>

        <% String passId=request.getParameter("pid"); String oldPass=request.getParameter("opass"); String
            newPass=request.getParameter("npass"); String confirmPass=request.getParameter("cpass");
            Class.forName("com.mysql.cj.jdbc.Driver"); String dbHost=System.getenv("MYSQLHOST") !=null ?
            System.getenv("MYSQLHOST") : "localhost" ; String dbPort=System.getenv("MYSQLPORT") !=null ?
            System.getenv("MYSQLPORT") : "3306" ; String dbName=System.getenv("MYSQLDATABASE") !=null ?
            System.getenv("MYSQLDATABASE") : "mysql" ; String dbUser=System.getenv("MYSQLUSER") !=null ?
            System.getenv("MYSQLUSER") : "root" ; String dbPass=System.getenv("MYSQLPASSWORD") !=null ?
            System.getenv("MYSQLPASSWORD") : "root" ; Connection connection=DriverManager.getConnection("jdbc:mysql://"
            + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true" , dbUser, dbPass);
            PreparedStatement ps=connection.prepareStatement("select * from authtable where id=? and password=?");
            ps.setString(1,passId); ps.setString(2,oldPass); ResultSet rs=ps.executeQuery(); if(rs.next()) {
            if(newPass.equals(confirmPass)) { PreparedStatement ps1=connection.prepareStatement("update authtable set
            password=? where id=?"); ps1.setString(1,newPass); ps1.setString(2,passId); ps1.executeUpdate();
            response.sendRedirect("auth_dashboard.jsp"); } else { out.println(" New Password and Confirm Password does
            not match ");
        }
    }
    
    else
    {
        out.println(" Invalid Id/Password ");
    }
    

     connection.close();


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
            
            margin-left:570px;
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
         border:double;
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
        border:double;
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
    height: 400px;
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
	
        <div  style=" background-color:rgba(255,255,255,0.6);width:100%;height:80px;">
            <div class="logo">
                <a href="home.jsp"><img src="images/logo1.png" width="150px" height="80px"> </a>
            </div>

            <div class="menu">

                <table class='tabtheme'>
                    <tr align='center'>
                        <td class='current'><a href="home.jsp">home</a></td>
                        <td class='box'><a href="authpasswordchange.jsp">settings</a></td>
                        <td class='box'><a href="showcomplain.jsp">complain</a></td>
                        <td class='box'><a href="showclients.jsp">clients</a></td>
                        <td class='box'><a href="showfeedback.jsp">feedback</a></td>

                    </tr>
                </table>
            </div>

            <div class="option">

                <table cellspacing="10px" cellpadding="10px">
                    <tr align='center'>
                        <td class='logintheme' width=100%><a href="login.jsp" style="color:white;font-size: 20px">Log
                                Out</a></td>
                    </tr>
                </table>

            </div>
            </div>

            <div class="slogan">
                <h2 style=color:black>CHANGE YOUR PASSWORD IN ONE STEP</h2>
            </div>



            <div class="formtheme">

                <form action="passwordchangecode.jsp">

                    <table cellspacing="40px" align="center" style="color:black">
                        <tr>
                        <tr align="center">
                            <td align='center' colspan='2' style='color:red'>
                                <%if(RESULT==1) {%>
                                    new password & confirm new password doesn't match
                                    <%}%>
                                        <%if(RESULT1==1) {%>
                                            invalid id/old password
                                            <%}%>
                            </td>

                        </tr>
                        </tr>
                        <tr>
                            <td><strong>ID</strong></td>
                            <td><input type="text" class="texttheme" name="pid" placeholder="Enter ID"
                                    style="height:30px;width:100%" required></td>
                        </tr>


                        <tr>
                            <td><strong>Old Password</strong></td>
                            <td><input type="password" class="texttheme" name="opass" placeholder="Enter Old Password"
                                    style="height:30px;width:100%" required></td>
                        </tr>

                        <tr>
                            <td><strong>New Password</strong></td>
                            <td><input type="password" class="texttheme" name="npass" placeholder="Enter New Password"
                                    style="height:30px;width:100%" required></td>
                        </tr>

                        <tr>
                            <td><strong>Confirm Password</strong></td>
                            <td><input type="password" class="texttheme" name="cpass"
                                    placeholder="Enter Confirm Password" style="height:30px;width:100%" required></td>
                        </tr>



                        <tr align="center">
                            <td colspan="2"><input type="submit" value="Submit" class="btntheme"></td>
                        </tr>


                    </table>

                </form>

            </div>

            </body>

            </html>