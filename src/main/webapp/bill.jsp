<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%
    String customerName = (String) session.getAttribute("customerFullName");
    if (customerName == null || customerName.trim().length() == 0) customerName = "Full Name Not Provided";

    List<Map<String, Object>> cartBooks = (List<Map<String, Object>>) session.getAttribute("cartBooks");
    if(cartBooks == null) cartBooks = new ArrayList<>();

    String paymentMode = (String) session.getAttribute("userPaymentMode");
    if(paymentMode == null) {
        paymentMode = request.getParameter("mode") != null ? request.getParameter("mode") : "Online";
    }
    paymentMode = paymentMode.trim();

    double deliveryCharge = "COD".equalsIgnoreCase(paymentMode) ? 50 : 0;
    double totalAmount = 0;
    int totalItems = 0;
    for(Map<String, Object> b : cartBooks) {
        double price = b.get("price") instanceof Double ? (double) b.get("price") : Double.parseDouble(b.get("price").toString());
        int qty = b.get("qty") instanceof Integer ? (int) b.get("qty") : Integer.parseInt(b.get("qty").toString());
        totalAmount += (price * qty);
        totalItems += qty;
    }
    double totalPay = totalAmount + deliveryCharge;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Bill - Bookstore</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body { background: #f7fcfe; }
        .bill-card {
            max-width:510px;margin:54px auto 0 auto;background:#fff;
            border-radius:19px;box-shadow:0 7px 34px #132c7b18;
            padding:34px 0 34px 0;font-family:'Segoe UI',sans-serif;
            border:2.7px solid #1d358d;position:relative;
        }
        .bill-title {
            text-align:center;font-size:1.65rem;font-weight:800;color:#183061;
            margin-bottom:6px;letter-spacing:.32px;margin-top:10px;text-shadow:0 1px 0 #fff;
        }
        .bill-underline{
            height:4px;width:92%;margin:0 auto 19px auto;
            background:linear-gradient(90deg,#141f53 60%,#2465b3 100%);
            border-radius:2px;
        }
        .bill-info {
            text-align:left;margin-bottom:14px;font-size:1.13rem;color:#1a2653;
            width:92%;margin-left:auto;margin-right:auto;
            font-family:'Segoe UI',sans-serif; font-weight:500;
        }
        .bill-info b {font-size:1.12em;font-weight:800;}
        .book-table{ width:92%;margin:0 auto 20px auto;background:#fafdff;box-shadow:0 1px 11px #1a41ce10;}
        .book-table th,.book-table td{padding:8px 8px;font-size:1.05rem;}
        .book-table th{background:#e9f0fa;font-weight:700;}
        .book-table tr:nth-child(even){background:#f5f7fd;}
        .charges-line{margin:8px 0 3px 0;font-size:1.18rem;color:#3a3a56;width:92%;margin-left:auto;margin-right:auto;}
        .pay-mode{margin-top:13px;font-size:1.13rem;color:#008b0e;font-weight:600;width:92%;margin-left:auto;margin-right:auto;}
        .cod-badge,
        .paid-badge{
            font-weight:700;color:#fff;font-size:1.13rem;
            padding:7px 26px 7px 22px;border-radius:17px;margin-bottom:9px;display:inline-block;
            margin-left:4%;margin-top:2.5px;letter-spacing:.6px;
        }
        .cod-badge{background:linear-gradient(97deg,#f36116 80%,#be2f03 100%);}
        .paid-badge{background:linear-gradient(103deg,#008959 80%,#043f28 100%);}
        .bill-tot-row td{font-weight:800;color:#142058;}
        .print-btn{
            margin:33px auto 0 auto;padding:13px 57px;
            background:linear-gradient(90deg,#141f53 68%,#2465b3 100%);
            color:#fff;font-weight:800;font-size:1.18rem;letter-spacing:.27px;
            border:none;border-radius:999px;box-shadow:0 2px 14px #1d358033;transition:background 0.17s;
            display:block;}
        .print-btn:hover{
            background:linear-gradient(99deg,#1b99c4 60%,#135fa6 100%);
            color:#fff;box-shadow:0px 5px 20px #2467be99;}
        .footer-note{font-size:1.03rem;color:#215192;margin-top:26px;text-align:center;font-weight:500;}
        .cod-msg {
            font-weight:800;color:#c92b04;font-size:1.14rem;text-align:center;width:92%;margin:7px auto 0 auto;line-height:1.33;
            background:#fff3f0;border-radius:12px;padding:7px 11px 7px 11px;margin-bottom:5px;
        }
    </style>
</head>
<body>
    <div class="bill-card">
        <div class="bill-title">Bookstore Order Bill</div>
        <div class="bill-underline"></div>
        <div class="bill-info">
            Customer: <b><%=customerName%></b><br>
            Total Items: <b><%=totalItems%></b>
        </div>
        <table class="book-table" border="0">
            <tr>
                <th>Book</th>
                <th>Details</th>
                <th>Qty</th>
                <th>Price (₹)</th>
                <th>Total (₹)</th>
            </tr>
            <% for(Map<String, Object> b: cartBooks){ %>
            <tr>
                <td style="font-weight:700;"><%=b.get("name")%></td>
                <td style="color:#435a6e;"><%=b.get("desc")%></td>
                <td><%=b.get("qty")%></td>
                <td><%=b.get("price")%></td>
                <td style="font-weight:700;"><%=((double)b.get("price")) * ((int)b.get("qty"))%></td>
            </tr>
            <% } %>
        </table>
        <div class="charges-line">Books Subtotal: ₹<%=totalAmount%></div>
        <% if("COD".equalsIgnoreCase(paymentMode)){ %>
            <div class="cod-badge">Cash on Delivery</div>
            <div class="charges-line" style="color:#d1572d;">Delivery Charge: ₹<%=deliveryCharge%></div>
            <div class="cod-msg">Please pay the delivery agent: ₹<%=totalPay%></div>
            <div class="footer-note">Your books will be handed over after payment to the agent.</div>
        <% } else { %>
            <div class="paid-badge">Paid Online</div>
            <div class="charges-line" style="font-weight:800;color:#008959;">Total Paid: ₹<%=totalPay%></div>
            <div class="footer-note">Thank you for shopping with us!</div>
        <% } %>
        <button class="print-btn" onclick="window.print()">
            <i class="bi bi-printer" style="margin-right:9px;font-size:1.13em;vertical-align:-2px;"></i>
            Print Bill
        </button>
    </div>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</body>
</html>