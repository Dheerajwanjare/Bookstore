package com.bookstore.servlet;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class RemoveCartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int bookId = Integer.parseInt(req.getParameter("book_id"));
        HttpSession session = req.getSession();
        String userEmail = (String) session.getAttribute("email");
        int userId = 0;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/bookstoredb", "root", "Dheeraj@005"
            );
            PreparedStatement ps1 = con.prepareStatement("SELECT id FROM user WHERE email=?");
            ps1.setString(1, userEmail);
            ResultSet rs1 = ps1.executeQuery();
            if(rs1.next()) userId = rs1.getInt("id");
            rs1.close(); ps1.close();

            PreparedStatement ps2 = con.prepareStatement("DELETE FROM cart WHERE user_id=? AND book_id=?");
            ps2.setInt(1, userId);
            ps2.setInt(2, bookId);
            ps2.executeUpdate();
            ps2.close();
            con.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
        resp.sendRedirect("cart.jsp");
    }
}