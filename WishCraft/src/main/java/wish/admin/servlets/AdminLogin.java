package wish.admin.servlets ;
import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import wishcraft.dao.AdminDao;
import wishcraft.dao.UserDao;


@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public AdminLogin() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String adminEmail=request.getParameter("email").trim();
		String adminPass=request.getParameter("password");
		
		if(adminEmail.equalsIgnoreCase("admin@gmail.com") && adminPass.equals("admin123")) {
			  HttpSession f=request.getSession();
			  System.out.println("session id is "+f.getId());
				f.setAttribute("sessionKey", adminEmail);
				f.setAttribute("role", "admin");
			  
			  response.sendRedirect("/WishCraft/admin/admin_home.jsp");
				
			}
			else {
				request.setAttribute("message","Enter correct Details");
				RequestDispatcher rd=request.getRequestDispatcher("/WishCraft/admin/admin_login.jsp");
				rd.forward(request, response);
			}


	}
	}