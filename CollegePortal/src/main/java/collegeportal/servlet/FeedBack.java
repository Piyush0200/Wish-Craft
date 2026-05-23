package collegeportal.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/FeedBack")
public class FeedBack extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public FeedBack() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String userName=request.getParameter("name");
		String userEmail=request.getParameter("email");
		String userSelectId=request.getParameter("userId");
		String userReview=request.getParameter("review");
		
		System.out.println("the feedback details:");
		System.out.println("User name is:"+userName);
		System.out.println("User email address is:"+userEmail);
		System.out.println("the ID selected by user are:"+userSelectId);
		System.out.println("The review given by user are:"+userReview);
       
		request.setAttribute("Advice","Thankyou for your feedback"); 
		
		RequestDispatcher rd=request.getRequestDispatcher("/jsp/feedback.jsp");
				
		rd.forward(request,response);
		
	}

}