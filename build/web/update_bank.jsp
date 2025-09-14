<%@ page import="java.sql.*;"%>

<%
    int bb_id=Integer.parseInt(request.getParameter("bb_id"));
    String blood_bank=request.getParameter("blood_bank");
    String phoneno=request.getParameter("phoneno");
    String email=request.getParameter("email");
    String address=request.getParameter("address");
    String blood_group=request.getParameter("blood_group");
    
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db", "root", "");
        
        Statement st=conn.createStatement();
        
        String sql="update blood_bank set blood_bank_name=?, phoneno=?, email=?, address=?, blood_group_available=?  where bb_id="+bb_id;
    
        PreparedStatement ps=conn.prepareStatement(sql);
        ps.setString(1, blood_bank);
        ps.setString(2, phoneno);
        ps.setString(3, email);
        ps.setString(4, address);
        ps.setString(5, blood_group);
  
       int i=ps.executeUpdate();
       
       if(i>0)
       {
           response.sendRedirect("admin_dashboard.html");
       }
       
       else
       {
           out.print("Update fail");
       }
    }
    
    
    catch(Exception e)
    {
        out.print(e);
    }
    
%>