<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Usuario" %>
<%@ page import="java.util.List" %>
<%
    HttpSession s = request.getSession(false);
    if (s == null || s.getAttribute("usuario") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Usuario usuario  = (Usuario) s.getAttribute("usuario");
    List<?> mensajes = (List<?>) request.getAttribute("mensajes");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mensajes - Canal 8</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: Arial, sans-serif;
            background: #0d1f2d;
            min-height: 100vh;
            padding: 30px 20px;
        }

        .top-bar {
            background: #1a3a5c;
            border-radius: 10px;
            padding: 15px 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            max-width: 1100px;
            margin-left: auto;
            margin-right: auto;
        }
        .top-bar-logo {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .top-bar-logo img {
            height: 45px;
            width: auto;
            border-radius: 6px;
        }
        .top-bar-logo span { color: white; font-size: 1rem; font-weight: 700; }
        .top-bar-usuario span { color: #7fa8cc; font-size: 13px; }
        .top-bar-usuario strong { color: white; }

        .nav-btns {
            display: flex;
            gap: 10px;
            max-width: 1100px;
            margin: 0 auto 25px auto;
            flex-wrap: wrap;
        }
        .nav-btns a {
            padding: 8px 16px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: background 0.2s;
        }
        .btn-crear  { background: #1a3a5c; color: white; }
        .btn-crear:hover { background: #122840; }
        .btn-listar { background: rgba(255,255,255,0.1); color: #7fa8cc; }
        .btn-listar:hover { background: rgba(255,255,255,0.2); color: white; }
        .btn-salir  { background: rgba(231,76,60,0.2); color: #e74c3c; margin-left: auto; }
        .btn-salir:hover { background: rgba(231,76,60,0.35); }

        .contenedor { max-width: 1100px; margin: 0 auto; }

        .seccion-titulo {
            font-size: 1.2rem;
            font-weight: 700;
            color: white;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 3px solid #1a3a5c;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .seccion-titulo span {
            background: #1a3a5c;
            color: white;
            padding: 3px 10px;
            border-radius: 4px;
            font-size: 13px;
        }
        .badge-nuevos {
            background: #e74c3c;
            color: white;
            padding: 3px 10px;
            border-radius: 4px;
            font-size: 13px;
        }

        .tabla-wrapper {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.3);
        }
        table { width: 100%; border-collapse: collapse; }
        thead { background: #1a3a5c; color: white; }
        thead th {
            padding: 14px 16px;
            text-align: left;
            font-size: 13px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }
        tbody tr {
            border-bottom: 1px solid #f0f0f0;
            transition: background 0.2s;
        }
        tbody tr:hover { background: #f8f9fa; }
        tbody tr.no-leido { background: #e8f0f7; }
        tbody tr.no-leido:hover { background: #dce8f5; }
        tbody td {
            padding: 14px 16px;
            font-size: 14px;
            color: #333;
            vertical-align: top;
        }
        .td-nombre { font-weight: 700; color: #1a3a5c; }
        .td-email  { color: #666; font-size: 13px; }
        .td-mensaje { max-width: 300px; line-height: 1.5; }
        .td-fecha  { color: #999; font-size: 12px; white-space: nowrap; }

        .badge-leido {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
        }
        .badge-nuevo { background: #fdecea; color: #e74c3c; }
        .badge-visto { background: #e8f5e9; color: #27ae60; }

        .acciones { display: flex; gap: 6px; }
        .btn-leido {
            padding: 5px 10px;
            background: #e8f0f7;
            color: #1a3a5c;
            text-decoration: none;
            border-radius: 4px;
            font-size: 11px;
            font-weight: 700;
            transition: background 0.2s;
            white-space: nowrap;
        }
        .btn-leido:hover { background: #d0e3f0; }
        .btn-eliminar {
            padding: 5px 10px;
            background: #fdecea;
            color: #e74c3c;
            text-decoration: none;
            border-radius: 4px;
            font-size: 11px;
            font-weight: 700;
            transition: background 0.2s;
        }
        .btn-eliminar:hover { background: #fadbd8; }

        .sin-mensajes {
            text-align: center;
            color: #7fa8cc;
            padding: 60px 0;
        }
        .sin-mensajes h3 { font-size: 1.1rem; }

        @media (max-width: 768px) {
            .top-bar { flex-direction: column; gap: 10px; }
            table { display: block; overflow-x: auto; }
        }
    </style>
</head>
<body>

<!-- Top bar -->
<div class="top-bar">
    <div class="top-bar-logo">
        <img src="<%=request.getContextPath()%>/imagenes/logo_canal.jpg" alt="Logo Canal 8">
        <span>Canal 8 Los Sauces TV</span>
    </div>
    <div class="top-bar-usuario">
        <span>Bienvenido, <strong><%=usuario.getNombreCompleto()%></strong></span>
    </div>
</div>

<!-- Navegación -->
<div class="nav-btns">
    <a href="<%=request.getContextPath()%>/noticia" class="btn-crear">
        &#43; Nueva Noticia
    </a>
    <a href="<%=request.getContextPath()%>/listarNoticias" class="btn-listar">
        &#128240; Ver Noticias
    </a>
    <a href="<%=request.getContextPath()%>/noticias" class="btn-listar">
        &#127760; Ver Sitio Web
    </a>
    <a href="<%=request.getContextPath()%>/logout" class="btn-salir">
        &#128274; Cerrar Sesion
    </a>
</div>

<!-- Contenido -->
<div class="contenedor">

    <%
        int nuevos = 0;
        if (mensajes != null) {
            for (int i = 0; i < mensajes.size(); i++) {
                String[] m = (String[]) mensajes.get(i);
                if ("0".equals(m[5])) nuevos++;
            }
        }
    %>

    <div class="seccion-titulo">
        &#128222; Mensajes de Contacto
        <% if (mensajes != null) { %>
            <span><%=mensajes.size()%> total</span>
        <% } %>
        <% if (nuevos > 0) { %>
            <span class="badge-nuevos"><%=nuevos%> nuevos</span>
        <% } %>
    </div>

    <% if (mensajes == null || mensajes.isEmpty()) { %>
        <div class="sin-mensajes">
            <h3>&#128222; No hay mensajes aun.</h3>
        </div>
    <% } else { %>
        <div class="tabla-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Nombre</th>
                        <th>Email</th>
                        <th>Mensaje</th>
                        <th>Fecha</th>
                        <th>Estado</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (int i = 0; i < mensajes.size(); i++) {
                            String[] m = (String[]) mensajes.get(i);
                            boolean leido = "1".equals(m[5]);
                            String trClass = leido ? "" : "no-leido";
                    %>
                    <tr class="<%=trClass%>">
                        <td><%=m[0]%></td>
                        <td class="td-nombre"><%=m[1]%></td>
                        <td class="td-email">
                            <a href="mailto:<%=m[2]%>" style="color:#1a3a5c;"><%=m[2]%></a>
                        </td>
                        <td class="td-mensaje"><%=m[3]%></td>
                        <td class="td-fecha"><%=m[4]%></td>
                        <td>
                            <span class="badge-leido <%=leido ? "badge-visto" : "badge-nuevo"%>">
                                <%=leido ? "Leido" : "Nuevo"%>
                            </span>
                        </td>
                        <td>
                            <div class="acciones">
                                <% if (!leido) { %>
                                    <a href="<%=request.getContextPath()%>/mensajes?accion=leido&id=<%=m[0]%>"
                                       class="btn-leido">&#10003; Leido</a>
                                <% } %>
                                <a href="<%=request.getContextPath()%>/mensajes?accion=eliminar&id=<%=m[0]%>"
                                   class="btn-eliminar"
                                   onclick="return confirm('Eliminar este mensaje?')">
                                   &#128465; Eliminar
                                </a>
                            </div>
                        </td>
                    </tr>
                    <%  }  %>
                </tbody>
            </table>
        </div>
    <% } %>

</div>

</body>
</html>