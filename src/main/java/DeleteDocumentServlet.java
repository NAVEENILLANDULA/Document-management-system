import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DeleteDocumentServlet")
public class DeleteDocumentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        int docId = Integer.parseInt(req.getParameter("docId"));
        String fileName = req.getParameter("file");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "DELETE FROM documents WHERE id=?");
            ps.setInt(1, docId);
            ps.executeUpdate();

            String path = getServletContext().getRealPath("") +
                    "uploads" + File.separator + fileName;
            File file = new File(path);
            if (file.exists()) file.delete();

        } catch (Exception e) {
            e.printStackTrace();
        }

        res.sendRedirect("AdminDashboardServlet");
    }
}
