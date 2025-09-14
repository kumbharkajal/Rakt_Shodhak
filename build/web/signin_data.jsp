<%@ page import="java.sql.*"%>

<% 
    String name=request.getParameter("name");
    String age=request.getParameter("age");
    String phoneno=request.getParameter("phoneno");
    String email=request.getParameter("email");
    String gender=request.getParameter("gender");
    String blood_group=request.getParameter("blood_group");
    String disease=request.getParameter("disease");  
    String password=request.getParameter("password");
    String retype_password=request.getParameter("retype_password");
    
    try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection
        ("jdbc:mysql://localhost:3306/blood_bank_db","root","");
        
        Statement st=conn.createStatement();
        
        int i=st.executeUpdate("insert into signin (name, age, phoneno, email, gender, blood_group, disease, password, retype_password)values('"+name+"','"+age+"','"+phoneno+"','"+email+"','"+gender+"','"+blood_group+"','"+disease+"','"+password+"','"+retype_password+"')");
        
        response.sendRedirect("homepage.jsp");

    }
    catch(Exception e)
    {
        System.out.print(e);
    }

 %>