import java.io.*;
import java.nio.file.Files;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.*;
import jakarta.servlet.http.*;

@WebServlet("/UploadServlet")
@MultipartConfig
public class UploadServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException, ServletException {

        HttpSession session = req.getSession(false);
        if (session == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int credits = (int) session.getAttribute("credits");

        if (credits <= 0) {
            res.sendRedirect("UserDashboardServlet");
            return;
        }

        Part part = req.getPart("document");
        String fileName = part.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") + "uploads";
        File dir = new File(uploadPath);
        if (!dir.exists()) dir.mkdir();

        Files.copy(part.getInputStream(),
                new File(uploadPath + File.separator + fileName).toPath());

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO documents(user_id,document_name) VALUES (?,?)");
            ps.setInt(1, userId);
            ps.setString(2, fileName);
            ps.executeUpdate();

            PreparedStatement ps2 = con.prepareStatement(
                "UPDATE users SET credits=credits-1 WHERE id=?");
            ps2.setInt(1, userId);
            ps2.executeUpdate();

            session.setAttribute("credits", credits - 1);

        } catch (Exception e) {
            e.printStackTrace();
        }

        res.sendRedirect("UserDashboardServlet");
    }
}
