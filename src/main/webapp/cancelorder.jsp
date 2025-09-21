<%@page language="java" contentType="text/plain" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
String orderId = request.getParameter("orderId");
String result = "fail";
if(orderId != null && !orderId.trim().isEmpty()){
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/bookstoredb","root","Dheeraj@005");
    PreparedStatement ps = con.prepareStatement("DELETE FROM orders WHERE id=?");
    ps.setInt(1, Integer.parseInt(orderId));
    int rows = ps.executeUpdate();
    ps.close(); con.close();
    if(rows > 0) result = "success";
}
out.write(result);
%>