package com.bookstore.servlet;

import java.io.*;
import java.sql.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class AddToCartServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int bookId = Integer.parseInt(req.getParameter("book_id"));
        HttpSession session = req.getSession();
        String userEmail = (String) session.getAttribute("email");  // Session from login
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

           
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT * FROM cart WHERE user_id=? AND book_id=?"
            );
            ps2.setInt(1, userId); ps2.setInt(2, bookId);
            ResultSet rs2 = ps2.executeQuery();

            if(rs2.next()) {
                PreparedStatement ps3 = con.prepareStatement(
                    "UPDATE cart SET quantity = quantity + 1 WHERE user_id=? AND book_id=?"
                );
                ps3.setInt(1, userId); ps3.setInt(2, bookId);
                ps3.executeUpdate();
                ps3.close();
            } else {
                PreparedStatement ps4 = con.prepareStatement(
                    "INSERT INTO cart (user_id, book_id, quantity) VALUES (?, ?, 1)"
                );
                ps4.setInt(1, userId); ps4.setInt(2, bookId);
                ps4.executeUpdate();
                ps4.close();
            }
            rs2.close(); ps2.close();
            con.close();
        } catch(Exception e) {
            e.printStackTrace();
        }
        resp.sendRedirect("bookstore.jsp?success=1");
    }
}