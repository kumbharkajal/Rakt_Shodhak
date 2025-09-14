<%@ page import="java.sql.*"%>

<!DOCTYPE html>
<html>
	<head>
		<title>Home Page</title>

		<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
   		<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>    
   		<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>

   		<style type="text/css">
		   	body {
		        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
		    }

		    .jumbotron {
		        background-color: #58C4E7;
		        color: white;
		        text-align: center;
		        padding: 15px;
		        margin-bottom: 0;
		    }

		    #tagline {
		        margin-top: -10px;
		        font-style: italic;
		    }

		    .well{
				font-size: 20px;
				background-color: #58C4E7;
			}

			.well:hover{
				background-color: black;
				color: white;
				cursor: pointer;
			}

			a{
				text-decoration: none;
				color: #000123;
			}

			a:hover{
				text-decoration: none;
				color: white;
			}

			
		   /*  a{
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
		    }*/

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
		        display: block;
		        color: black;
		        text-align: center;
		        padding: 28px 40px;
		    }

		    li.navitem a:hover {
		        color: black;
		        background-color: #58C4E7;
		        border-radius: 5px;
		        text-decoration: none;
		        padding: 14px 20px;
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
		        display: block;
		        color: black;
		        text-align: center;
		        padding: 28px 40px;
		    }

		    li.navitem a:hover {
		        color: black;
		        background-color: #58C4E7;
		        border-radius: 5px;
		        text-decoration: none;
		        padding: 14px 20px;
		    }

		     .container {
		        background-color: #f9f9f9;
		        border-radius: 5px;
		        padding: 30px;
		        margin-bottom: 20px;
		        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
		    }

		    .home{
		    	background-color: white;
		    	color: black
		    }
                    
                    .team{
                        border-radius: 800px;
                    }
                    
   		</style>
	</head>
	<body>
            <div class="container-fluid home">
 			<ul class="navbar">
            <%
                            String uname=request.getParameter("uname");
                            String pass=request.getParameter("pass");
                            
                            try{
                                Class.forName("com.mysql.jdbc.Driver");
                                Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db", "root", "");

                                Statement st=conn.createStatement();
                                
                                String sql="select * from signin where email="+uname+" and password="+pass+"";
                                
                                ResultSet rs=st.executeQuery(sql);
                                
                                while(rs.next())
                                {
                                    %>
                
               
                            <li class="navitem"><a href="view_profile.jsp?id=<%=rs.getInt("signin_id")%>">Profile</a></li>
			      
                               <%
                                }    
                                conn.close();
                            }
                            
                            catch(Exception e)
                            {
                                out.print(e);
                            }
                        %>

                         <li class="navitem"><a href="#contactus_id">Contact Us</a></li>
			    <li class="navitem"><a href="#aboutus_id">About Us</a></li>
			    <li class="navitem"><a href="#home_id">Home</a></li>
                            <li class="navitem"><a href="signin.html">Sign In</a></li>
                            <li class="navitem"><a href="index.html">Log In</a></li>
			</ul>
 		</div>
                                 
                       
 		<div class="jumbotron">
		    <h2><img src="logo of project.png" width="100px"><font color="black">RAKT</font>SHODHAK</h2>
		    <p id="tagline"></p>
		</div>

		<div class="container">
		    <div id="myCarousel" class="carousel slide" data-ride="carousel">
		        <ol class="carousel-indicators">
		            <li data-target="#myCarousel" data-slide-to="0" class="active"></li>
		            <li data-target="#myCarousel" data-slide-to="1"></li>
		            <li data-target="#myCarousel" data-slide-to="2"></li>
		            <li data-target="#myCarousel" data-slide-to="3"></li>
		        </ol>
		        <div class="carousel-inner">
		            <div class="item active">
		                <img src="hos1.jpg" alt="Slide 1">
		            </div>
		            <div class="item">
		                <img src="hos2.jpg" alt="Slide 2">
		            </div>
		            <div class="item">
		                <img src="doc1.jpg" alt="Slide 3">
		            </div>
		            <div class="item">
		            	<img src="hos3.jpg" alt="Slide 4">
		            </div>
		        </div>
		        <a class="left carousel-control" href="#myCarousel" data-slide="prev">
		            <span class="glyphicon glyphicon-chevron-left"></span>
		            <span class="sr-only">Previous</span>
		        </a>
		        <a class="right carousel-control" href="#myCarousel" data-slide="next">
		            <span class="glyphicon glyphicon-chevron-right"></span>
		            <span class="sr-only">Next</span>
		        </a>
		    </div>
		</div>
			
	<div class="container about-section" id="aboutus_id">
		<h3>About Us</h3>

		<h4>About this site</h4>
	    <p>
	        At RAKT SHODHAK, we understand the critical importance of timely access to blood supplies, especially during emergencies. Our mission is to bridge the gap between blood banks and recipients, making it easier for individuals and organizations to find and provide life-saving blood
			With our user-friendly interface and comprehensive database, finding nearby blood, and accessing real-time blood availability updates has never been easier. A recipient in urgent need of blood, RAKT SHODHAK is here to support you every step of the way.

			Feel free to adjust and personalize it according to the specific details
		</p>

		<h4>About Team</h4>

		<div class="row">
			<div class="img col-sm-3 text-center">
				<img src="kajal.JPG" width="70%" class="team">
				<p>Kajal Kumbhar</p>
			</div>

			<div class="img col-sm-3 text-center">
				<img src="vedant.JPG" width="70%" class="team">
				<p>Vedant Gangadhar</p>
			</div>

			<div class="img col-sm-3 text-center">
				<img src="vivek.JPG" width="70%" class="team">
				<p>Vivek Jadhav</p>
			</div>

			<div class="img col-sm-3 text-center">
				<img src="pushkar.JPG" width="70%" class="team">
				<p>Pushkar Bhoite</p>
			</div>
		</div>
                
                <br><br>
                
                <p align="center">
                    Our website is committed to ensuring a stable supply of blood for those who needed. Through our website we strive to provide lifesaving blood to communities. Together, we aim to make a difference in saving lives and promoting health and well-being.
                </p>
	   
	</div>

	<div class="container text-center" id="home_id">
			<div class="row">
				<div class="col-sm-3">
					<a href="blood_bank.html">
                                            <img src="bloodbank.jpg" width="250px">
						<div class="well">
							Blood Bank
						</div>
					</a>
				</div>

				<div class="col-sm-3">
					<a href="blood_group.html">
                                            <img src="bloodgroup.jpg" width="250px">
						<div class="well">
							Blood Group
						</div>
					</a>
				</div>

				<div class="col-sm-3">
					<a href="registered_donors.jsp">
                                            <img src="donors.jpg" width="250px">
						<div class="well">
							Donors
						</div>
					</a>
				</div>

				<div class="col-sm-3">
					<a href="thalassemia.html">
                                            <img src="thalassemiaa.jpg" width="250px">
						<div class="well">
							Know about Thalassemia
						</div>
					</a>
				</div>

			</div>
		</div>
            
                <div class="container text-center">
                    <div class="col-sm-6">
                        <a href="register.html">
                        <h2 align="center">Want to be a donor?</h2>
                        </div>
                    
                         <div>
                            <div class="well">
				Click Here!!!
                    	</div>
                    </div>
                    </a>
		</div>

		<div class="container" id="contactus_id">
		    <h3>Contact Us</h3>
		        <div class="col-sm-6">
		           <img src="contactus.jpg" width="100%">
		        </div>

		        <div class="col-sm-6">
		            <form class="form" name="f1">
		                <table class="table" cellpadding="5" align="center">
		                    <div class="form-group">
		                        <input type="text" name="fname" placeholder="First Name" class="form-control">
		                    </div>

		                    <div class="form-group">
		                        <input type="text" name="lname" placeholder="Last Name" class="form-control">
		                    </div>

		                    <div class="form-group">
		                        <input type="text" name="phoneno" placeholder="Phone No." class="form-control">
		                    </div>

		                    <div class="form-group">
		                        <input type="text" name="email" placeholder="Email" class="form-control">
		                    </div>

		                    <div class="form-group">
		                        <textarea  placeholder="Messeage" class="form-control" rows="5" name="message"></textarea>
		                    </div>

		                    <div class="form-group" align="center">
                                        <button type="submit" class="btn btn-success" onclick="contact_us.jsp">Submit</button>
		                    </div>

		                </table>
		            </form>
                    </div>
		</div>
	</body>
</html>

