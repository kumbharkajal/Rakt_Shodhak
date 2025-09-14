<%@ page import="java.sql.*"%>

<html>
<body>

            <%
                String email=request.getParameter("uname");
                String password=request.getParameter("pass");
            
                try{

                       Class.forName("com.mysql.jdbc.Driver");
                       Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db","root","");

                       Statement st=conn.createStatement();
 
                       String sql="select email, password, signin_id from signin where email='"+email+"' and password='"+password+"'";
                              
                       ResultSet rs=st.executeQuery(sql);
                       
                       String userx="";
                       String passx="";
                        
                       while(rs.next())
                       {
                           userx=rs.getString("email");
                           passx=rs.getString("password");
                       
                        if(userx.equals(email) && passx.equals(password))
                        {
                            response.sendRedirect("homepage.jsp");
                            
                        }                        
   
                    }
                        if(email.equals("admin") && password.equals("admin@123"))
                        {
                            response.sendRedirect("admin_dashboard.html");
                        }
                        
                        else
                        {
                            response.sendRedirect("signin.html");
                        }
                        conn.close();
                       
                }
                
                    catch(Exception e)
                    {
                        out.print(e);
                    }
            %>   
                        
</body>
</html>
