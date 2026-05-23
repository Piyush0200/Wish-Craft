package wish.admin.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/AdminLogout")
public class AdminLogout extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
    public AdminLogout() {
        super();
        
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		HttpSession hs=request.getSession(false);// we not use false they create new session
		System.out.println("session id is"+hs.getId());
		//it will return the reference of existing session
		
		
		hs.removeAttribute("sessionKey");
		hs.removeAttribute("role");
		hs.invalidate();// it is used to destroy the session used to logout
		response.sendRedirect("/WishCraft/admin/admin_login.jsp");
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

}