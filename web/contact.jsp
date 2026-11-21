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
            font-size: 18px;
            width:300px;
           margin-left:1300px;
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
        margin-left: -200px;
        margin-top: -10px;
	width:100%;
	height:100px;
        position: relative;
        animation: bankease2 1s;
}
@keyframes bankease2
{
    from{top:100%}
    to{top:0%}
}
.formtheme{

    margin-left:650px;
    background-color:rgba(255,239,230,0.6);
    color:white;
    width:600px;
    height: 420px;
    margin-top:-80px;
    font-family: arial;
    font-size:12px;
    border:double; 
    position: relative;
    animation: bankease6 1s;
}
@keyframes bankease6
{
    from{top:100%}
    to{top: 0%}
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
                <td class='current'><a  href="contact.jsp">contact</a></td>
                <td class='box'><a  href="job.jsp">jobs</a></td>
            </tr>
        </table>
        </div>
        
        <div  class="option">
                 
            <table cellspacing="10px" cellpadding="10px">
            <tr align='center'>
                <td class='signuptheme' width=50%><a  href="signup.jsp"  style="color:white;font-size: 20px">Sign up</a></td>
                <td  class='logintheme' width=50%><a  href="login.jsp"  style="color:white;font-size: 20px">Log in</a></td>
            </tr>
        </table>
            
        </div>
        </div>
        
        <div class="slogan">
            <h2 style=color:black>FILL UP THIS FORM IN ORDER TO CONTACT USS</h2>
          
        </div>
           
      
        <div  class="services">
	<table  width="50%" align=center  style="margin-top:50px"  cellpadding=30px>
	<tr>
	<td><img src="images/location.jpeg" width=50px  height=50px  style=border-radius:60px>www.bankease.com</td>
	</tr>
        
        <tr>
        <td><img src="images/mail.jpeg" width=50px  height=50px  style=border-radius:60px>info.bankease@bankease.ac.in</td>
	</tr>
        
        <tr>
        <td><img src="images/message.jpeg"  width=50px  height=50px  style=border-radius:60px>+91-788XXXXXXX</td>
	</tr>
        
        <tr>
        <td><img src="images/contact.jpeg"  width=50px  height=50px  style=border-radius:60px>+91-956XXXXXXX | 7031-4785478</td>
	</tr>
        
	</table>
	</div>

            
        
 <div  class="formtheme">
     
            <form  action="contactcode.jsp">
                
            <table  cellspacing="40px"   align="center" style="color:black">
                
                <tr>
                    <td><strong>Full Name</strong></td>
                    <td><input type="text" class="texttheme" name="fnm" placeholder="Enter Name" style="height:30px;width:150%"  required></td>
                </tr>
                
                <tr>
                    <td><strong>Mail id</strong></td>
                    <td><input type="email"  class="texttheme" name="mail" placeholder="Enter Mail ID" style="height:30px;width:150%" required></td>
                </tr>
                
                <tr>
                    <td><strong>Contact</strong></td>
                    <td><input type="number" class="texttheme" name="cont" placeholder="Enter Contact" style="height:30px;width:150%" required></td>
                </tr>
          
                <tr>
                    <td><strong>Enquiry</strong></td>
                    <td colspan="3"><input type="text" class="texttheme" name="enq" placeholder="Enter Enquiry" style="height:60px;width:150%" required></td>
                </tr>
                
                
                

                  
                
                
                <tr align="center">
                    <td colspan="2"><input type="submit" value="Enquiry Send"  class="btntheme"></td>
                </tr>
            </table>            
                </form>
        </div>
       

        
        </div>

	</div>

	
    </body>
</html>    