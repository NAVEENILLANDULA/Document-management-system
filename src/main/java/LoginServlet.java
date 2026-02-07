import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=? AND password=?");
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                int userId = rs.getInt("id");
                int credits = rs.getInt("credits");
                Date lastDate = rs.getDate("last_credit_date");

                LocalDate today = LocalDate.now();

                // ✅ DAILY CREDIT RESET
                if (lastDate == null || !lastDate.toLocalDate().equals(today)) {

                    PreparedStatement update = con.prepareStatement(
                        "UPDATE users SET credits=20, last_credit_date=? WHERE id=?");
                    update.setDate(1, Date.valueOf(today));
                    update.setInt(2, userId);
                    update.executeUpdate();

                    credits = 20;
                }

                HttpSession session = req.getSession();
                session.setAttribute("userId", userId);
                session.setAttribute("name", rs.getString("name"));
                session.setAttribute("role", rs.getString("role"));
                session.setAttribute("credits", credits);

                if ("ADMIN".equalsIgnoreCase(rs.getString("role")))
                    res.sendRedirect("AdminDashboardServlet");
                else
                    res.sendRedirect("UserDashboardServlet");

            } else {
                req.setAttribute("error", "Invalid email or password");
                RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
                rd.forward(req, res);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
