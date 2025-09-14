<%@ page import="java.sql.*"%>

<% 
    String fname=request.getParameter("fname");
    String lname=request.getParameter("lname");
    String phoneno=request.getParameter("phoneno");
    String email=request.getParameter("email");
    String message=request.getParameter("message");
    
    try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection
        ("jdbc:mysql://localhost:3306/blood_bank_db","root","");
        
        Statement st=conn.createStatement();
        
        int i=st.executeUpdate("insert into contactus (fname, lname, phoneno, email, message)values('"+fname+"','"+lname+"','"+phoneno+"','"+email+"','"+message+"')");
        
        response.sendRedirect("homepage.html");

    }
    catch(Exception e)
    {
        System.out.print(e);
    }

 %>