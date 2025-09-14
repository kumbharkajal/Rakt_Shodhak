<%@ page import="java.sql.*"%>

<% 
    String uname=request.getParameter("uname");
    String pass=request.getParameter("pass");
    
    try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection
        ("jdbc:mysql://localhost:3306/blood_bank_db","root","");
        
        Statement st=conn.createStatement();
        
        int i=st.executeUpdate("insert into login (USERNAME, PASSWORD)values('"+uname+"','"+pass+"')");
        
        response.sendRedirect("login_auth.jsp");
    }
    catch(Exception e)
    {
        System.out.print(e);
    }

 %>