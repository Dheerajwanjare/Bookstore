<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.ArrayList,java.util.Map,java.util.HashMap" %>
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

PreparedStatement ps1 = con.prepareStatement("SELECT id FROM user WHERE email=?");
ps1.setString(1, userEmail);
ResultSet rs1 = ps1.executeQuery();
int userId = 0;
if(rs1.next()) userId = rs1.getInt("id");
rs1.close(); ps1.close();


PreparedStatement ps2 = con.prepareStatement(
    "SELECT c.book_id, c.quantity, b.title, b.price, b.image FROM cart c JOIN books b ON c.book_id = b.id WHERE c.user_id=?"
);
ps2.setInt(1, userId);
ResultSet rs2 = ps2.executeQuery();

double grandTotal = 0;

ArrayList<Map<String, Object>> cartBooks = new ArrayList<>();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Cart</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        :root {
            --amazon-blue: #232f3e;
            --amazon-yellow: #FFD814;
        }
        .back-arrow {
            position: absolute;
            left: 24px;
            top: 7px;
            text-decoration: none;
            z-index: 10;
        }
        .back-arrow span {
            display: inline-flex; align-items: center; justify-content: center;
            background: var(--amazon-yellow);
            width: 38px; height: 38px;
            border-radius: 50%;
            box-shadow: 0 2px 6px #232f3e21;
            transition: background 0.15s, box-shadow 0.13s, transform 0.13s;
        }
        .back-arrow:hover span {
            background: #FF9900;
            box-shadow: 0 4px 14px #FFD81499;
            transform: scale(1.09);
        }
        .container {
            position: relative;
            max-width: 900px;
            margin-top: 42px;
        }
        .center-btn-bg {
            width: 100%; max-width:900px;
            margin: 0 auto 12px auto;
            background: #f7fbff;
            border-radius: 9px;
            box-shadow: 0 2px 13px #186fd31b;
            padding-top: 16px; padding-bottom: 16px;
        }
        .center-btn {
            display: flex;
            justify-content: center;
        }
        .amazon-btn {
            background: linear-gradient(90deg, #FFD814 0, #FF9900 100%);
            color: #232F3E;
            font-weight: 600;
            font-size: 1.14rem;
            padding: 10px 38px;
            border-radius: 8px;
            box-shadow: 0 2px 10px #ffda1433;
            border: none;
            outline: none;
            transition: background 0.16s, box-shadow 0.18s, color 0.18s;
        }
        .amazon-btn:hover, .amazon-btn:focus {
            background: linear-gradient(90deg, #FF9900 0, #FFD814 100%);
            color: #fff;
            box-shadow: 0 2px 18px #ff990055;
            cursor: pointer;
        }
        table.table thead tr {
            background: var(--amazon-blue) !important;
        }
        table.table thead tr th {
            color: #fff !important;
            font-size:1.08rem;
            font-family: 'Segoe UI',sans-serif;
            font-weight:600;
        }
        @media (max-width: 576px){
            .container { padding:0 2vw;}
            .center-btn-bg {padding:12px 2vw;}
            .amazon-btn { width:96vw; font-size:1rem; padding:10px 0;}
            .back-arrow { left:7px; top:1px;}
        }
    </style>
</head>
<body style="background:linear-gradient(120deg,#f8fcff 0,#e3f0ff 100%);">
    <div class="container">
        <a href="bookstore.jsp" class="back-arrow" title="Go to Featured Books">
            <span>
                <i class="bi bi-arrow-left-short" style="color:#232f3e;font-size:2rem;vertical-align:-2px;"></i>
            </span>
        </a>
        
        <a href="myorders.jsp" class="order-arrow" title="View My Orders" style="
    position: absolute;
    right: 24px;
    top: 7px;
    text-decoration: none;
    z-index: 10;
">
    <span style="
        display: inline-flex; align-items: center; justify-content: center;
        background: #FFD814;
        color:#232f3e;
        font-weight:700;
        padding:0 19px 0 12px;
        height:38px;
        border-radius: 50px;
        box-shadow: 0 2px 6px #232f3e21;
        font-size:1.12rem;
        transition: background 0.15s, box-shadow 0.13s, transform 0.13s;
    ">
        <i class="bi bi-clipboard-data" style="color:#232f3e;font-size:1.3em;margin-right:8px;"></i>
        My Orders
    </span>
</a>
        
        <h2 class="mt-4 mb-3 text-center" style="font-size:2.2rem;font-weight:bold;color:#232F3E;">
            <i class="bi bi-cart4" style="margin-right:8px;color:#186fd3;"></i> My Cart
        </h2>
        <table class="table table-bordered table-hover" style="background:#fff;border-radius:10px;box-shadow: 0 2px 15px #0002;">
            <thead>
                <tr>
                    <th>Book</th>
                    <th>Image</th>
                    <th>Price</th>
                    <th>Qty</th>
                    <th>Total</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <%
            boolean empty = true;
            while(rs2.next()) {
                empty = false;
                String title = rs2.getString("title");
                double price = rs2.getDouble("price");
                int quantity = rs2.getInt("quantity");
                String image = rs2.getString("image");
                double total = price * quantity;
                grandTotal += total;

                // --- session list update for bill.jsp ---
                Map<String,Object> tmp = new HashMap<>();
                tmp.put("name", title);
                tmp.put("desc", "");
                tmp.put("price", price);
                tmp.put("qty", quantity);
                cartBooks.add(tmp);
            %>
                <tr style="vertical-align: middle;">
                    <td style="font-weight:600;font-size:1.08rem;"><%= title %></td>
                    <td><img src="images/<%= image %>" width="54" style="border-radius:7px;box-shadow:0 1px 8px #0001;"></td>
                    <td><span style="font-weight:600;color:#186fd3;">₹<%= price %></span></td>
                    <td>
                        <div class="d-flex align-items-center">
                            
                            <form method="post" action="UpdateQuantityServlet" style="display:inline;">
                                <input type="hidden" name="book_id" value="<%= rs2.getInt("book_id") %>">
                                <input type="hidden" name="action" value="dec">
                                <button type="submit" class="btn btn-sm btn-warning" style="font-weight:700;padding:2px 8px;">–</button>
                            </form>
                            <span class="badge badge-info" style="font-size:1.07rem;margin:0 7px;"><%= quantity %></span>
                           
                            <form method="post" action="UpdateQuantityServlet" style="display:inline;">
                                <input type="hidden" name="book_id" value="<%= rs2.getInt("book_id") %>">
                                <input type="hidden" name="action" value="inc">
                                <button type="submit" class="btn btn-sm btn-success" style="font-weight:700;padding:2px 8px;">+</button>
                            </form>
                        </div>
                    </td>
                    <td style="font-weight:600;">
                        <span style="color:#22a212;">₹<%= total %></span>
                    </td>
                    <td>
                        <form method="post" action="RemoveCartServlet" style="display:inline;">
                            <input type="hidden" name="book_id" value="<%= rs2.getInt("book_id") %>">
                            <button type="submit" class="btn btn-sm btn-danger" style="font-weight:600;">
                                <i class="bi bi-trash"></i> Remove
                            </button>
                        </form>
                    </td>
                </tr>
            <%
            }
            session.setAttribute("cartBooks", cartBooks);   
            rs2.close(); ps2.close(); con.close();
            %>
            </tbody>
        </table>
        <%
        if(empty) {
        %>
            <div class="alert alert-info text-center mt-4">Your cart is empty.</div>
        <%
        } else {
        %>
            <div class="alert alert-success mt-3 text-right" style="font-size:1.25rem;font-weight:bold;">
                Grand Total: <span style="color:#186fd3;">₹<%= grandTotal %></span>
            </div>
            <div class="center-btn-bg">
                <div class="center-btn">
                    <form method="get" action="checkout.jsp" style="display:inline;">
                        <button type="submit" class="amazon-btn">
                            Proceed to Purchase
                        </button>
                    </form>
                </div>
            </div>
        <%
        }
        %>
    </div>
</body>
</html>