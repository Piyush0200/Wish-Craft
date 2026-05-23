package collegeportal.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/Demo")
public class Demo extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
    public Demo() {
    	System.out.println("In demo servlet object");
        
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		String name="Riya";
		int age=21;
		response.setContentType("text/html");
		PrintWriter pw=response.getWriter();
		
		
		pw.print("<h1 style='color:red'>Hello Browser</h1>");
		pw.print("<br>");
		pw.print("<h2>Hello "+ name + " you are "+ age+ " years old</h2>");
		
		
		
		
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException
	{
		
	}

}
