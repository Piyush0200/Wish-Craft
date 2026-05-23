package wish.user.servlets;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import wishcraft.beans.UserDetails;
import wishcraft.dao.UserDao;

@MultipartConfig
@WebServlet("/UserRegistration")
public class UserRegistration extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // ✅ AJAX Email Check
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/plain");
        PrintWriter pw = response.getWriter();

        String emailId = request.getParameter("uEmail");
        System.out.println("Checking email: " + emailId);

        UserDao dao = new UserDao();
        boolean status = dao.checkEmail(emailId);

        pw.print(status); // returns true/false
    }

    // ✅ Registration Logic
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String userName = request.getParameter("name");
        String userEmail = request.getParameter("email");
        String userPassword = request.getParameter("password");
        String userPhone = request.getParameter("phone");
        String userCity = request.getParameter("city");

        System.out.println("User name: " + userName);

        // File upload
        Part p = request.getPart("profile_pic");
        String imageName = p.getSubmittedFileName();

        ServletContext sc = getServletContext();
        String serverPath = sc.getRealPath("");
        String folderName = "userPic";
        String fullPath = serverPath + File.separator + folderName;

        File f = new File(fullPath);
        if (!f.exists()) {
            f.mkdir();
        }

        String DBPath = folderName + File.separator + imageName;
        String imagePathForServer = fullPath + File.separator + imageName;

        p.write(imagePathForServer);

        // Save user
        UserDetails user = new UserDetails(userEmail, userPassword, userName, userPhone, userCity, DBPath);
        UserDao dao = new UserDao();
        int status = dao.registerUser(user);

        if (status > 0) {
            // ✅ FIXED REDIRECT
            response.sendRedirect(request.getContextPath() + "/user/user_registration.jsp");
        }
    }
}