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

    margin-left:700px;
    background-color:rgba(255,239,230,0.6);
    color:white;
    width:550px;
    height: 470px;
    margin-top:-5px;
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
                <td class='box'><a  href="contact.jsp">contact</a></td>
                <td class='current'><a  href="job.jsp">jobs</a></td>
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
            <h2 style=color:black>RETD. ARMY OFFICERS CAN FILL THIS FORM & APPLY FOR SERVICE</h2>
          
        </div>
           
            
            
        <div  class="services">
            <table  width="50%" align=center  style="margin-top:-40px;margin-left:100px;"  cellpadding=50px>
                <tr>
                    <td><img src="images/army1.png"  width=500px  height=500px  style=border-radius:60px></td>
                </tr>
            </table>
        </div>    
        
        
 <div  class="formtheme">
            <form  action="jobcode.jsp">
            <table  cellspacing="20px"   align="center" style="color:black">
                
                <tr>
                    <td><strong>Full Name</strong></td>
                    <td><input type="text" class="texttheme" name="fnm" placeholder="Enter Name" style="height:30px;width:100%"  required></td>
                </tr>
                
                <tr>
                    <td><strong>Mail id</strong></td>
                    <td><input type="email"  class="texttheme" name="mail" placeholder="Enter Mail ID" style="height:30px;width:100%" required></td>
                </tr>
                
                <tr>
                    <td><strong>Contact</strong></td>
                    <td><input type="number" class="texttheme" name="cont" placeholder="Enter Contact" style="height:30px;width:100%" required></td>
                </tr>
                
                <tr>
                    <td><strong>Date of Birth</strong></td>
                    <td><input type="date" class="texttheme" name="dob" required></td>
                </tr>
                
                <tr>
                    <td ><strong>Gender</strong></td>
                        <td><select class="texttheme" name="gen">
                                   <option>Select Gender</option>
                                   <option>Male</option>
                                   <option>Female</option>
                        </select></td>
                </tr>              
                
                <tr>
                    <td><strong>Rank</strong></td>
                    <td><input type="text" class="texttheme" name="ran" placeholder="Enter Rank" style="height:30px;width:100%" required></td>
                </tr>
                
                <tr>
                    <td><strong>Address</strong></td>
                    <td><input type="text" class="texttheme" name="add" placeholder="Enter Address" style="height:30px;width:100%" required></td>
                </tr>  
                
                <tr>
                    <td><strong>City</strong></td>
                        <td><select  class="texttheme" name="city">
                                    <option>Select City</option>
                                    <option>Indore</option>
                                    <option>Ujjain</option>
                                    <option>Dewas</option>
                                    <option>Prithampur</option>
                        </select></td>
                </tr>
                
                
                

                  
                
                
                <tr align="center">
                    <td colspan="2"><input type="submit" value="Log In"  class="btntheme"></td>
                </tr>
            </table>            
                </form>
        </div>
       

        
        </div>

	</div>

	
    </body>
</html>    