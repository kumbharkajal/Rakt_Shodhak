import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class login extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
//        String id = request.getParameter("id");
        String username = request.getParameter("uname");
        String password = request.getParameter("pass");
        
        if ("admin".equals(username) && "admin@123".equals(password)) {
            HttpSession session = request.getSession();
            session.setAttribute("username", username);
            response.sendRedirect("admin_dashboard.html");
        } else {
            response.sendRedirect("signin.html");
        }
    }
}