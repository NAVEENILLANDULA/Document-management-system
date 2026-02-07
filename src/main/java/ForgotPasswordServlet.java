import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/ForgotPasswordServlet")
public class ForgotPasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String email = req.getParameter("email");
        String newPassword = req.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            // check email exists
            PreparedStatement check = con.prepareStatement(
                "SELECT id FROM users WHERE email=?");
            check.setString(1, email);

            ResultSet rs = check.executeQuery();

            if (rs.next()) {
                PreparedStatement ps = con.prepareStatement(
                    "UPDATE users SET password=? WHERE email=?");
                ps.setString(1, newPassword);
                ps.setString(2, email);
                ps.executeUpdate();

                req.setAttribute("msg", "Password updated successfully");
            } else {
                req.setAttribute("error", "Email not registered");
            }

            RequestDispatcher rd = req.getRequestDispatcher("forgotPassword.jsp");
            rd.forward(req, res);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
