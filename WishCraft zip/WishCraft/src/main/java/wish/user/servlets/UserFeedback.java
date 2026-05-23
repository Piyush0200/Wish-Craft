package wish.user.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import wishcraft.beans.FeedBack;
import wishcraft.dao.UserDao;

/**
 * Servlet implementation class UserFeedback
 */
@WebServlet("/UserFeedback")
public class UserFeedback extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserFeedback() {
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
		String userEmail=request.getParameter("email");
		String userRating=request.getParameter("rating");
		
		String userRemarks=request.getParameter("remarks");
		
		
		java.util.Date d=new java.util.Date();
		System.out.println("date is"+d);
		
		long dt=d.getTime();
		java.sql.Date sd=new java.sql.Date(dt);
		System.out.println("sql date is"+sd);
		
		
		
		//create object of Bean class
		FeedBack c=new FeedBack(userName,userEmail,userRating,userRemarks,sd);
		
		//Create object of Dao class
		UserDao Dao=new UserDao();
		
		int status= Dao.addFeedback(c);	
		if(status>0)
		{
			
			request.setAttribute("message" , "thankyou for your feedback");
			RequestDispatcher rd=request.getRequestDispatcher("/user/user_feedback.jsp");
			rd.forward(request, response);
		}
		
		
		
	}

}