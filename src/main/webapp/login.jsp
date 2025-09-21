<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Bookstore Login</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body {
            background: linear-gradient(125deg,#f8fdff 0,#e9ecef 100%);
        }
        .login-container {
            margin-top: 60px;
            max-width: 400px;
            padding: 38px 36px 28px 36px;
            background: #fff;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.14);
            position: relative;
        }
        .login-title {
            font-weight: 700;
            font-size: 2.12rem;
            text-align: center;
            color: #FF9900;
            letter-spacing: 1px;
        }
        .input-icon {
            position: relative;
        }
        .input-icon .form-control {
            padding-right: 42px;
        }
        .toggle-password {
            position: absolute;
            right: 16px;
            top: 0;
            bottom: 0;
            height: 100%;
            display: flex;
            align-items: center;
            cursor: pointer;
            color: #007bff;
            font-size: 1.25rem;
            z-index: 2;
        }
        .btn-login {
            background: linear-gradient(90deg,#FF9900,#1e88e5 95%);
            color: #fff;
            font-weight: bold;
            border: none;
            border-radius: 7px;
            font-size: 1.1rem;
            transition: box-shadow .17s;
            box-shadow: 0 2px 8px rgba(41,121,255,.09);
        }
        .btn-login:hover {
            background: linear-gradient(90deg,#1e88e5,#FF9900 95%);
            color: #fff;
        }
        .signup-link {
            text-align: center;
            margin-top: 18px;
            font-weight: 500;
            font-size: 1rem;
        }
        .signup-link a {
            color: #FF9900; font-weight: bold;
        }
        .form-group label {
            font-weight: 500;
            color: #232F3E;
        }
        .form-control:focus {
            border-color: #007bff;
            box-shadow: 0 0 6px #007bff33;
        }
        .app-logo {
            display: block;
            margin: -38px auto 18px auto;
            font-size: 2.4rem;
            color: #FF9900;
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container d-flex flex-column align-items-center justify-content-center" style="min-height:100vh;">
        <div class="login-container mx-auto">
            <!-- Premium Logo/Icon -->
            <div class="app-logo">
                <i class="bi bi-book"></i>
            </div>
            <div class="login-title mb-4">Bookstore Login</div>
            <form method="post" action="login">
                <div class="form-group">
                    <label>Email address</label>
                    <input type="email" class="form-control" name="email" placeholder="Enter Email" required autofocus>
                </div>
                <div class="form-group input-icon">
                    <label>Password</label>
                    <input type="password" class="form-control" name="password" id="pass" placeholder="Password" required autocomplete="off">
                    <span class="toggle-password" onclick="togglePassword();">
                        <i class="bi bi-eye-slash" id="toggleIcon"></i>
                    </span>
                </div>
                <button type="submit" class="btn btn-login btn-block mt-3">Login</button>
            </form>
            <div class="signup-link mt-2">
                <span>New user? </span>
                <a href="signup.jsp">Sign Up</a>
            </div>
            <% if(request.getParameter("error")!=null) { %>
                <div class="alert alert-danger mt-3">Invalid Credentials!</div>
            <% } %>
        </div>
    </div>
    <script>
        function togglePassword(){
            var x = document.getElementById("pass");
            var icon = document.getElementById("toggleIcon");
            if(x.type === "password"){
                x.type = "text";
                icon.className = "bi bi-eye";
            } else {
                x.type = "password";
                icon.className = "bi bi-eye-slash";
            }
        }
    </script>
</body>
</html>