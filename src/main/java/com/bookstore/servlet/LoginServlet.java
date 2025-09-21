package com.bookstore.servlet;

import java.io.IOException;
import java.sql.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;


public class LoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

       
        String email = request.getParameter("email").trim().toLowerCase();
        String password = request.getParameter("password").trim();
        
        
        boolean loginSuccess = false;
        String username = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/bookstoredb", "root", "Dheeraj@005"
            );
            String sql = "SELECT * FROM user WHERE LOWER(email)=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                loginSuccess = true;
                username = rs.getString("username");
                
                if (username == null || username.trim().isEmpty()) {
                    username = email;
                }
                System.out.println("LOGIN DEBUG: username=" + username + ", email=" + email);
            }
            

           
            System.out.println("LOGIN DEBUG: username=" + username + ", email=" + email);

            rs.close();
            ps.close();
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (loginSuccess) {
            HttpSession session = request.getSession();
            session.setAttribute("email", email);
            session.setAttribute("username", username);
            response.sendRedirect("bookstore.jsp");
        } else {
            response.sendRedirect("login.jsp?error=1");
        }
    }
    
}