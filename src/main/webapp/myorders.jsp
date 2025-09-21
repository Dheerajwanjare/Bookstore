<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.*" %>
<%
String username = (String)session.getAttribute("username");
if(username == null || username.trim().isEmpty()) {
    response.sendRedirect("login.jsp");
    return;
}
String userEmail = (String)session.getAttribute("email");


Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/bookstoredb", "root", "Dheeraj@005"
);


PreparedStatement ps = con.prepareStatement(
    "SELECT id, order_time, address FROM orders WHERE user_email=? ORDER BY order_time DESC"
);
ps.setString(1, userEmail);
ResultSet rs = ps.executeQuery();

List<Map<String, Object>> orders = new ArrayList<>();
SimpleDateFormat sdf = new SimpleDateFormat("dd MMM yyyy, hh:mm a");

while(rs.next()) {
    Map<String, Object> order = new HashMap<>();
    order.put("id", rs.getInt("id"));
    order.put("time", sdf.format(rs.getTimestamp("order_time")));
    order.put("address", rs.getString("address"));
    orders.add(order);
}
rs.close(); ps.close(); con.close();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Orders - Bookstore</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(120deg,#e4edff 0,#f6fbff 100%);
            font-family:'Segoe UI',sans-serif;
            min-height:100vh;
        }
        .order-page {
            max-width:590px; margin:45px auto 0 auto;
        }
        .order-title {
            font-size:2.07rem;font-weight:800;color:#232f3e;text-align:center;margin-bottom:27px;
        }
        .no-order-box {
            background: linear-gradient(95deg,#fff0b2 55%,#ffd814 100%);
            color:#2e2400;font-weight:700;font-size:1.11rem;
            padding: 26px 20px;border-radius:18px;
            box-shadow:0 2px 16px #ffd81433;text-align:center;
            margin-bottom:10px;
            border:2.3px solid #ffe36f;
        }
        .order-card {
            background:#fff;box-shadow:0 3px 17px #232f3e16;
            border-radius:17px;padding:24px 23px 27px 25px;position:relative;
            margin-bottom:18px;transition:box-shadow 0.16s;
            border:2px solid #e4edff;
        }
        .order-details {
            font-size:1.13rem;color:#232F3E;font-weight:500;
        }
        .order-label {font-weight:700;color:#112f7f;margin-right:6px;}
        .order-delivery {
            font-size:1.09rem;color:#088d35;font-weight:700;margin-top:8px;
        }
        .cancel-order-btn {
            position:absolute;right:17px;top:18px;
            background:linear-gradient(90deg,#ff6e6e 70%,#de2b1d 100%);
            color:#fff;font-weight:700; font-size:1rem;
            padding:8px 20px;border-radius:11px;border:none;
            box-shadow:0 2px 12px #de2b1d33;
            display:none;z-index:12;cursor:pointer;transition:box-shadow 0.15s,background 0.15s;
        }
        .order-card:hover .cancel-order-btn {display:block;}
        .cancel-order-btn:hover {
            background:linear-gradient(90deg,#de2b1d 85%,#ff6e6e 100%);
            box-shadow:0 4px 19px #ff6e6e2b;
        }
        .order-icon {
            position:absolute;left:17px;top:16px;
            color:#FF9900;font-size:2.02em;opacity:0.93;
        }
        @media(max-width:700px){
            .order-page{max-width:98vw;}
            .order-title{font-size:1.22rem;}
        }
    </style>
   
   <script>
function cancelOrderAjax(orderId, btn){
    if(confirm("Are you sure you want to cancel this order?")){
        fetch('cancelorder.jsp?orderId=' + orderId)
            .then(response => response.text())
            .then(msg => {
                if(msg.trim() === "success"){
                    
                    btn.closest('.order-card').remove();
                }else{
                    alert("Failed to cancel order. Please try again.");
                }
            });
    }
}
</script>
   
   
</head>
<body>
    <div class="order-page">
    <div class="order-title" style="display: flex; align-items: center; justify-content: center; position: relative;">
    <a href="cart.jsp" title="Go back" style="position: absolute; left: 0;">
        <span style="display:inline-flex;align-items:center;justify-content:center;
                background:#FFD814;width:38px;height:38px;border-radius:50%;
                box-shadow:0 2px 6px #232f3e22;">
            <i class="bi bi-arrow-left-short" style="color:#232f3e;font-size:2rem;vertical-align:-1px;"></i>
        </span>
    </a>
    <span>
        <i class="bi bi-clipboard-data" style="color:#FFD814;margin-right:8px;vertical-align:-2px;"></i>
        <span style="font-weight:800;font-size:2.07rem;color:#232f3e;">My Orders</span>
    </span>
</div>
    
    
        <% if(orders.size()==0) { %>
            <div class="no-order-box">
    <i class="bi bi-box-seam" style="color:#ff9900;font-size:1.67em;vertical-align:-5px;"></i>
    <span style="margin-left:7px;">
        You haven't placed any order yet.<br>
        Place an order and enjoy your book!
    </span>
</div>
        <% } %>
        <% for(Map<String,Object> o: orders){ %>
            <div class="order-card">
                <i class="bi bi-truck" class="order-icon"></i>
                <button class="cancel-order-btn" onclick="cancelOrderAjax(<%=o.get("id")%>, this)">Cancel Order</button>
                <div class="order-details">
                    <span class="order-label">Order Date:</span> <%=o.get("time")%><br>
                    <span class="order-label">Delivery Address:</span> <%=o.get("address")%>
                    <div class="order-delivery">
                        Your order <span style="font-weight:700;color:#148f23;"> will be </span> delivered to this address within 7 days.
                    </div>
                </div>
            </div>
        <% } %>
    </div>
</body>
</html>