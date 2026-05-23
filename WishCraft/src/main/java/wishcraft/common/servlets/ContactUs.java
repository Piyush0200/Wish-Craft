package wishcraft.common.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import wishcraft.beans.Contact;
import wishcraft.dao.CommonDao;

/**
 * Servlet implementation class ContactUs
 */
@WebServlet("/ContactUs")
public class ContactUs extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ContactUs() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	
	{

		String userName=request.getParameter("name");
		//fetch the value from name field
		String userPhone=request.getParameter("phone");
		String userEmail=request.getParameter("email");
		String userquestion=request.getParameter("question");
		
		java.util.Date d=new java.util.Date();
		System.out.println("date is"+d);
		
		long dt=d.getTime();
		java.sql.Date sd=new java.sql.Date(dt);
		System.out.println("sql date is"+sd);
		
		//create object of bean class
		Contact c=new Contact(userName,userEmail,userPhone,userquestion,sd);
		//create object of dao class
		CommonDao dao=new CommonDao();
		 int status= dao.addContact(c);
		 if(status>0)
		 {
			 request.setAttribute("message" , "Thank you for contactig us");
				RequestDispatcher rd=request.getRequestDispatcher("/jsp/contact_us.jsp");
				rd.forward(request, response);
				}
		
		
		
	}

}
