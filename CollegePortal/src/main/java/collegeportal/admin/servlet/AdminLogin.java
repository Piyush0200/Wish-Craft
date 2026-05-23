package collegeportal.admin.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
    public AdminLogin() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		
		}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		String projectPath=request.getContextPath();
		
		
		
		String path=request.getContextPath();
		String adminEmail=request.getParameter("email").trim();
		String adminPass=request.getParameter("password");
//		System.out.println("email:"+adminEmail);
//		System.out.println("pass:"+adminPass);
		
		
		if(adminEmail.equalsIgnoreCase("admin@gmail.com") && adminPass.equals("admin123"))
		{
			HttpSession hs=request.getSession();
			System.out.println("Session id is "+hs.getId());
			hs.setAttribute("sessionKey",adminEmail);
			
		response.sendRedirect(projectPath+"/admin/admin_home.jsp");	
			
		}
		else {
			
			request.setAttribute("message" , "Invalid Credentials");
			RequestDispatcher rd=request.getRequestDispatcher("/admin/admin_login.jsp");
			rd.forward(request, response);
			
			
		}
		
		
		
	}

}