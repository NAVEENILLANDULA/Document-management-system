import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO users(name,email,password,role,credits) VALUES (?,?,?,?,20)");

            ps.setString(1, name);
            ps.setString(2, email);
            ps.setString(3, password);
            ps.setString(4, "USER");

            ps.executeUpdate();

            // redirect with success message
            res.sendRedirect("register.jsp?success=1");

        } catch (SQLException e) {

            // MySQL duplicate email error code
            if (e.getErrorCode() == 1062) {
                res.sendRedirect("register.jsp?error=email");
            } else {
                e.printStackTrace();
                res.sendRedirect("register.jsp?error=server");
            }

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("register.jsp?error=server");
        }
    }
}
