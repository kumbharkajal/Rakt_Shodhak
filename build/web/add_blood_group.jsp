<%@ page import="java.sql.*"%>

<% 
    String blood_bank=request.getParameter("blood_bank");
    String blood_group=request.getParameter("blood_group");
    String whole_blood=request.getParameter("whole_blood");
    String platelet=request.getParameter("platelet");
    String plasma=request.getParameter("plasma");
    String red_blood_cells=request.getParameter("red_blood_cells");  
    String location=request.getParameter("location");  
        
    try
    {
        Class.forName("com.mysql.jdbc.Driver");
        Connection conn=DriverManager.getConnection
        ("jdbc:mysql://localhost:3306/blood_bank_db","root","");
        
        Statement st=conn.createStatement();
        
        int i=st.executeUpdate("insert into blood_group (blood_bank, blood_group, whole_blood, platelet, plasma, red_blood_cells, location)values('"+blood_bank+"','"+blood_group+"','"+whole_blood+"','"+platelet+"','"+plasma+"','"+red_blood_cells+"', '"+location+"')");
        
        response.sendRedirect("admin_dashboard.html");

    }
    catch(Exception e)
    {
        System.out.print(e);
    }

 %>