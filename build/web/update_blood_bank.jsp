<%@ page import="java.sql.*;"%>

<html>
<head>
	<title></title>

		<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
  		<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
  		<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>

  		<style type="text/css">
  			.container{
  				box-shadow: rgba(0,0,0,0.7);
  			}
  			.formdiv{
  				width: 50%;
  				padding: 10px;
  				/*background-color: rgba(0,0,0,0.2);
*/  				/*box-shadow: rgb(0,0,5);*/
  			}

  			.inputcls{
  				border:none;
  				border-bottom: 2px solid black;
  				text-decoration: none;
  			}

  				body {
		        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
		        background-color: #f2f2f2;
		    }

		    .jumbotron {
		        background-color: #58C4E7;
		        color: white;
		        text-align: center;
		        padding: 50px;
		        margin-bottom: 0;
		    }

		    #tagline {
		        margin-top: -10px;
		        font-style: italic;
		    }

		    ul.navbar {
		        background-color: white;
		        list-style-type: none;
		        margin: 0;
		        padding: 0;
		        overflow: hidden;
		        border-radius: 15px;
		        text-decoration: none;
		    }

		    li.navitem {
		        float: right;
		        text-decoration: none;
		    }

		    li.navitem {
		        display: block;
		        color: black;
		        text-align: center;
		        padding: 14px 20px;
		        text-decoration: none;
		    }

		    a{
		    	padding: 7px 10px;
		    	background-color: white;
		    	color: black;
		    	text-decoration: none;
		    	display: block;
		    	border-radius: 15px;
		    	text-decoration: none;
		    }

		    a:hover{
		    	background-color: #56B8FF;
		    	color: black;
		    	border-radius: 15px;
		    	text-decoration: none;
		    }

		    li.navitem a:hover {
		        color: black;
		        border-radius: 5px;
		        text-decoration: none;
		    }

  			
  		</style>

  		<script type="text/javascript">
  			function validation()
  			{
  				if(document.f1.blood_bank.value=="")
				{
					alert("Please enter blood bank name ");
					return false;
                                }

				if(document.f1.phoneno.value=="")
				{
					alert("Please enter phoneno");
					document.f1.phoneno.focus();
					return false;
				}

				if(document.f1.phoneno.value.length!=10)
				{
					alert("Please enter valid phoneno");
					document.f1.phoneno.focus();
					return false;
				}

				if(document.f1.email.value=="")
				{
					alert("Please enter email");
					document.f1.email.focus();
					return false;
				}

				if(document.f1.blood_group.value=="")
                                {
                                    alert("Please select blood group");
                                    return false;
                                }

				if(document.f1.address.value=="")
				{
					alert("Please enter address ");
					document.f1.address.focus();
					return false;
				}
  			}
  			
  		</script>

</head>
<body>
    
    <%
    int bb_id=Integer.parseInt(request.getParameter("bb_id"));
    
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db", "root", "");
        
        Statement st=conn.createStatement();
        
        String sql="select * from blood_bank where bb_id="+bb_id;
                                
        ResultSet rs=st.executeQuery(sql);
        
        while(rs.next())
        {
            %>

		<div class="container-fluid home">
 			<ul class="navbar">
			    <!--<li class="navitem"><a href="profile.jsp">Profile</a></li>-->
			    <li class="navitem"><a href="homepage.jsp">Contact Us</a></li>
			    <li class="navitem"><a href="homepage.jsp">About Us</a></li>
			    <li class="navitem"><a href="homepage.jsp">Home</a></li>
                            <li class="navitem"><a href="signin.html">Sign In</a></li>
			    <li class="navitem"><a href="index.html">Login</a></li>
			</ul>
 		</div>

 		<div class="jumbotron">
		    <h2><font color="black">RAKT</font>SHODHAK</h2>
		    <p id="tagline"></p>
		</div>

<div class="container">
	<div class="form formdiv">
            <form name="f1" autocomplete="off" method="post" action="update_bank.jsp">
                
                        <input type="hidden" name="bb_id" value="<%=rs.getInt("bb_id")%>">
                
			<div class="form-group">
                                <select name="blood_bank" class="form-control">
					<option value="" disabled selected>---Select Blood Bank---</option>
					<option value="Bharti">Bharti</option>
					<option value="Akshay Blood Bank">Akshay Blood Bank</option>
					<option value="Adhar Blood Center">Adhar Blood Center</option>
				</select>	
                            </div>

			<div class="form-group">
                            <input type="number" name="phoneno" class="form-control inputcls" placeholder="Phone No." value="<%=rs.getString("phoneno")%>">
			</div>

			<div class="form-group">
				<input type="email" name="email" class="form-control inputcls" placeholder="Email" value="<%=rs.getString("email")%>">
			</div>
                
                        <div class="form-group">
				<input type="text" name="address" class="form-control inputcls" placeholder="Address" value="<%=rs.getString("address")%>">
			</div>

			<div class="form-group">
				<select name="blood_group" class="form-control">
					<option value="" disabled selected>---Select Blood Group---</option>
					<option value="A+">A+</option>
					<option value="B+">B+</option>
					<option value="AB+">AB+</option>
					<option value="A-">A-</option>
					<option value="B-">B-</option>
					<option value="AB-">AB-</option>
					<option value="O+">O+</option>
					<option value="O-">O-</option>
					<option value="Bombay Blood Group">Bombay Blood Group</option>
				</select>
			</div>

			<div class="form-group text-center">
				<button class="btn btn-info" type="submit" onclick="return validation()">
					Submit
				</button>

				<button class="btn btn-info">
					Reset
				</button>
			</div>
		</form>
	</div>
</div>
                        
                         <%
        }   //end of while loop
   
    }
    
    catch(Exception e)
    {
        out.print(e);
    }
%>
</body>
</html>