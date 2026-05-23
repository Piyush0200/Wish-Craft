package wish.user.servlets;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import wishcraft.beans.UserDetails;
import wishcraft.dao.UserDao;

@MultipartConfig
@WebServlet("/UserRegistration")
public class UserRegistration extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public UserRegistration() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
     response.setContentType("text/html");
     PrintWriter pw=response.getWriter();//with the help of pw we can print the data on wed browser
     
    String emailId=request.getParameter("uEmail");
    System.out.println("email  selected by of  user  is"+emailId);
    UserDao dao=new UserDao();
  boolean status= dao.checkEmail(emailId);
  if(status==true) {
	pw.print(status);
  }
    
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Extract user form data
        String userName = request.getParameter("name");
        String userEmail = request.getParameter("email");
        String userPassword = request.getParameter("password");
        String userPhone = request.getParameter("phone");
        String userCity = request.getParameter("city");

        System.out.println("User name is: " + userName);
        System.out.println("User email is: " + userEmail);
        System.out.println("Password: " + userPassword);
        System.out.println("Phone number: " + userPhone);
        System.out.println("User city: " + userCity);

        // Handle profile image
        Part p = request.getPart("profile_pic");
        String imageName = p.getSubmittedFileName();
        System.out.println("Uploading image: " + imageName);

        ServletContext sc = getServletContext();
        String serverPath = sc.getRealPath("");
        String folderName = "userPic";
        String fullPath = serverPath + File.separator + folderName;

        File f = new File(fullPath);
        if (!f.exists()) {
            f.mkdir();
            System.out.println("Folder created: " + folderName);
        }

        // ✅ Use File.separator instead of pathSeparator
        String DBPath = folderName + File.separator + imageName;
        String imagePathForServer = fullPath + File.separator + imageName;
        p.write(imagePathForServer);
        System.out.println("Image uploaded successfully to server: " + imagePathForServer);

        // Create bean and save user
        UserDetails user = new UserDetails(userEmail, userPassword, userName, userPhone, userCity, DBPath);
        UserDao dao = new UserDao();
        int status = dao.registerUser(user);

        if (status > 0) {
            response.sendRedirect("/wishcraft/user/user_registration.jsp");
        }
    }
}