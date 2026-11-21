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
    margin-top:150px;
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
                <td class='current'><a  href="auth_dashboard.jsp">Dashboard</a></td>
                <td class='box'><a href="viewclients.jsp">Clients</a></td>    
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
            <h1 style=color:black>Welcome Sir </h1>
            <h3>BankEase Faster Banking- Made Easy Your Way</h3>
            <br>
	<table align=center width=50%>
	<tr>
	<td style="color:8B6914;font-size: 18px;"><marquee scrollamount=15>
	YOU CAN VIEW CLIENTS, COMPLAINS & THERE FEEDBACK IN JUST ONE CLICK
	</marquee></td>
	</tr>
	</table>
        </div>

	<div  class="services">
	<table  width="50%" align=center  style="margin-top:30px"  cellpadding=10px>
	<tr>
            <td><a href="viewclients.jsp"><img src="images/a1-removebg-preview.png"  width=300px  height=250px  style=border-radius:60px></td>
            <td><a href="viewcomplains.jsp"><img src="images/a2-removebg-preview.png"  width=300px  height=250px  style=border-radius:60px></td>
            <td><a href="viewfeedback.jsp"><img src="images/a3-removebg-preview.png"  width=300px  height=250px  style=border-radius:60px></td>
            <td><a href="viewjobs.jsp"><img src="images/a4-removebg-preview.png"  width=300px  height=250px  style=border-radius:60px></a></td>

            
	</tr>
	</table>
	</div>

        
       






	
    </body>
</html>    