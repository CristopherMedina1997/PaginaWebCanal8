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
    List<?> noticias = (List<?>) request.getAttribute("noticias");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Listar Noticias - Canal 8</title>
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
        .top-bar-logo span {
            color: white;
            font-size: 1rem;
            font-weight: 700;
        }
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
        .btn-crear   { background: #1a3a5c; color: white; }
        .btn-crear:hover { background: #122840; }
        .btn-sitio   { background: rgba(255,255,255,0.1); color: #7fa8cc; }
        .btn-sitio:hover { background: rgba(255,255,255,0.2); color: white; }
        .btn-salir   { background: rgba(231,76,60,0.2); color: #e74c3c; margin-left: auto; }
        .btn-salir:hover { background: rgba(231,76,60,0.35); }

        
        .contenedor {
            max-width: 1100px;
            margin: 0 auto;
        }

       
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

    
        .tarjetas {
            display: flex;
            flex-wrap: wrap;
            gap: 24px;
        }
        .tarjeta {
            background: white;
            border-radius: 10px;
            width: 320px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.2);
            overflow: hidden;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .tarjeta:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 28px rgba(0,0,0,0.3);
        }
        .tarjeta-banner { background: #1a3a5c; height: 6px; }
        .tarjeta-body { padding: 20px; }

        .tarjeta-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }
        .tarjeta-categoria {
            display: inline-block;
            background: #e8f0f7;
            color: #1a3a5c;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
        }
        .estado-publicada {
            display: inline-block;
            background: #e8f5e9;
            color: #27ae60;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
        }
        .estado-borrador {
            display: inline-block;
            background: #fff8e1;
            color: #f39c12;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
        }
        .tarjeta h3 {
            font-size: 0.95rem;
            color: #222;
            margin-bottom: 10px;
            line-height: 1.4;
        }
        .tarjeta .resumen {
            color: #666;
            font-size: 13px;
            line-height: 1.6;
            height: 65px;
            overflow: hidden;
        }
        .tarjeta .fecha {
            font-size: 11px;
            color: #999;
            margin-top: 12px;
            padding-top: 12px;
            border-top: 1px solid #f0f0f0;
        }

       
        .acciones {
            display: flex;
            gap: 8px;
            margin-top: 14px;
        }
        .btn-ver {
            flex: 1; padding: 7px 0;
            background: #e8f0f7; color: #1a3a5c;
            text-decoration: none; border-radius: 5px;
            font-size: 12px; font-weight: 700;
            text-align: center; transition: background 0.2s;
        }
        .btn-ver:hover { background: #d0e3f0; }
        .btn-editar {
            flex: 1; padding: 7px 0;
            background: #fff8e1; color: #f39c12;
            text-decoration: none; border-radius: 5px;
            font-size: 12px; font-weight: 700;
            text-align: center; transition: background 0.2s;
        }
        .btn-editar:hover { background: #fdebd0; }
        .btn-eliminar {
            flex: 1; padding: 7px 0;
            background: #fdecea; color: #e74c3c;
            text-decoration: none; border-radius: 5px;
            font-size: 12px; font-weight: 700;
            text-align: center; transition: background 0.2s;
        }
        .btn-eliminar:hover { background: #fadbd8; }

        
        .sin-noticias {
            text-align: center;
            color: #7fa8cc;
            padding: 60px 0;
            width: 100%;
        }
        .sin-noticias h3 { font-size: 1.1rem; }

        @media (max-width: 768px) {
            .top-bar { flex-direction: column; gap: 10px; }
            .tarjeta { width: 100%; }
        }
    </style>
</head>
<body>


<div class="top-bar">
    <div class="top-bar-logo">
        <img src="<%=request.getContextPath()%>/imagenes/logo_canal.jpg" alt="Logo Canal 8">
        <span>Canal 8 Los Sauces TV</span>
    </div>
    <div class="top-bar-usuario">
        <span>Bienvenido, <strong><%=usuario.getNombreCompleto()%></strong></span>
    </div>
</div>


<div class="nav-btns">
    <a href="<%=request.getContextPath()%>/noticia" class="btn-crear">
        &#43; Nueva Noticia
    </a>
    <a href="<%=request.getContextPath()%>/noticias" class="btn-sitio">
        &#127760; Ver Sitio Web
    </a>
    <a href="<%=request.getContextPath()%>/mensajes" class="btn-listar">
    &#128222; Mensajes
	</a>
    <a href="<%=request.getContextPath()%>/logout" class="btn-salir">
        &#128274; Cerrar Sesión
    </a>
</div>


<div class="contenedor">
    <div class="seccion-titulo">
        &#128240; Gestión de Noticias
        <% if (noticias != null) { %>
            <span><%=noticias.size()%> noticias</span>
        <% } %>
    </div>

    <div class="tarjetas">
        <%
            if (noticias == null || noticias.isEmpty()) {
        %>
            <div class="sin-noticias">
                <h3>&#128240; No hay noticias registradas aún.</h3>
            </div>
        <%
            } else {
                for (int i = 0; i < noticias.size(); i++) {
                    String[] n = (String[]) noticias.get(i);
                    String estadoClass = "Publicada".equals(n[4]) ? "estado-publicada" : "estado-borrador";
        %>
            <div class="tarjeta">
                <div class="tarjeta-banner"></div>
                <div class="tarjeta-body">
                    <div class="tarjeta-meta">
                        <span class="tarjeta-categoria">
                            <%=n[5] != null ? n[5] : "General"%>
                        </span>
                        <span class="<%=estadoClass%>"><%=n[4]%></span>
                    </div>
                    <h3><%=n[1]%></h3>
                    <div class="resumen">
                        <%=n[2].length() > 120 ? n[2].substring(0, 120) + "..." : n[2]%>
                    </div>
                    <div class="fecha">&#128197; <%=n[3]%></div>
                    <div class="acciones">
                        <a href="verNoticia.jsp?id=<%=n[0]%>" class="btn-ver">Ver</a>
                        <a href="<%=request.getContextPath()%>/editarNoticia?id=<%=n[0]%>"
                           class="btn-editar">Editar</a>
                        <a href="<%=request.getContextPath()%>/listarNoticias?accion=eliminar&id=<%=n[0]%>"
                           class="btn-eliminar"
                           onclick="return confirm('¿Seguro que deseas eliminar esta noticia?')">
                           Eliminar
                        </a>
                    </div>
                </div>
            </div>
        <%
                }
            }
        %>
    </div>
</div>

</body>
</html>