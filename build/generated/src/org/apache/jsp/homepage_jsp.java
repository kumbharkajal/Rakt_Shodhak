package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class homepage_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("\t<head>\n");
      out.write("\t\t<title>Home Page</title>\n");
      out.write("\n");
      out.write("\t\t<link rel=\"stylesheet\" href=\"https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css\">\n");
      out.write("   \t\t<script src=\"https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js\"></script>    \n");
      out.write("   \t\t<script src=\"https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js\"></script>\n");
      out.write("\n");
      out.write("   \t\t<style type=\"text/css\">\n");
      out.write("\t\t   \tbody {\n");
      out.write("\t\t        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    .jumbotron {\n");
      out.write("\t\t        background-color: #58C4E7;\n");
      out.write("\t\t        color: white;\n");
      out.write("\t\t        text-align: center;\n");
      out.write("\t\t        padding: 15px;\n");
      out.write("\t\t        margin-bottom: 0;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    #tagline {\n");
      out.write("\t\t        margin-top: -10px;\n");
      out.write("\t\t        font-style: italic;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    .well{\n");
      out.write("\t\t\t\tfont-size: 20px;\n");
      out.write("\t\t\t\tbackground-color: #58C4E7;\n");
      out.write("\t\t\t}\n");
      out.write("\n");
      out.write("\t\t\t.well:hover{\n");
      out.write("\t\t\t\tbackground-color: black;\n");
      out.write("\t\t\t\tcolor: white;\n");
      out.write("\t\t\t\tcursor: pointer;\n");
      out.write("\t\t\t}\n");
      out.write("\n");
      out.write("\t\t\ta{\n");
      out.write("\t\t\t\ttext-decoration: none;\n");
      out.write("\t\t\t\tcolor: #000123;\n");
      out.write("\t\t\t}\n");
      out.write("\n");
      out.write("\t\t\ta:hover{\n");
      out.write("\t\t\t\ttext-decoration: none;\n");
      out.write("\t\t\t\tcolor: white;\n");
      out.write("\t\t\t}\n");
      out.write("\n");
      out.write("\t\t\t\n");
      out.write("\t\t   /*  a{\n");
      out.write("\t\t    \tpadding: 7px 10px;\n");
      out.write("\t\t    \tbackground-color: white;\n");
      out.write("\t\t    \tcolor: black;\n");
      out.write("\t\t    \ttext-decoration: none;\n");
      out.write("\t\t    \tdisplay: block;\n");
      out.write("\t\t    \tborder-radius: 15px;\n");
      out.write("\t\t    \ttext-decoration: none;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    a:hover{\n");
      out.write("\t\t    \tbackground-color: #56B8FF;\n");
      out.write("\t\t    \tcolor: black;\n");
      out.write("\t\t    \tborder-radius: 15px;\n");
      out.write("\t\t    \ttext-decoration: none;\n");
      out.write("\t\t    }*/\n");
      out.write("\n");
      out.write("\t\t    ul.navbar {\n");
      out.write("\t\t        background-color: white;\n");
      out.write("\t\t        list-style-type: none;\n");
      out.write("\t\t        margin: 0;\n");
      out.write("\t\t        padding: 0;\n");
      out.write("\t\t        overflow: hidden;\n");
      out.write("\t\t        border-radius: 15px;\n");
      out.write("\t\t        text-decoration: none;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    li.navitem {\n");
      out.write("\t\t        float: right;\n");
      out.write("\t\t        text-decoration: none;\n");
      out.write("\t\t        display: block;\n");
      out.write("\t\t        color: black;\n");
      out.write("\t\t        text-align: center;\n");
      out.write("\t\t        padding: 28px 40px;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    li.navitem a:hover {\n");
      out.write("\t\t        color: black;\n");
      out.write("\t\t        background-color: #58C4E7;\n");
      out.write("\t\t        border-radius: 5px;\n");
      out.write("\t\t        text-decoration: none;\n");
      out.write("\t\t        padding: 14px 20px;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    ul.navbar {\n");
      out.write("\t\t        background-color: white;\n");
      out.write("\t\t        list-style-type: none;\n");
      out.write("\t\t        margin: 0;\n");
      out.write("\t\t        padding: 0;\n");
      out.write("\t\t        overflow: hidden;\n");
      out.write("\t\t        border-radius: 15px;\n");
      out.write("\t\t        text-decoration: none;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    li.navitem {\n");
      out.write("\t\t        float: right;\n");
      out.write("\t\t        text-decoration: none;\n");
      out.write("\t\t        display: block;\n");
      out.write("\t\t        color: black;\n");
      out.write("\t\t        text-align: center;\n");
      out.write("\t\t        padding: 28px 40px;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    li.navitem a:hover {\n");
      out.write("\t\t        color: black;\n");
      out.write("\t\t        background-color: #58C4E7;\n");
      out.write("\t\t        border-radius: 5px;\n");
      out.write("\t\t        text-decoration: none;\n");
      out.write("\t\t        padding: 14px 20px;\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t     .container {\n");
      out.write("\t\t        background-color: #f9f9f9;\n");
      out.write("\t\t        border-radius: 5px;\n");
      out.write("\t\t        padding: 30px;\n");
      out.write("\t\t        margin-bottom: 20px;\n");
      out.write("\t\t        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);\n");
      out.write("\t\t    }\n");
      out.write("\n");
      out.write("\t\t    .home{\n");
      out.write("\t\t    \tbackground-color: white;\n");
      out.write("\t\t    \tcolor: black\n");
      out.write("\t\t    }\n");
      out.write("                    \n");
      out.write("                    .team{\n");
      out.write("                        border-radius: 800px;\n");
      out.write("                    }\n");
      out.write("                    \n");
      out.write("   \t\t</style>\n");
      out.write("\t</head>\n");
      out.write("\t<body>\n");
      out.write("            <div class=\"container-fluid home\">\n");
      out.write(" \t\t\t<ul class=\"navbar\">\n");
      out.write("            ");

                            String uname=request.getParameter("uname");
                            String pass=request.getParameter("pass");
                            
                            try{
                                Class.forName("com.mysql.jdbc.Driver");
                                Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/blood_bank_db", "root", "");

                                Statement st=conn.createStatement();
                                
                                String sql="select * from signin where email="+uname+" and password="+pass+"";
                                
                                ResultSet rs=st.executeQuery(sql);
                                
                                while(rs.next())
                                {
                                    
      out.write("\n");
      out.write("                \n");
      out.write("               \n");
      out.write("                            <li class=\"navitem\"><a href=\"view_profile.jsp?id=");
      out.print(rs.getInt("signin_id"));
      out.write("\">Profile</a></li>\n");
      out.write("\t\t\t      \n");
      out.write("                               ");

                                }    
                                conn.close();
                            }
                            
                            catch(Exception e)
                            {
                                out.print(e);
                            }
                        
      out.write("\n");
      out.write("\n");
      out.write("                         <li class=\"navitem\"><a href=\"#contactus_id\">Contact Us</a></li>\n");
      out.write("\t\t\t    <li class=\"navitem\"><a href=\"#aboutus_id\">About Us</a></li>\n");
      out.write("\t\t\t    <li class=\"navitem\"><a href=\"#home_id\">Home</a></li>\n");
      out.write("                            <li class=\"navitem\"><a href=\"signin.html\">Sign In</a></li>\n");
      out.write("                            <li class=\"navitem\"><a href=\"index.html\">Log In</a></li>\n");
      out.write("\t\t\t</ul>\n");
      out.write(" \t\t</div>\n");
      out.write("                                 \n");
      out.write("                       \n");
      out.write(" \t\t<div class=\"jumbotron\">\n");
      out.write("\t\t    <h2><img src=\"logo of project.png\" width=\"100px\"><font color=\"black\">RAKT</font>SHODHAK</h2>\n");
      out.write("\t\t    <p id=\"tagline\"></p>\n");
      out.write("\t\t</div>\n");
      out.write("\n");
      out.write("\t\t<div class=\"container\">\n");
      out.write("\t\t    <div id=\"myCarousel\" class=\"carousel slide\" data-ride=\"carousel\">\n");
      out.write("\t\t        <ol class=\"carousel-indicators\">\n");
      out.write("\t\t            <li data-target=\"#myCarousel\" data-slide-to=\"0\" class=\"active\"></li>\n");
      out.write("\t\t            <li data-target=\"#myCarousel\" data-slide-to=\"1\"></li>\n");
      out.write("\t\t            <li data-target=\"#myCarousel\" data-slide-to=\"2\"></li>\n");
      out.write("\t\t            <li data-target=\"#myCarousel\" data-slide-to=\"3\"></li>\n");
      out.write("\t\t        </ol>\n");
      out.write("\t\t        <div class=\"carousel-inner\">\n");
      out.write("\t\t            <div class=\"item active\">\n");
      out.write("\t\t                <img src=\"hos1.jpg\" alt=\"Slide 1\">\n");
      out.write("\t\t            </div>\n");
      out.write("\t\t            <div class=\"item\">\n");
      out.write("\t\t                <img src=\"hos2.jpg\" alt=\"Slide 2\">\n");
      out.write("\t\t            </div>\n");
      out.write("\t\t            <div class=\"item\">\n");
      out.write("\t\t                <img src=\"doc1.jpg\" alt=\"Slide 3\">\n");
      out.write("\t\t            </div>\n");
      out.write("\t\t            <div class=\"item\">\n");
      out.write("\t\t            \t<img src=\"hos3.jpg\" alt=\"Slide 4\">\n");
      out.write("\t\t            </div>\n");
      out.write("\t\t        </div>\n");
      out.write("\t\t        <a class=\"left carousel-control\" href=\"#myCarousel\" data-slide=\"prev\">\n");
      out.write("\t\t            <span class=\"glyphicon glyphicon-chevron-left\"></span>\n");
      out.write("\t\t            <span class=\"sr-only\">Previous</span>\n");
      out.write("\t\t        </a>\n");
      out.write("\t\t        <a class=\"right carousel-control\" href=\"#myCarousel\" data-slide=\"next\">\n");
      out.write("\t\t            <span class=\"glyphicon glyphicon-chevron-right\"></span>\n");
      out.write("\t\t            <span class=\"sr-only\">Next</span>\n");
      out.write("\t\t        </a>\n");
      out.write("\t\t    </div>\n");
      out.write("\t\t</div>\n");
      out.write("\t\t\t\n");
      out.write("\t<div class=\"container about-section\" id=\"aboutus_id\">\n");
      out.write("\t\t<h3>About Us</h3>\n");
      out.write("\n");
      out.write("\t\t<h4>About this site</h4>\n");
      out.write("\t    <p>\n");
      out.write("\t        At RAKT SHODHAK, we understand the critical importance of timely access to blood supplies, especially during emergencies. Our mission is to bridge the gap between blood banks and recipients, making it easier for individuals and organizations to find and provide life-saving blood\n");
      out.write("\t\t\tWith our user-friendly interface and comprehensive database, finding nearby blood, and accessing real-time blood availability updates has never been easier. A recipient in urgent need of blood, RAKT SHODHAK is here to support you every step of the way.\n");
      out.write("\n");
      out.write("\t\t\tFeel free to adjust and personalize it according to the specific details\n");
      out.write("\t\t</p>\n");
      out.write("\n");
      out.write("\t\t<h4>About Team</h4>\n");
      out.write("\n");
      out.write("\t\t<div class=\"row\">\n");
      out.write("\t\t\t<div class=\"img col-sm-3 text-center\">\n");
      out.write("\t\t\t\t<img src=\"kajal.JPG\" width=\"70%\" class=\"team\">\n");
      out.write("\t\t\t\t<p>Kajal Kumbhar</p>\n");
      out.write("\t\t\t</div>\n");
      out.write("\n");
      out.write("\t\t\t<div class=\"img col-sm-3 text-center\">\n");
      out.write("\t\t\t\t<img src=\"vedant.JPG\" width=\"70%\" class=\"team\">\n");
      out.write("\t\t\t\t<p>Vedant Gangadhar</p>\n");
      out.write("\t\t\t</div>\n");
      out.write("\n");
      out.write("\t\t\t<div class=\"img col-sm-3 text-center\">\n");
      out.write("\t\t\t\t<img src=\"vivek.JPG\" width=\"70%\" class=\"team\">\n");
      out.write("\t\t\t\t<p>Vivek Jadhav</p>\n");
      out.write("\t\t\t</div>\n");
      out.write("\n");
      out.write("\t\t\t<div class=\"img col-sm-3 text-center\">\n");
      out.write("\t\t\t\t<img src=\"pushkar.JPG\" width=\"70%\" class=\"team\">\n");
      out.write("\t\t\t\t<p>Pushkar Bhoite</p>\n");
      out.write("\t\t\t</div>\n");
      out.write("\t\t</div>\n");
      out.write("                \n");
      out.write("                <br><br>\n");
      out.write("                \n");
      out.write("                <p align=\"center\">\n");
      out.write("                    Our website is committed to ensuring a stable supply of blood for those who needed. Through our website we strive to provide lifesaving blood to communities. Together, we aim to make a difference in saving lives and promoting health and well-being.\n");
      out.write("                </p>\n");
      out.write("\t   \n");
      out.write("\t</div>\n");
      out.write("\n");
      out.write("\t<div class=\"container text-center\" id=\"home_id\">\n");
      out.write("\t\t\t<div class=\"row\">\n");
      out.write("\t\t\t\t<div class=\"col-sm-3\">\n");
      out.write("\t\t\t\t\t<a href=\"blood_bank.html\">\n");
      out.write("                                            <img src=\"bloodbank.jpg\" width=\"250px\">\n");
      out.write("\t\t\t\t\t\t<div class=\"well\">\n");
      out.write("\t\t\t\t\t\t\tBlood Bank\n");
      out.write("\t\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t\t</a>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\n");
      out.write("\t\t\t\t<div class=\"col-sm-3\">\n");
      out.write("\t\t\t\t\t<a href=\"blood_group.html\">\n");
      out.write("                                            <img src=\"bloodgroup.jpg\" width=\"250px\">\n");
      out.write("\t\t\t\t\t\t<div class=\"well\">\n");
      out.write("\t\t\t\t\t\t\tBlood Group\n");
      out.write("\t\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t\t</a>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\n");
      out.write("\t\t\t\t<div class=\"col-sm-3\">\n");
      out.write("\t\t\t\t\t<a href=\"registered_donors.jsp\">\n");
      out.write("                                            <img src=\"donors.jpg\" width=\"250px\">\n");
      out.write("\t\t\t\t\t\t<div class=\"well\">\n");
      out.write("\t\t\t\t\t\t\tDonors\n");
      out.write("\t\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t\t</a>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\n");
      out.write("\t\t\t\t<div class=\"col-sm-3\">\n");
      out.write("\t\t\t\t\t<a href=\"thalassemia.html\">\n");
      out.write("                                            <img src=\"thalassemiaa.jpg\" width=\"250px\">\n");
      out.write("\t\t\t\t\t\t<div class=\"well\">\n");
      out.write("\t\t\t\t\t\t\tKnow about Thalassemia\n");
      out.write("\t\t\t\t\t\t</div>\n");
      out.write("\t\t\t\t\t</a>\n");
      out.write("\t\t\t\t</div>\n");
      out.write("\n");
      out.write("\t\t\t</div>\n");
      out.write("\t\t</div>\n");
      out.write("            \n");
      out.write("                <div class=\"container text-center\">\n");
      out.write("                    <div class=\"col-sm-6\">\n");
      out.write("                        <a href=\"register.html\">\n");
      out.write("                        <h2 align=\"center\">Want to be a donor?</h2>\n");
      out.write("                        </div>\n");
      out.write("                    \n");
      out.write("                         <div>\n");
      out.write("                            <div class=\"well\">\n");
      out.write("\t\t\t\tClick Here!!!\n");
      out.write("                    \t</div>\n");
      out.write("                    </div>\n");
      out.write("                    </a>\n");
      out.write("\t\t</div>\n");
      out.write("\n");
      out.write("\t\t<div class=\"container\" id=\"contactus_id\">\n");
      out.write("\t\t    <h3>Contact Us</h3>\n");
      out.write("\t\t        <div class=\"col-sm-6\">\n");
      out.write("\t\t           <img src=\"contactus.jpg\" width=\"100%\">\n");
      out.write("\t\t        </div>\n");
      out.write("\n");
      out.write("\t\t        <div class=\"col-sm-6\">\n");
      out.write("\t\t            <form class=\"form\" name=\"f1\">\n");
      out.write("\t\t                <table class=\"table\" cellpadding=\"5\" align=\"center\">\n");
      out.write("\t\t                    <div class=\"form-group\">\n");
      out.write("\t\t                        <input type=\"text\" name=\"fname\" placeholder=\"First Name\" class=\"form-control\">\n");
      out.write("\t\t                    </div>\n");
      out.write("\n");
      out.write("\t\t                    <div class=\"form-group\">\n");
      out.write("\t\t                        <input type=\"text\" name=\"lname\" placeholder=\"Last Name\" class=\"form-control\">\n");
      out.write("\t\t                    </div>\n");
      out.write("\n");
      out.write("\t\t                    <div class=\"form-group\">\n");
      out.write("\t\t                        <input type=\"text\" name=\"phoneno\" placeholder=\"Phone No.\" class=\"form-control\">\n");
      out.write("\t\t                    </div>\n");
      out.write("\n");
      out.write("\t\t                    <div class=\"form-group\">\n");
      out.write("\t\t                        <input type=\"text\" name=\"email\" placeholder=\"Email\" class=\"form-control\">\n");
      out.write("\t\t                    </div>\n");
      out.write("\n");
      out.write("\t\t                    <div class=\"form-group\">\n");
      out.write("\t\t                        <textarea  placeholder=\"Messeage\" class=\"form-control\" rows=\"5\" name=\"message\"></textarea>\n");
      out.write("\t\t                    </div>\n");
      out.write("\n");
      out.write("\t\t                    <div class=\"form-group\" align=\"center\">\n");
      out.write("                                        <button type=\"submit\" class=\"btn btn-success\" onclick=\"contact_us.jsp\">Submit</button>\n");
      out.write("\t\t                    </div>\n");
      out.write("\n");
      out.write("\t\t                </table>\n");
      out.write("\t\t            </form>\n");
      out.write("                    </div>\n");
      out.write("\t\t</div>\n");
      out.write("\t</body>\n");
      out.write("</html>\n");
      out.write("\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
