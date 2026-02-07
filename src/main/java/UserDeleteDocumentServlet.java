import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/UserDeleteDocumentServlet")
public class UserDeleteDocumentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int docId = Integer.parseInt(request.getParameter("docId"));
        String fileName = request.getParameter("file");

        try {
            Connection con = DBConnection.getConnection();

            // 🔒 user can delete ONLY his own document
            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM documents WHERE id=? AND user_id=?");

            ps.setInt(1, docId);
            ps.setInt(2, userId);

            int rows = ps.executeUpdate();

            if (rows > 0) {
                // delete file from folder
                String uploadPath = getServletContext().getRealPath("") 
                                    + File.separator + "uploads";
                File file = new File(uploadPath + File.separator + fileName);
                if (file.exists()) file.delete();
            }

            response.sendRedirect("UserDashboardServlet");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Delete failed");
        }
    }
}
