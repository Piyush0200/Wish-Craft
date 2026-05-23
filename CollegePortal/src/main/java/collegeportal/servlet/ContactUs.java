package collegeportal.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/ContactUs")
public class ContactUs extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public ContactUs() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
		
		String userName=request.getParameter("name");
		//fetch the value from name field
		String userPhone=request.getParameter("phone");
		String userEmail=request.getParameter("email");
		String userMessage=request.getParameter("message");
		
		
		System.out.println("----Contact details----");
		System.out.println("User Name is "+ userName);
		System.out.println("User email is "+ userEmail);
		System.out.println("User phone is "+ userPhone);
		System.out.println("User message is "+ userMessage);
		
	}

}
