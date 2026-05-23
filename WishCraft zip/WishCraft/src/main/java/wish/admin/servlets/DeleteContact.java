package wish.admin.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import wishcraft.dao.AdminDao; // Ensure this matches your updated DAO package

/**
 * Servlet implementation class DeleteContact
 */
@WebServlet("/DeleteContact")
public class DeleteContact extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public DeleteContact() {
        super();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Optional: redirect to contact list if someone accesses the servlet via GET
        response.sendRedirect("/WishCraft/admin/all_contact.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get checkbox values (contact IDs)
        String[] array = request.getParameterValues("chk");

        if (array == null || array.length == 0) {
            // No contact selected for deletion
            response.sendRedirect("/WishCraft/admin/all_contact.jsp?error=NoContactSelected");
            return;
        }

        // Call DAO to delete contacts
        AdminDao dao = new AdminDao();
        int status = dao.deleteContact(array);

        if (status > 0) {
            response.sendRedirect("/WishCraft/admin/all_contact.jsp");
        } else {
            response.sendRedirect("/WishCraft/admin/all_contact.jsp");
        }
    }
}
