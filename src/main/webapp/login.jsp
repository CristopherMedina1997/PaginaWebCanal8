<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    HttpSession s = request.getSession(false);
    if (s != null && s.getAttribute("usuario") != null) {
        response.sendRedirect(request.getContextPath() + "/noticia");
        return;
    }
    String error       = (String) request.getAttribute("error");
    String emailPrevio = (String) request.getAttribute("emailIngresado");
    boolean logout     = "true".equals(request.getParameter("logout"));
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Acceso Administrador - Canal 8</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: Arial, sans-serif;
            background: #0d1f2d;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .login-wrapper {
            width: 100%;
            max-width: 420px;
        }

        
        .logo-header {
            text-align: center;
            margin-bottom: 25px;
        }
        .logo-header img {
            height: 90px;
            width: auto;
            border-radius: 10px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.4);
        }
        .logo-header h2 {
            color: white;
            font-size: 1.2rem;
            margin-top: 12px;
            font-weight: 700;
        }
        .logo-header p {
            color: #7fa8cc;
            font-size: 0.85rem;
            margin-top: 4px;
        }

        
        .login-card {
            background: white;
            border-radius: 12px;
            padding: 35px 30px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
        }

        .login-card h3 {
            font-size: 1.2rem;
            color: #1a3a5c;
            margin-bottom: 5px;
            font-weight: 700;
        }
        .login-card p {
            font-size: 13px;
            color: #999;
            margin-bottom: 25px;
        }

   
        .alert {
            padding: 10px 14px;
            border-radius: 6px;
            font-size: 13px;
            margin-bottom: 18px;
            border-left: 4px solid;
        }
        .alert-error  { background: #fdecea; border-color: #e74c3c; color: #c0392b; }
        .alert-info   { background: #e8f0f7; border-color: #1a3a5c; color: #1a3a5c; }

        
        .form-group { margin-bottom: 18px; }
        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: #555;
            margin-bottom: 6px;
        }
        .form-group input {
            width: 100%;
            padding: 11px 14px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            color: #333;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
        }
        .form-group input:focus {
            border-color: #1a3a5c;
            box-shadow: 0 0 0 3px rgba(26,58,92,0.1);
        }
        .form-group input::placeholder { color: #bbb; }

        
        .btn-login {
            width: 100%;
            padding: 12px;
            background: #1a3a5c;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s, transform 0.1s;
            margin-top: 5px;
        }
        .btn-login:hover  { background: #122840; }
        .btn-login:active { transform: scale(0.98); }

        
        .login-footer {
            text-align: center;
            margin-top: 20px;
            font-size: 13px;
            color: #7fa8cc;
        }
        .login-footer a {
            color: #7fa8cc;
            text-decoration: none;
            transition: color 0.2s;
        }
        .login-footer a:hover { color: white; }

        @media (max-width: 480px) {
            .login-card { padding: 25px 20px; }
        }
    </style>
</head>
<body>

<div class="login-wrapper">

    
    <div class="logo-header">
        <img src="<%=request.getContextPath()%>/imagenes/logo_canal.jpg" alt="Logo Canal 8">
        <h2>Canal 8 Los Sauces TV</h2>
        <p>Panel de Administración</p>
    </div>

  
    <div class="login-card">
        <h3>Iniciar Sesión</h3>
        <p>Ingresa tus credenciales para continuar</p>

        <% if (logout) { %>
            <div class="alert alert-info">
                Sesión cerrada correctamente.
            </div>
        <% } %>

        <% if (error != null) { %>
            <div class="alert alert-error">
                &#9888; <%=error%>
            </div>
        <% } %>

        <form action="<%=request.getContextPath()%>/login" method="post">

            <div class="form-group">
                <label for="txtCorreo">Correo electrónico</label>
                <input type="email"
                       id="txtCorreo"
                       name="txtCorreo"
                       placeholder="correo@ejemplo.com"
                       value="<%=emailPrevio != null ? emailPrevio : ""%>"
                       required>
            </div>

            <div class="form-group">
                <label for="txtContraseña">Contraseña</label>
                <input type="password"
                       id="txtContraseña"
                       name="txtContraseña"
                       placeholder="••••••••"
                       required>
            </div>

            <button type="submit" class="btn-login">
                Ingresar al Panel
            </button>

        </form>
    </div>

    <div class="login-footer">
        <a href="<%=request.getContextPath()%>/noticias">&#8592; Volver al sitio</a>
    </div>

</div>

</body>
</html>