<%@ page import="java.sql.*;"%>

<%
    int group_id=Integer.parseInt(request.getParameter("group_id"));
    String blood_bank=request.getParameter("blood_bank");
    String blood_group=request.getParameter("blood_group");
    String whole_blood=request.getParameter("whole_blood");
    String platelet=request.getParameter("platelet");
    String plasma=request.getParameter("plasma");
    String red_blood_cells=request.getParameter("red_blood_cells");
    String location=request.getParameter("location");
    
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db", "root", "");
        
        Statement st=conn.createStatement();
        
        String sql="update blood_group set blood_bank=?, blood_group=?, whole_blood=?, platelet=?, plasma=?, red_blood_cells=?, location=?  where group_id="+group_id;
    
        PreparedStatement ps=conn.prepareStatement(sql);
        ps.setString(1, blood_bank);
        ps.setString(2, blood_group);
        ps.setString(3, whole_blood);
        ps.setString(4, platelet);
        ps.setString(5, plasma);
        ps.setString(6, red_blood_cells);
        ps.setString(7, location);
        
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