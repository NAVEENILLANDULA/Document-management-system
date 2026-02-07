import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminDashboardServlet")
public class AdminDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws IOException, jakarta.servlet.ServletException {

        ArrayList<String[]> users = new ArrayList<>();
        ArrayList<String[]> documents = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            // USERS
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT id,name,email,credits FROM users WHERE role='USER'");
            ResultSet rs1 = ps1.executeQuery();
            while (rs1.next()) {
                users.add(new String[]{
                    rs1.getString("id"),
                    rs1.getString("name"),
                    rs1.getString("email"),
                    rs1.getString("credits")
                });
            }

            // DOCUMENTS
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT d.id, d.document_name, u.name FROM documents d JOIN users u ON d.user_id=u.id");
            ResultSet rs2 = ps2.executeQuery();
            while (rs2.next()) {
                documents.add(new String[]{
                    rs2.getString("id"),
                    rs2.getString("document_name"),
                    rs2.getString("name")
                });
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("users", users);
        req.setAttribute("documents", documents);
        req.getRequestDispatcher("adminDashboard.jsp").forward(req, res);
    }
}
