<%@ page import="java.sql.*;"%>

<%
    int group_id=Integer.parseInt(request.getParameter("group_id"));
    
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db", "root", "");
        
        Statement st=conn.createStatement();
        
        int i=st.executeUpdate("delete from blood_group where group_id="+group_id);
        
        response.sendRedirect("view_blood_group.jsp");
   
    }
    
    catch(Exception e)
    {
        out.print(e);
    }
%>