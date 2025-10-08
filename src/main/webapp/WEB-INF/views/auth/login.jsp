<%--

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8"/>
    <title>Login</title>
    <link rel="stylesheet" href="<c:url value='/resources/css/style.css'/>" />
</head>
<body>
<div class="container">
    <h2>Login</h2>
    <div id="msg" style="color:red"></div>
    <form id="loginForm">
        <input id="username" name="username" placeholder="Username" required />
        <input id="password" name="password" type="password" placeholder="Password" required />
        <button type="submit">Login</button>
    </form>
</div>

<script>
document.getElementById('loginForm').addEventListener('submit', async function(e) {
    e.preventDefault();
    const username = document.getElementById('username').value.trim();
    const password = document.getElementById('password').value;

    const res = await fetch(window.location.origin + '<c:url value="/inventory-management/api/auth/login"/>'.replace('/inventory-management',''), {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ username, password })
    });

    if(!res.ok) {
        document.getElementById('msg').innerText = "Invalid credentials";
        return;
    }
    const data = await res.json();
    // data: { token, role }
    localStorage.setItem('jwt', data.token);
    localStorage.setItem('role', data.role);
    // redirect based on role
    if(data.role === 'ADMIN') window.location.href = '<c:url value="/admin/home"/>';
    else window.location.href = '<c:url value="/supplier/home"/>';
});
</script>
</body>
</html>

--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Inventory Management</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            display: flex;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            max-width: 1000px;
            width: 100%;
            min-height: 600px;
        }

        .left-section {
            flex: 1;
            padding: 60px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        h1 {
            font-size: 32px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #666;
            font-size: 14px;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            font-size: 14px;
            font-weight: 500;
            color: #333;
            margin-bottom: 8px;
        }

        input[type="email"],
        input[type="password"],
        input[type="text"] {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s;
            background: #f8f9fa;
        }

        input:focus {
            outline: none;
            border-color: #667eea;
            background: white;
        }

        input::placeholder {
            color: #999;
        }

        .remember-forgot {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 25px;
        }

        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            color: #666;
        }

        .remember-me input[type="checkbox"] {
            width: 18px;
            height: 18px;
            cursor: pointer;
        }

        .forgot-link {
            color: #667eea;
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
        }

        .forgot-link:hover {
            text-decoration: underline;
        }

        .login-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #1e2139 0%, #2d3250 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            margin-bottom: 20px;
        }

        .login-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(30, 33, 57, 0.4);
        }

        .register-link {
            text-align: center;
            font-size: 14px;
            color: #666;
        }

        .register-link a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }

        .register-link a:hover {
            text-decoration: underline;
        }

        .right-section {
            flex: 1;
            background: linear-gradient(135deg, #f8f9ff 0%, #fef0ff 100%);
            padding: 60px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .illustration {
            width: 100%;
            max-width: 450px;
            height: auto;
        }

        .error-message {
            background: #fee;
            color: #c33;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 14px;
            display: none;
        }

        .error-message.show {
            display: block;
        }

        @media (max-width: 768px) {
            .container {
                flex-direction: column;
            }

            .right-section {
                display: none;
            }

            .left-section {
                padding: 40px 30px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="left-section">
            <div class="logo"></div>
            <h1>Login</h1>
            <p class="subtitle">See your growth and get support</p>

            <div id="msg" class="error-message"></div>

            <form id="loginForm">
                <div class="form-group">
                    <label for="username">Username*</label>
                    <input type="text" id="username" name="username" placeholder="Enter your username" required>
                </div>

                <div class="form-group">
                    <label for="password">Password*</label>
                    <input type="password" id="password" name="password" placeholder="minimum 8 characters" required>
                </div>

                <div class="remember-forgot">
                    <label class="remember-me">
                        <input type="checkbox" name="remember">
                        <span>Remember me</span>
                    </label>
                    <a href="#" class="forgot-link">Forgot password?</a>
                </div>

                <button type="submit" class="login-btn">Login</button>
            </form>

            <p class="register-link">
                Not registered yet? <a href="${pageContext.request.contextPath}/register">Create an account</a>
            </p>
        </div>

        <div class="right-section">
            <img src="${pageContext.request.contextPath}/resources/images/login-inv-mgt.png" 
                 alt="Inventory Management Illustration" class="illustration">
        </div>
    </div>

   <script>
    document.getElementById('loginForm').addEventListener('submit', async function(e) {
        e.preventDefault();

        const username = document.getElementById('username').value.trim();
        const password = document.getElementById('password').value;
        const msgDiv = document.getElementById('msg');

        try {
            const res = await fetch('/inventory-management/api/auth/login', {
                method: 'POST',
                headers: { 'Content-Type': 'application/json' },
                body: JSON.stringify({ username, password })
            });

            if (!res.ok) {
                msgDiv.innerText = "Invalid credentials";
                msgDiv.classList.add('show');
                return;
            }

            const data = await res.json();

            // Clear any previous error messages
            msgDiv.classList.remove('show');

            // Store JWT and role in localStorage
            localStorage.setItem('jwtToken', data.token);
            localStorage.setItem('userRole', data.role);

            // Redirect based on role
            const basePath = window.location.origin;
            console.log(basePath);
            if (data.role === 'ADMIN') {
                window.location.href = basePath + '/inventory-management/admin/home';
            } else {
                window.location.href = basePath + '/inventory-management/supplier/home';
            }

        } catch (error) {
            msgDiv.innerText = "Login failed. Please try again.";
            msgDiv.classList.add('show');
            console.error('Login error:', error);
        }
    });
</script>
</body>
</html>