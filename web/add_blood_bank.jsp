<%@ page import="java.sql.*"%>

<% 
    String blood_bank=request.getParameter("blood_bank");
    String phoneno=request.getParameter("phoneno");
    String email=request.getParameter("email");
    String address=request.getParameter("address");    
    String blood_group=request.getParameter("blood_group");
        
    try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection
        ("jdbc:mysql://localhost:3306/blood_bank_db","root","");
        
        Statement st=conn.createStatement();
        
        int i=st.executeUpdate("insert into blood_bank (blood_bank_name, phoneno, email, address, blood_group_available)values('"+blood_bank+"','"+phoneno+"','"+email+"','"+address+"','"+blood_group+"')");
        
        response.sendRedirect("admin_dashboard.html");

    }
    catch(Exception e)
    {
        System.out.print(e);
    }

 %>