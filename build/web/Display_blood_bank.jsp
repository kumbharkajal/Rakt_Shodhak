<%@ page import="java.sql.*"%>

<html>
<head>
	<title>Display Blood Bank</title>

		<link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
  		<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
  		<script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>
  		
  		<style type="text/css">
  		body {
		        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
		        background-color: #f2f2f2;
		    }

		    .jumbotron {
		        background-color: #58C4E7;
		        color: white;
		        text-align: center;
		        padding: 15px;
		        margin-bottom: 0;
		    }

		    /*.well{
				font-size: 20px;
				background-color: #58C4E7;
			}

			.well:hover{
				background-color: #;
				color: white;
				cursor: pointer;
			}*/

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

		    .btn{
				background-color: #56B8FF;
			}

			.search_btn{
				color: white;
			}

  		</style>

</head>
<body>

		<div class="container-fluid home">
 			<ul class="navbar">
			    <!--<li class="navitem"><a href="view_profile.jsp">Profile</a></li>-->
			    <li class="navitem"><a href="homepage.jsp">Contact Us</a></li>
			    <li class="navitem"><a href="homepage.jsp">About Us</a></li>
			    <li class="navitem"><a href="homepage.jsp">Home</a></li>
                            <li class="navitem"><a href="signin.html">Sign In</a></li>
                            <li class="navitem"><a href="index.html">Log In</a></li>
			</ul>
 		</div>

 		<div class="jumbotron">
		    <h2><img src="logo of project.png" width="100px"><font color="black">RAKT</font>SHODHAK</h2>
		    <p id="tagline"></p>
		</div>

		<br><br>
	
			<div class="container text-center" id="home_id">
			<div class="row">
				<div class="col-sm-3">
					<a href="blood_bank.html">
						<div class="well">
							Blood Bank
						</div>
					</a>
				</div>

				<div class="col-sm-3">
					<a href="blood_group.html">
						<div class="well">
							Blood Group
						</div>
					</a>
				</div>

				<div class="col-sm-3">
					<a href="registered_donors.jsp">
						<div class="well">
							Donors
						</div>
					</a>
				</div>

				<div class="col-sm-3">
					<a href="thalassemia.html">
						<div class="well">
							Know about Thalassemia
						</div>
					</a>
				</div>

			</div>
			
                        </div>
                <div class="container text-center" id="home_id">
			<h3 class="text-center">Blood Bank</h3>
		
			<table class="table table-bordered">
				<tr bgcolor="#58C4E7">
                                        <th>Sr. No.</th>
					<th>Blood Bank</th>
					<th>Phone Number</th>
					<th>Email</th>
					<th>Address/Map</th>
					<th>Blood Groups Available</th>
				</tr>
                                
                                 <%
                                     
                String email=request.getParameter("email");
                String blood_bank=request.getParameter("search_blood_bank");
                String search_blood_bank=request.getParameter("search_blood_bank");
                
                try{
                       Class.forName("com.mysql.jdbc.Driver");
                       Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db","root","");

                       Statement st=conn.createStatement();
                       
                       int i=st.executeUpdate("insert into blood_bank_request (email, blood_bank)values('"+email+"','"+blood_bank+"')");

//                    response.sendRedirect("homepage.html");
                      
                 String sql="select * from blood_bank where blood_bank_name='"+search_blood_bank+"'";
                              
                       ResultSet rs=st.executeQuery(sql);
                       
                       while(rs.next())
                       {
                           %>
                           
                           <tr>
                               <td><%=rs.getInt("bb_id")%></td>
                               <td><%=rs.getString("blood_bank_name")%></td>
                               <td><%=rs.getString("phoneno")%></td>
                               <td><%=rs.getString("email")%></td>
                               <td><%=rs.getString("address")%></td>
                               <td><%=rs.getString("blood_group_available")%></td>
                           </tr>
                       <%
                       }
                       conn.close();
                    }
                    catch(Exception e)
                    {
                        System.out.print(e);
                    }
                    %>   
                        </table>

		</div>
</body>
</html>
