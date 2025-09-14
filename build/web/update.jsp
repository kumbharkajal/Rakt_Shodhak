<%@ page import="java.sql.*;"%>

<%
    int id=Integer.parseInt(request.getParameter("signin_id"));
    String name=request.getParameter("name");
    String age=request.getParameter("age");
    String phoneno=request.getParameter("phoneno");
    String email=request.getParameter("email");
    String gender=request.getParameter("gender");
    String blood_group=request.getParameter("blood_group");
    String disease=request.getParameter("disease");   
    String password=request.getParameter("password");   
    String retype_password=request.getParameter("retype_password");   

    
    try{
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db", "root", "");
        
        Statement st=conn.createStatement();
        
        String sql="update signin set name=?, age=?, phoneno=?, email=?, gender=?, blood_group=?, password=?, retype_password=? where signin_id="+id;
    
        PreparedStatement ps=conn.prepareStatement(sql);
        ps.setString(1, name);
        ps.setString(2, age);
        ps.setString(3, phoneno);
        ps.setString(4, email);
        ps.setString(5, gender);
        ps.setString(6, blood_group);
        ps.setString(7, password);
        ps.setString(8, retype_password);
        
       int i=ps.executeUpdate();
       
       if(i>0)
       {
           //out.print("Record updated");
           response.sendRedirect("homepage.jsp");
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