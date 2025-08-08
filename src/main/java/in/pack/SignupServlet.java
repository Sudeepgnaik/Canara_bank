package in.pack;


import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.GenericServlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/signup")
public class SignupServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");
        String name = request.getParameter("name");
        long account = Long.parseLong(request.getParameter("account"));
        java.sql.Date dob = java.sql.Date.valueOf(request.getParameter("dob"));
        String email = request.getParameter("email");
        long phone = Long.parseLong(request.getParameter("phone"));
        String password = request.getParameter("password");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/canara", "root", "761910");

            String query = "INSERT INTO signup (id, name, account, dob, email, phone, password) VALUES (?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement pst = con.prepareStatement(query);
            pst.setInt(1, Integer.parseInt(id));
            pst.setString(2, name);
            pst.setLong(3, account);
            pst.setDate(4, dob);
            pst.setString(5, email);
            pst.setLong(6, phone);
            pst.setString(7, password); 

            int rows = pst.executeUpdate();
            if (rows > 0) {
                response.getWriter().println("Signup successful!");
            } else {
                response.getWriter().println("Signup failed.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}



