package collegeportal.servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/Notice")
public class Notice extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public Notice() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String noticeTitle= request.getParameter("title");
		String noticeContent =request.getParameter("content");
		
		
		System.out.println("Notice Details:");
		System.out.println("Title of the notice: " +noticeTitle);
		System.out.println("Content of the notice: " + noticeContent);
		request.setAttribute("Task","Notice submitted Successfully"); 
		
		RequestDispatcher rd=request.getRequestDispatcher("/jsp/notice.jsp");
				
		rd.forward(request,response);
		
		}

	

	}