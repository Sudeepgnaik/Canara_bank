package in.pack;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        String sqry = "SELECT * FROM signup WHERE email=? AND password=?";

        try {
            Connection c = ConnectionClass.giveConnection();
            PreparedStatement ps = c.prepareStatement(sqry);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String name = rs.getString("name"); 
                req.getSession().setAttribute("name", name);
                long account=rs.getLong(3);
                req.getSession().setAttribute("account",account);
                RequestDispatcher rd = req.getRequestDispatcher("home.jsp");
                rd.forward(req, resp);
               
            } else {
                resp.getWriter().println("Invalid Credentials");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
