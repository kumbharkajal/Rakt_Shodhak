<%@ page import="java.sql.*"%>

<% 
    String name=request.getParameter("name");
    String age=request.getParameter("age");
    String phoneno=request.getParameter("phoneno");
    String email=request.getParameter("email");
    String gender=request.getParameter("gender");
    String blood_group=request.getParameter("blood_group");
    String disease=request.getParameter("disease");    
    
    try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection
        ("jdbc:mysql://localhost:3306/blood_bank_db","root","");
        
        Statement st=conn.createStatement();
        
        int i=st.executeUpdate("insert into register (NAME, AGE, PHONENO, EMAIL, GENDER, BLOOD_GROUP, DISEASE)values('"+name+"','"+age+"','"+phoneno+"','"+email+"','"+gender+"','"+blood_group+"','"+disease+"')");
        
        response.sendRedirect("homepage.html");

    }
    catch(Exception e)
    {
        System.out.print(e);
    }

 %>