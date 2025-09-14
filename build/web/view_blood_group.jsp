<%@ page import="java.sql.*"%>

<html>
<head>
	<title></title>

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

		    li.navitem a:hover {
		        color: black;
		        border-radius: 5px;
		        text-decoration: none;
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
  		</style>
</head>
<body>

	<div class="container-fluid home">
 			<ul class="navbar">
			    <li class="navitem"><a href="homepage.jsp">Contact Us</a></li>
			    <li class="navitem"><a href="homepage.jsp">About Us</a></li>
			    <li class="navitem"><a href="homepage.jsp">Home</a></li>
			</ul>
 		</div>

 		<div class="jumbotron">
		    <h2><img src="logo of project.png" width="100px"><font color="black">RAKT</font>SHODHAK</h2>
		    <p id="tagline"></p>
		</div>

		<br><br>
			<h3 class="text-center">Blood Group</h3>
		
			<table class="table table-bordered">
				<tr bgcolor="#58C4E7">
                                        <th>Sr. No.</th>
					<th>Blood Bank</th>
                                        <th>Blood Group</th>
					<th>Whole Blood</th>
					<th>Platlet</th>
					<th>Plasma</th>
					<th>Red Blood Cells</th>
<!--					<th>Platlets Additive Solutions</th>
					<th>Platlet Rich Plasma</th>
					<th>Platlet Concentrate</th>
					<th>Plasma</th>
					<th>Packed Red Blood Cells</th>
					<th>Leukoreduced Red Blood Cells</th>
					<th>Irradiated Red Blood Cells</th>
					<th>Fresh Frozen Plasma</th>
					<th>Cryopreipitate</th>
					<th>Cryo Poor Plasma</th> -->
                                        <th>Location</th>
                                        <th colspan="2">Action</th>
				</tr>
                                
                                 <%
                                     
                try{
                       Class.forName("com.mysql.jdbc.Driver");
                       Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db","root","");

                       Statement st=conn.createStatement();
                       String sql="select * from blood_group";
                       ResultSet rs=st.executeQuery(sql);
                       
                       while(rs.next())
                       {
                           %>
                           
                           <tr>
                               <td><%=rs.getInt("group_id")%></td>
                               <td><%=rs.getString("blood_bank")%></td>
                               <td><%=rs.getString("blood_group")%></td>
                               <td><%=rs.getString("whole_blood")%></td>
                               <td><%=rs.getString("platelet")%></td>
                               <td><%=rs.getString("plasma")%></td>
                               <td><%=rs.getString("red_blood_cells")%></td>
                               <td><%=rs.getString("location")%></td>
                               
                               <td align="center">
                                            <a href="update_blood_group.jsp?group_id=<%=rs.getInt("group_id")%>">
                                                <button class="btn btn-info">
                                                    <span class="glyphicon glyphicon-trash"></span> Update
                                                </button>
                                            </a>
                                        </td>
                                        
                                        <td align="center">
                                            <a href="delete_blood_group.jsp?group_id=<%=rs.getInt("group_id")%>">
                                                <button class="btn btn-info">
                                                    <span class="glyphicon glyphicon-trash"></span> Delete
                                                </button>
                                            </a>
                                        </td>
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
</body>
</html>