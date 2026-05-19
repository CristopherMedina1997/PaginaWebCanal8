<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%
    String[] noticia   = (String[]) request.getAttribute("noticia");
    List<?> categorias = (List<?>) request.getAttribute("categorias");
    String  catActual  = request.getParameter("categoria");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= noticia != null ? noticia[1] : "Noticia" %> - Canal 8</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; color: #333; }

        .header-top {
            background: #1a3a5c; color: white;
            padding: 15px 40px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .logo { display: flex; align-items: center; gap: 15px; }
        .logo img {
            height: 60px; width: auto;
            border-radius: 6px;
        }
        .logo-texto h1 { font-size: 1.4rem; font-weight: 900; }
        .logo-texto p  { font-size: 0.75rem; opacity: 0.85; }
        .header-acceso a {
            color: white; text-decoration: none;
            background: rgba(255,255,255,0.2);
            padding: 8px 16px; border-radius: 4px;
            font-size: 14px; transition: background 0.2s;
        }
        .header-acceso a:hover { background: rgba(255,255,255,0.35); }

        .barra-fecha {
            background: #122840; color: white;
            padding: 6px 40px; font-size: 13px;
            display: flex; justify-content: space-between;
        }

        .nav-categorias {
            background: #0d1f2d; padding: 0 40px;
            display: flex; overflow-x: auto;
        }
        .nav-categorias a {
            color: #ccc; text-decoration: none;
            padding: 14px 18px; font-size: 14px;
            font-weight: 600; text-transform: uppercase;
            letter-spacing: 0.05em; white-space: nowrap;
            transition: background 0.2s, color 0.2s;
        }
        .nav-categorias a:hover { background: #1a3a5c; color: white; }

        .contenedor {
            max-width: 800px; margin: 40px auto; padding: 0 20px;
        }

        .articulo {
            background: white; border-radius: 8px; padding: 40px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        .articulo-header {
            border-bottom: 3px solid #1a3a5c;
            padding-bottom: 20px; margin-bottom: 25px;
        }
        .articulo .categoria {
            display: inline-block; background: #e8f0f7; color: #1a3a5c;
            padding: 4px 12px; border-radius: 12px;
            font-size: 13px; font-weight: 700;
            text-transform: uppercase; margin-bottom: 15px;
        }
        .articulo h2 {
            font-size: 1.8rem; color: #222;
            line-height: 1.3; margin-bottom: 10px;
        }
        .articulo .fecha { color: #999; font-size: 13px; }
        .articulo .contenido {
            color: #444; line-height: 1.9;
            font-size: 16px; text-align: justify;
        }
        .btn-volver {
            display: inline-block; margin-top: 30px;
            padding: 10px 20px; background: #1a3a5c; color: white;
            text-decoration: none; border-radius: 4px;
            transition: background 0.2s;
        }
        .btn-volver:hover { background: #122840; }

        .footer {
            background: #0d1f2d; color: #aaa; text-align: center;
            padding: 30px 20px; margin-top: 50px; font-size: 14px;
        }
        .footer strong { color: white; }
        .footer p { margin-top: 6px; font-size: 12px; }

        @media (max-width: 768px) {
            .header-top { padding: 15px 20px; flex-direction: column; gap: 10px; }
            .articulo { padding: 20px; }
            .articulo h2 { font-size: 1.4rem; }
        }
    </style>
</head>
<body>

<div class="header-top">
    <div class="logo">
        <img src="<%= request.getContextPath() %>/imagenes/logo_canal.jpg" alt="Logo Canal 8">
        <div class="logo-texto">
            <h1>Canal 8 Los Sauces TV</h1>
            <p>Tu canal de noticias local</p>
        </div>
    </div>
    <div class="header-acceso">
        <a href="<%= request.getContextPath() %>/login.jsp">🔐 Acceso Admin</a>
    </div>
</div>

<div class="barra-fecha">
    <span>📍 Los Sauces, Chile</span>
    <span id="fechaHoy"></span>
</div>

<nav class="nav-categorias">
    <a href="<%= request.getContextPath() %>/noticias">Todas</a>
    <% if (categorias != null) {
        for (int i = 0; i < categorias.size(); i++) {
            String[] cat = (String[]) categorias.get(i);
    %>
        <a href="<%= request.getContextPath() %>/noticias?categoria=<%= cat[0] %>">
            <%= cat[1] %>
        </a>
    <%  }
       } %>
</nav>

<div class="contenedor">
    <% if (noticia != null) { %>
    <div class="articulo">
        <div class="articulo-header">
            <span class="categoria">
                <%= noticia[6] != null ? noticia[6] : "General" %>
            </span>
            <h2><%= noticia[1] %></h2>
            <div class="fecha">📅 <%= noticia[3] %></div>
        </div>
        <div class="contenido"><%= noticia[2] %></div>
        <a href="<%= request.getContextPath() %>/noticias" class="btn-volver">
            ← Volver a noticias
        </a>
    </div>
    <% } else { %>
        <p style="text-align:center; color:#999; padding: 60px 0;">
            Noticia no encontrada.
        </p>
    <% } %>
</div>

<div class="footer">
    <strong>Canal 8 Los Sauces TV</strong>
    <p>© 2024 Todos los derechos reservados · Los Sauces, Chile</p>
</div>

<script>
    const fecha = new Date();
    const opciones = { weekday:'long', year:'numeric', month:'long', day:'numeric' };
    document.getElementById('fechaHoy').textContent =
        fecha.toLocaleDateString('es-CL', opciones);
</script>

</body>
</html>