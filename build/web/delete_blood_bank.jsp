<%@ page import="java.sql.*;"%>

<%
    int bb_id=Integer.parseInt(request.getParameter("bb_id"));
    
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db", "root", "");
        
        Statement st=conn.createStatement();
        
        int i=st.executeUpdate("delete from blood_bank where bb_id="+bb_id);
        
        response.sendRedirect("view_blood_bank.jsp");
   
    }
    
    catch(Exception e)
    {
        out.print(e);
    }
%>