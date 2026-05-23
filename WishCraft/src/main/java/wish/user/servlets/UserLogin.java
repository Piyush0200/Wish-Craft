package wish.user.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import wishcraft.dao.UserDao;


@WebServlet("/UserLogin")
public class UserLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public UserLogin() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
	}
	

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String UserEmail=request.getParameter("email");
		String Userpass=request.getParameter("password");
		
		System.out.println("User id :"+UserEmail);
		System.out.println("password:"+Userpass);
		
		
		//UserDetails user=new UserDetails();
		//no need of bean class object as there is less data
		
		
		UserDao dao=new UserDao();
		boolean loginStatus=  dao.userLogin(UserEmail,Userpass);
		
		if(loginStatus==true)
			
		{
			HttpSession hs=request.getSession();//it will create a session
			
			hs.setAttribute("sessionKey",UserEmail);
			hs.setAttribute("role", "user");
			
			response.sendRedirect("/WishCraft/user/user_home.jsp");
		}
		else {
			request.setAttribute("message", "invalid Credentials");
			RequestDispatcher rd=request.getRequestDispatcher("user/userlogin.jsp");
			rd.forward(request, response);
			
			
			
			
			
		}
		
			}

	}