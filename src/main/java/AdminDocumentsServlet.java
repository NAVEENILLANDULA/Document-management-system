

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

/**
 * Servlet implementation class AdminDocumentsServlet
 */
@WebServlet("/AdminDocumentsServlet")
public class AdminDocumentsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<String[]> docs = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps =
                con.prepareStatement(
                    "SELECT d.id, d.document_name, u.name, d.upload_date " +
                    "FROM documents d JOIN users u ON d.user_id=u.id");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                docs.add(new String[]{
                    rs.getString(1),
                    rs.getString(2),
                    rs.getString(3),
                    rs.getString(4)
                });
            }

            request.setAttribute("docs", docs);
            request.getRequestDispatcher("adminDocuments.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error loading documents");
        }
    }
}
