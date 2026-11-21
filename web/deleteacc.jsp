<%@include file="security.jsp" %>

<%@page import="java.sql.DriverManager,java.sql.ResultSet" %>   
<%@page import="java.sql.Connection,java.sql.PreparedStatement" %>   

<%
    String button = request.getParameter("del");
    int RESULT = 0;    

    if (button != null && button.equals("Delete"))
    {
        String custId   = request.getParameter("cid");
        String custPass = request.getParameter("pass");

        Class.forName("com.mysql.cj.jdbc.Driver");
            
        String dbHost = System.getenv("MYSQLHOST") != null ? System.getenv("MYSQLHOST") : "localhost";
        String dbPort = System.getenv("MYSQLPORT") != null ? System.getenv("MYSQLPORT") : "3306";
        String dbName = System.getenv("MYSQLDATABASE") != null ? System.getenv("MYSQLDATABASE") : "mysql";
        String dbUser = System.getenv("MYSQLUSER") != null ? System.getenv("MYSQLUSER") : "root";
        String dbPass = System.getenv("MYSQLPASSWORD") != null ? System.getenv("MYSQLPASSWORD") : "root";
        Connection connection = DriverManager.getConnection("jdbc:mysql://" + dbHost + ":" + dbPort + "/" + dbName + "?useSSL=false&allowPublicKeyRetrieval=true", dbUser, dbPass);
               
      
        PreparedStatement ps = connection.prepareStatement(
            "select * from custsignup where custId=? and password=?");

       
        ps.setString(1, custId);
        ps.setString(2, custPass);
        
        ResultSet rs = ps.executeQuery();

        if (rs.next())
        {
         
            PreparedStatement ps1 = connection.prepareStatement(
                "delete from custsignup where custId=? and password=?");
            ps1.setString(1, custId);
            ps1.setString(2, custPass);
            ps1.executeUpdate();

            session.invalidate();
            connection.close();
            response.sendRedirect("login.jsp");
        }
        else
        {
            RESULT = 1;
            connection.close();
        }
    } 
%>

<html>
    <style>
body {
    background-image: url('images/dashboard_ background.jpg');
    background-repeat: no-repeat;
    background-size: cover;   
    height: 100%;
    width: 100%;
}
.frontdiv {
    background-color: rgba(255,239,230,0.6);
    width: 100%;
    height: 100%;
}
.logo {
    width: 300px;
    margin-left: 100px;
    position: relative;
    animation: bankease3 1s;
}
@keyframes bankease3 { from{top:-100%} to{top: 0%} }
.menu {
    margin-left: 480px;
    margin-top: -45px;
    position: relative;
    animation: bankease1 1s;
}
@keyframes bankease1 { from{top:-100%} to{top: 0%} }
.option {
    font-size: 20px;
    width: 200px;
    margin-left: 1350px;
    margin-top: -55px;
    position: relative;
    animation: bankease4 1s;
}
@keyframes bankease4 { from{top:-100%} to{top: 0%} }
.tabtheme {
    text-transform: uppercase;
    font-size: 18px;
    font-family: arial;
    height: 40px;
    margin-top: -60px;
    width: 550px;
}
a { color: black; text-decoration: none; }
.box:hover { background-color: rgba(139,105,20,0.5); }
.current { background-color: rgba(139,105,20,0.5); color: white; }
.logintheme {
    background-color: rgba(139,105,20,1.0);
    color: white;
    border: double;
    transition: transform .2s;
    font-size: 12px;
}
.logintheme:hover { transform: scale(1.3); background-color: rgba(139,105,20,0.5); color: white; }
.slogan {
    margin-top: 50px;
    text-align: center;
    font-family: Arial Rounded MT;
    font-size: 24px;
}
.formtheme {
    margin-left: 480px;
    background-color: rgba(255,239,230,0.6);
    color: white;
    width: 550px;
    height: 280px;
    margin-top: 80px;
    font-family: arial;
    font-size: 12px;
    border: double;
    position: relative;
    animation: bankease5 1s;
}
@keyframes bankease5 { from{top:100%} to{top:0%} }
.btntheme {
    font-size: 18px;
    width: 300px;
    background-color: rgba(139,105,20,1.0);
    color: white;
    height: 30px;
}
.btntheme:hover { background-color: rgba(139,105,20,0.5); color: white; }
    </style>

    <body>
        <div style="background-color:rgba(255,255,255,0.6);width:100%;height:80px;">
            <div class="logo">
                <a href="home.jsp"><img src="images/logo1.png" width="150px" height="80px"></a>
            </div>
            <div class="menu">
                <table class='tabtheme'>
                    <tr align='center'>
                        <td class='box'><a href="client_dashboard.jsp">dashboard</a></td>
                        <td class='box'><a href="account.jsp">account</a></td>              
                        <td class='box'><a href="passwordchange.jsp">settings</a></td>
                        <td class='current'><a href="deleteacc.jsp">delete</a></td>
                        <td class='box'><a href="complain.jsp">complain</a></td>
                    </tr>
                </table>
            </div>
            <div class="option">
                <table cellspacing="10px" cellpadding="10px">
                    <tr align='center'>
                        <td class='logintheme' width=100%>
                            <a href="destroysession.jsp" style="color:white;font-size:20px">Log Out</a>
                        </td>
                    </tr>
                </table>
            </div>
        </div>
        
        <div class="slogan">
            <h2 style="color:black">DELETE YOUR ACCOUNT</h2>
        </div>

        <div class="formtheme">
            <form action="deleteacc.jsp">
                <table cellspacing="30px" align="center" style="color:black">
                    <tr>
                        <td><strong>ID</strong></td>
                        <td><input type="text" name="cid" placeholder="Enter ID" style="height:30px;width:100%" required></td>
                    </tr>
                    <tr>
                        <td><strong>Password</strong></td>
                        <td><input type="password" name="pass" placeholder="Enter Password" style="height:30px;width:100%" required></td>
                    </tr>
                    <tr align="center">
                        <td colspan="2">
                            <%
                                if (button != null && RESULT == 1) {
                            %>
                                <font color="red" style="font-size:15px">
                                    Invalid ID or Password. Account not deleted.
                                </font>
                            <%
                                }
                            %>
                        </td>
                    </tr>
                    <tr align="center">
                        <!-- value must match what the Java code checks: button.equals("Delete") -->
                        <td colspan="2">
                            <input type="submit" name="del" value="Delete" class="btntheme">
                        </td>
                    </tr>
                </table>      
            </form>
        </div>
    </body>
</html>
