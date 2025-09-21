<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Bookstore Home</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { min-height: 100vh; background: linear-gradient(120deg,#f8fcff 0,#e3f0ff 100%);}
        .navbar-custom { background: #232F3E; border-bottom: 1px solid #ececec; box-shadow: 0 2px 8px rgba(0,0,0,0.07);}
        .navbar-custom .navbar-brand {color: #FF9900 !important; font-size: 1.55rem; font-weight: bold; letter-spacing: 1px;}
        .navbar-custom .nav-link { color: #fff !important; font-weight:500; font-size: 1.10rem; border-radius:6px; margin: 0 3px; padding:10px 20px; transition:0.18s;}
        .navbar-custom .nav-link:hover { background: #FF9900; color: #232F3E !important; box-shadow: 0 2px 8px rgba(255,153,0,0.11);}
        .custom-success { background: linear-gradient(90deg,#56ffa1 0,#89f7fe 100%); color: #0c462f; font-weight: bold; font-size: 1.1rem; border-radius: 10px; box-shadow: 0 2px 12px rgba(86,255,161,0.14); padding: 10px 0; margin:22px 0 30px 0;}
        .featured-title {color: #232F3E; font-size: 2.18rem; font-weight: bold; margin-bottom: 28px; letter-spacing: 1px;}
        .card {width: 250px; height: 430px; margin-left: auto; margin-right: auto; box-shadow: 0 2px 8px rgba(45,53,60,.09); border-radius: 10px; border: none; background: #fff; display: flex; flex-direction: column; justify-content: flex-start;}
        .card-img-top {height: 220px; width: 100%; object-fit: contain; background: #f6f7fa; border-radius: 8px 8px 0 0; margin-bottom: 0px; display: block; padding: 7px;}
        .card-body {flex: 1 1 auto; display: flex; flex-direction: column; justify-content: flex-start; padding: 0.8rem 1.1rem 1rem 1.1rem;}
        .card-title {margin-bottom: 8px; margin-top: 0; line-height: 1.22; width: 100%; min-height: 26px;}
        .card-text {margin-bottom: 8px; margin-top: 0; line-height: 1.22; width: 100%; min-height: 38px;}
        .btn-primary {background: linear-gradient(90deg,#232F3E,#1E88E5 100%); border: none; font-weight:600; font-size:1.07rem; margin-top: auto; width: 100%;}
        .btn-primary:hover {background: linear-gradient(90deg,#1E88E5,#232F3E 100%); box-shadow:0 1px 8px rgba(41,121,255,.11);}
        .center-search { width: 350px; margin: 0 20px;}
        @media (max-width:991.98px) {
            .navbar-content-row {
                display: flex;
                align-items: center;
                justify-content: space-between;
                width: 100%;
                padding-top: 4px;    
                padding-bottom: 0px;
            }
            .navbar-brand {
                margin-right:0; padding-left:8px;
            }
            .navbar-toggler {
                border: none;
                outline: none !important;
                box-shadow: none;
                margin-left: auto;
                margin-right: 8px;
                display: block;
            }
            .navbar-toggler-icon {
                background-image: none;
                display: flex;
            }
            .navbar-toggler-icon::after {
                content: "";
                display: block;
                width: 30px;
                height: 22px;
                background-repeat: no-repeat;
                background-position: center;
                background-size: contain;
                background-image: url("data:image/svg+xml;utf8,<svg viewBox='0 0 30 22' xmlns='http://www.w3.org/2000/svg'><path stroke='white' stroke-width='3' d='M4 5h22M4 11h22M4 17h22'/></svg>");
            }
            .center-search {
                width: 98vw;
                max-width: 500px;
                margin: 2px auto 0 auto;
                display: block;
            }
        }
        @media (min-width:992px) {
            .navbar-toggler {display: none !important;}
            .navbar-custom .navbar-collapse {display: flex !important;}
            .navbar-custom .navbar-nav {flex-direction: row !important;}
            .center-search {width: 350px; margin: 0 20px;}
        }
        @media (max-width:1200px){
            .card { width: 340px;}
        }
        @media (max-width:992px){
            .card { width: 95vw;}
        }
        @media (max-width:768px){
            .card { width: 98vw; margin-bottom: 18px;}
            .featured-title { font-size: 1.3rem;}
        }
        @media (max-width:576px){
            .card { width: 99vw;}
            .navbar-custom .navbar-brand { font-size: 1.1rem;}
            .center-search {width: 99vw; max-width:100%;}
        }
    </style>
</head>
<body>


    <nav class="navbar navbar-expand-lg navbar-custom">
        <div class="container-fluid">
            <div class="navbar-content-row">
                <a class="navbar-brand" href="bookstore.jsp">
                    <i class="bi bi-book"></i> Bookstore
                </a>
                <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav"
                    aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
            </div>
          
          
            <form class="d-flex center-search" method="get" action="bookstore.jsp">
                <div class="input-group">
                    <input type="text" name="search" class="form-control" placeholder="Search books..." style="border-radius:8px 0 0 8px;">
                    <button class="btn btn-warning" type="submit" style="border-radius:0 8px 8px 0;">
                        <i class="bi bi-search"></i>
                    </button>
                </div>
            </form>
            <div class="collapse navbar-collapse" id="navbarNav">
                <%
                    String username = (String)session.getAttribute("username");
                %>
                <ul class="navbar-nav" style="margin-left:auto;">
                <% if (username == null || username.trim().isEmpty()) { %>
                    <li class="nav-item"><a class="nav-link" href="login.jsp"><i class="bi bi-person-circle"></i> Login</a></li>
                    <li class="nav-item"><a class="nav-link" href="signup.jsp"><i class="bi bi-pencil-square"></i> Signup</a></li>
                <% } else { %>
                    <li class="nav-item">
                        <span class="nav-link" style="color:#fff; font-weight:600;">
                            <i class="bi bi-person-circle" style="font-size:1.15rem; margin-right:7px;"></i>
                            Welcome, <%= username %>
                        </span>
                    </li>
                <% } %>
                    <li class="nav-item"><a class="nav-link" href="cart.jsp"><i class="bi bi-cart4"></i> My Cart</a></li>
                    <li class="nav-item"><a class="nav-link" href="logout"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
                </ul>
            </div>
        </div>
    </nav>
    <%
        String success = request.getParameter("success");
        if ("1".equals(success)) {
    %>
        <div class="custom-success text-center">
            <span style="font-size: 1.19rem; margin-right:7px;">&#10004;</span> Book added to cart!
        </div>
    <%
        }
    %>
    <div class="container mt-3">
        <h2 class="featured-title text-center">Featured Books</h2>
        <div class="row">
            <%
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/bookstoredb", "root", "Dheeraj@005"
                );
                String search = request.getParameter("search");
                String sql;
                if(search != null && !search.trim().isEmpty()){
                    sql = "SELECT * FROM books WHERE title LIKE '%" + search + "%'";
                } else {
                    sql = "SELECT * FROM books";
                }
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(sql);
                while(rs.next()) {
            %>
            <div class="col-12 col-sm-6 col-md-3 mb-4 d-flex justify-content-center">
                <div class="card h-100">
                    <img src="images/<%=rs.getString("image")%>" class="card-img-top" alt="Book Image">
                    <div class="card-body">
                        <h5 class="card-title"><%=rs.getString("title")%></h5>
                        <p class="card-text"><%=rs.getString("description")%></p>
                        <p><b>Author:</b> <%=rs.getString("author")%></p>
                        <p><b>Price:</b> ₹<%=rs.getDouble("price")%></p>
                        <a href="addToCart?book_id=<%=rs.getInt("id")%>" class="btn btn-primary btn-block">Add to Cart</a>
                    </div>
                </div>
            </div>
            <%
                }
                rs.close();
                st.close();
                con.close();
            %>
        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>