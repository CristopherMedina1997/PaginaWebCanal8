<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%
    List<?> noticias    = (List<?>) request.getAttribute("noticias");
    List<?> categorias  = (List<?>) request.getAttribute("categorias");
    String  catActual   = request.getParameter("categoria");
    String  contactoMsg = request.getParameter("contacto");
    String  keyword     = (String) request.getAttribute("keyword");
    String  fecha       = (String) request.getAttribute("fecha");
    Boolean esBusqueda  = (Boolean) request.getAttribute("esBusqueda");
    if (catActual  == null) catActual  = "";
    if (keyword    == null) keyword    = "";
    if (fecha      == null) fecha      = "";
    if (esBusqueda == null) esBusqueda = false;
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Canal 8 Los Sauces TV - Noticias</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: Arial, sans-serif; background: #f5f5f5; color: #333; }

        .header-top {
            background: #1a3a5c;
            color: white;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
        }
        .logo { display: flex; align-items: center; gap: 15px; }
        .logo img { height: 60px; width: auto; border-radius: 6px; }
        .logo-texto h1 { font-size: 1.4rem; font-weight: 900; }
        .logo-texto p  { font-size: 0.75rem; opacity: 0.85; }
        .header-acceso { display: flex; align-items: center; gap: 10px; }
        .header-acceso a {
            color: white; text-decoration: none;
            background: rgba(255,255,255,0.2);
            padding: 8px 16px; border-radius: 4px;
            font-size: 14px; transition: background 0.2s;
        }
        .header-acceso a:hover { background: rgba(255,255,255,0.35); }

        .btn-lupa {
            color: white; background: rgba(255,255,255,0.2);
            padding: 8px 16px; border-radius: 4px; font-size: 14px;
            transition: background 0.2s; cursor: pointer;
            border: none; font-family: Arial, sans-serif;
        }
        .btn-lupa:hover  { background: rgba(255,255,255,0.35); }
        .btn-lupa.activo { background: rgba(255,255,255,0.4); }

        .buscador-overlay {
            background: #122840; padding: 0 40px;
            max-height: 0; overflow: hidden;
            transition: max-height 0.4s ease, padding 0.4s ease;
        }
        .buscador-overlay.abierto { max-height: 200px; padding: 20px 40px; }
        .buscador-form { display: flex; gap: 12px; flex-wrap: wrap; align-items: flex-end; }
        .buscador-group { display: flex; flex-direction: column; gap: 5px; flex: 1; min-width: 160px; }
        .buscador-group label {
            color: #7fa8cc; font-size: 11px; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.05em;
        }
        .buscador-group input,
        .buscador-group select {
            padding: 9px 12px; border: 1px solid rgba(255,255,255,0.2);
            border-radius: 6px; font-size: 13px;
            background: rgba(255,255,255,0.1); color: white;
            font-family: Arial, sans-serif; outline: none; transition: border-color 0.2s;
        }
        .buscador-group input::placeholder { color: rgba(255,255,255,0.4); }
        .buscador-group input:focus,
        .buscador-group select:focus { border-color: rgba(255,255,255,0.5); }
        .buscador-group select option { background: #1a3a5c; color: white; }
        .btn-buscar-submit {
            padding: 9px 20px; background: white; color: #1a3a5c;
            border: none; border-radius: 6px; font-size: 13px;
            font-weight: 700; cursor: pointer; font-family: Arial, sans-serif;
            transition: background 0.2s; height: 38px;
        }
        .btn-buscar-submit:hover { background: #e8f0f7; }
        .btn-buscar-limpiar {
            padding: 9px 14px; background: rgba(255,255,255,0.1); color: white;
            border: 1px solid rgba(255,255,255,0.2); border-radius: 6px;
            font-size: 13px; cursor: pointer; font-family: Arial, sans-serif;
            text-decoration: none; transition: background 0.2s; height: 38px;
            display: flex; align-items: center;
        }
        .btn-buscar-limpiar:hover { background: rgba(255,255,255,0.2); }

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
            color: #ccc; text-decoration: none; padding: 14px 18px;
            font-size: 14px; font-weight: 600; text-transform: uppercase;
            letter-spacing: 0.05em; white-space: nowrap;
            transition: background 0.2s, color 0.2s;
        }
        .nav-categorias a:hover { background: #1a3a5c; color: white; }
        .nav-categorias a.activo { background: #1a3a5c; color: white; }

        .contenedor { max-width: 1200px; margin: 30px auto; padding: 0 20px; }

        .seccion-titulo {
            font-size: 1.3rem; font-weight: 700; color: #333;
            margin-bottom: 20px; padding-bottom: 10px;
            border-bottom: 3px solid #1a3a5c;
            display: flex; align-items: center; gap: 10px;
        }
        .seccion-titulo span {
            background: #1a3a5c; color: white;
            padding: 3px 10px; border-radius: 4px; font-size: 13px;
        }
        .keyword-badge {
            background: #e8f0f7; color: #1a3a5c;
            padding: 3px 10px; border-radius: 4px;
            font-size: 13px; font-style: italic;
        }
        .btn-volver-busqueda {
            padding: 6px 14px; background: #1a3a5c; color: white;
            text-decoration: none; border-radius: 4px; font-size: 13px;
            font-weight: 600; transition: background 0.2s;
        }
        .btn-volver-busqueda:hover { background: #122840; }

        .tarjetas { display: flex; flex-wrap: wrap; gap: 24px; }
        .tarjeta {
            background: white; border-radius: 8px; width: 340px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.08); overflow: hidden;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .tarjeta:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 24px rgba(0,0,0,0.12);
        }
        .tarjeta-banner { background: #1a3a5c; height: 6px; }
        .tarjeta-body { padding: 20px; }
        .tarjeta-categoria {
            display: inline-block; background: #e8f0f7; color: #1a3a5c;
            padding: 3px 10px; border-radius: 12px; font-size: 12px;
            font-weight: 700; text-transform: uppercase; margin-bottom: 10px;
        }
        .tarjeta h3 { font-size: 1rem; color: #222; margin-bottom: 10px; line-height: 1.4; }
        .tarjeta .resumen { color: #666; font-size: 14px; line-height: 1.6; height: 72px; overflow: hidden; }
        .tarjeta-footer {
            display: flex; justify-content: space-between; align-items: center;
            margin-top: 15px; padding-top: 15px; border-top: 1px solid #f0f0f0;
        }
        .tarjeta .fecha { font-size: 12px; color: #999; }
        .btn-leer {
            padding: 7px 14px; background: #1a3a5c; color: white;
            text-decoration: none; border-radius: 4px; font-size: 13px;
            font-weight: 600; transition: background 0.2s;
        }
        .btn-leer:hover { background: #122840; }
        .sin-noticias { text-align: center; color: #999; padding: 60px 0; width: 100%; }

        .redes-sociales { background: #0d1f2d; padding: 50px 20px; margin-top: 50px; }
        .redes-contenedor { max-width: 1200px; margin: 0 auto; }
        .redes-titulo {
            color: white; font-size: 1.3rem; font-weight: 700;
            margin-bottom: 25px; padding-bottom: 12px;
            border-bottom: 3px solid #1a3a5c;
        }
        .redes-grid { display: flex; gap: 24px; flex-wrap: wrap; }
        .red-card {
            flex: 1; min-width: 300px; background: white;
            border-radius: 10px; overflow: hidden;
            box-shadow: 0 4px 20px rgba(0,0,0,0.3);
        }
        .red-header {
            padding: 14px 20px; display: flex;
            justify-content: space-between; align-items: center;
            color: white; font-weight: 700; font-size: 15px;
        }
        .red-facebook  { background: #1877f2; }
        .red-instagram { background: linear-gradient(45deg, #f09433, #e6683c, #dc2743, #cc2366, #bc1888); }
        .red-header a {
            color: white; text-decoration: none; font-size: 13px;
            background: rgba(255,255,255,0.2); padding: 4px 10px;
            border-radius: 4px; transition: background 0.2s;
        }
        .red-header a:hover { background: rgba(255,255,255,0.35); }
        .red-body { padding: 15px; min-height: 400px; }
        .instagram-body { display: flex; flex-direction: column; align-items: center; padding: 30px 20px; text-align: center; }
        .instagram-logo { font-size: 4rem; margin-bottom: 15px; }
        .instagram-nombre { font-size: 1.2rem; font-weight: 700; color: #333; margin-bottom: 8px; }
        .instagram-desc { color: #666; font-size: 14px; margin-bottom: 25px; line-height: 1.6; }
        .instagram-btn {
            display: inline-block; padding: 12px 24px;
            background: linear-gradient(45deg, #f09433, #e6683c, #dc2743, #cc2366, #bc1888);
            color: white; text-decoration: none; border-radius: 6px;
            font-weight: 700; font-size: 14px; transition: opacity 0.2s; margin-bottom: 20px;
        }
        .instagram-btn:hover { opacity: 0.9; }
        .instagram-stats { display: flex; gap: 20px; margin-top: 20px; }
        .instagram-stat { text-align: center; }
        .instagram-stat strong { display: block; font-size: 1.2rem; color: #1a3a5c; }
        .instagram-stat span { font-size: 12px; color: #999; }

        .contacto-seccion { background: #122840; padding: 50px 20px; }
        .contacto-contenedor { max-width: 700px; margin: 0 auto; }
        .contacto-titulo {
            color: white; font-size: 1.3rem; font-weight: 700;
            padding-bottom: 12px; border-bottom: 3px solid #1a3a5c; margin-bottom: 8px;
        }
        .contacto-subtitulo { color: #7fa8cc; font-size: 14px; margin-bottom: 25px; margin-top: 8px; }
        .contacto-card { background: white; border-radius: 12px; padding: 35px 30px; box-shadow: 0 10px 40px rgba(0,0,0,0.3); }
        .contacto-alert { padding: 12px 16px; border-radius: 6px; font-size: 14px; margin-bottom: 20px; border-left: 4px solid; }
        .contacto-alert-exito { background: #e8f5e9; border-color: #27ae60; color: #1e8449; }
        .contacto-alert-error { background: #fdecea; border-color: #e74c3c; color: #c0392b; }
        .contacto-form-group { margin-bottom: 18px; }
        .contacto-form-group label {
            display: block; font-size: 12px; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.05em; color: #555; margin-bottom: 7px;
        }
        .contacto-form-group input,
        .contacto-form-group textarea {
            width: 100%; padding: 11px 14px; border: 1px solid #ddd;
            border-radius: 6px; font-size: 14px; color: #333;
            font-family: Arial, sans-serif; outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
        }
        .contacto-form-group input:focus,
        .contacto-form-group textarea:focus {
            border-color: #1a3a5c; box-shadow: 0 0 0 3px rgba(26,58,92,0.1);
        }
        .contacto-form-group textarea { resize: vertical; min-height: 130px; line-height: 1.6; }
        .contacto-char-count { font-size: 12px; color: #999; text-align: right; margin-top: 4px; }
        .contacto-char-count.warning { color: #e67e22; }
        .contacto-char-count.danger  { color: #e74c3c; }
        .btn-contacto {
            width: 100%; padding: 12px; background: #1a3a5c; color: white;
            border: none; border-radius: 6px; font-size: 15px; font-weight: 700;
            cursor: pointer; transition: background 0.2s, transform 0.1s; font-family: Arial, sans-serif;
        }
        .btn-contacto:hover  { background: #122840; }
        .btn-contacto:active { transform: scale(0.98); }

        .footer {
            background: #0d1f2d; color: #aaa; text-align: center;
            padding: 30px 20px; font-size: 14px; border-top: 1px solid #1a3a5c;
        }
        .footer strong { color: white; }
        .footer p { margin-top: 6px; font-size: 12px; }
        .footer-redes { display: flex; justify-content: center; gap: 15px; margin-bottom: 15px; }
        .footer-redes a { color: #7fa8cc; text-decoration: none; font-size: 13px; transition: color 0.2s; }
        .footer-redes a:hover { color: white; }

        @media (max-width: 768px) {
            .header-top { padding: 15px 20px; flex-direction: column; gap: 10px; }
            .barra-fecha { padding: 6px 20px; }
            .buscador-overlay.abierto { padding: 15px 20px; }
            .nav-categorias { padding: 0 10px; }
            .tarjeta { width: 100%; }
            .redes-grid { flex-direction: column; }
            .red-card { min-width: 100%; }
            .contacto-card { padding: 20px 15px; }
            .buscador-form { flex-direction: column; }
            .buscador-group { min-width: 100%; }
        }
    </style>
</head>
<body>


<div class="header-top">
    <div class="logo">
        <img src="<%=request.getContextPath()%>/imagenes/logo_canal.jpg" alt="Logo Canal 8">
        <div class="logo-texto">
            <h1>Canal 8 Los Sauces TV</h1>
            <p>Tu canal de noticias local</p>
        </div>
    </div>
    <div class="header-acceso">
        <button class="btn-lupa" onclick="toggleBuscador()" id="btnLupa">
            &#128269; Buscar
        </button>
        <a href="<%=request.getContextPath()%>/login.jsp">&#128274; Acceso Admin</a>
    </div>
</div>


<div class="buscador-overlay" id="buscadorOverlay">
    <form action="<%=request.getContextPath()%>/buscar" method="get" class="buscador-form">

        <div class="buscador-group">
            <label>Palabra clave</label>
            <input type="text" name="keyword"
                   placeholder="Buscar por titulo o contenido..."
                   value="<%=keyword%>">
        </div>

        <div class="buscador-group">
            <label>Categoria</label>
            <select name="categoria">
                <option value="">Todas las categorias</option>
                <%
                    if (categorias != null) {
                        for (int i = 0; i < categorias.size(); i++) {
                            String[] cat = (String[]) categorias.get(i);
                %>
                    <option value="<%=cat[0]%>"><%=cat[1]%></option>
                <%      }
                    }
                %>
            </select>
        </div>

        <div class="buscador-group">
            <label>Fecha</label>
            <input type="date" name="fecha" value="<%=fecha%>">
        </div>

        <button type="submit" class="btn-buscar-submit">
            &#128269; Buscar
        </button>

        <a href="<%=request.getContextPath()%>/noticias" class="btn-buscar-limpiar">
            &#10005; Limpiar
        </a>

    </form>
</div>


<div class="barra-fecha">
    <span>&#128205; Los Sauces, Chile</span>
    <span id="fechaHoy"></span>
</div>


<nav class="nav-categorias">
    <%
        String claseActivo = catActual.isEmpty() ? "activo" : "";
    %>
    <a href="<%=request.getContextPath()%>/noticias" class="<%=claseActivo%>">Todas</a>
    <%
        if (categorias != null) {
            for (int i = 0; i < categorias.size(); i++) {
                String[] cat = (String[]) categorias.get(i);
                String activo = cat[0].equals(catActual) ? "activo" : "";
    %>
        <a href="<%=request.getContextPath()%>/noticias?categoria=<%=cat[0]%>"
           class="<%=activo%>"><%=cat[1]%></a>
    <%      }
        }
    %>
</nav>


<div class="contenedor">
    <div class="seccion-titulo">
        <% if (esBusqueda) { %>
            &#128269; Resultados de busqueda
            <% if (!keyword.isEmpty()) { %>
                <span class="keyword-badge">"<%=keyword%>"</span>
            <% } %>
            <% if (noticias != null) { %>
                <span><%=noticias.size()%> encontradas</span>
            <% } %>
            <a href="<%=request.getContextPath()%>/noticias" class="btn-volver-busqueda">
                &#10005; Limpiar busqueda
            </a>
        <% } else { %>
            Ultimas Noticias
            <% if (noticias != null) { %>
                <span><%=noticias.size()%> noticias</span>
            <% } %>
        <% } %>
    </div>

    <div class="tarjetas">
        <%
            if (noticias == null || noticias.isEmpty()) {
        %>
            <div class="sin-noticias">
                <% if (esBusqueda) { %>
                    <h3>&#128269; No se encontraron noticias con esos criterios.</h3>
                <% } else { %>
                    <h3>&#128240; No hay noticias publicadas aun.</h3>
                <% } %>
            </div>
        <%
            } else {
                for (int i = 0; i < noticias.size(); i++) {
                    String[] n = (String[]) noticias.get(i);
        %>
            <div class="tarjeta">
                <div class="tarjeta-banner"></div>
                <div class="tarjeta-body">
                    <span class="tarjeta-categoria">
                        <%=n[4] != null ? n[4] : "General"%>
                    </span>
                    <h3><%=n[1]%></h3>
                    <div class="resumen">
                        <%=n[2].length() > 130 ? n[2].substring(0, 130) + "..." : n[2]%>
                    </div>
                    <div class="tarjeta-footer">
                        <span class="fecha">&#128197; <%=n[3]%></span>
                        <a href="<%=request.getContextPath()%>/noticias?id=<%=n[0]%>"
                           class="btn-leer">Leer mas</a>
                    </div>
                </div>
            </div>
        <%
                }
            }
        %>
    </div>
</div>


<div class="redes-sociales">
    <div class="redes-contenedor">
        <h2 class="redes-titulo">&#127760; Siguenos en Redes Sociales</h2>
        <div class="redes-grid">

            
            <div class="red-card">
                <div class="red-header red-facebook">
                    <span>&#128081; Facebook</span>
                    <a href="https://www.facebook.com/LosSaucesTV" target="_blank">Ver pagina</a>
                </div>
                <div class="red-body">
                    <div id="fb-root"></div>
                    <script async defer
                        src="https://connect.facebook.net/es_LA/sdk.js#xfbml=1&version=v18.0&appId=1647315716533887">
                    </script>
                    <div class="fb-page"
                         data-href="https://www.facebook.com/LosSaucesTV"
                         data-tabs="timeline,events"
                         data-width="500"
                         data-height="600"
                         data-small-header="false"
                         data-adapt-container-width="true"
                         data-hide-cover="false"
                         data-show-facepile="true">
                    </div>
                </div>
            </div>

            
            <div class="red-card">
                <div class="red-header red-instagram">
                    <span>&#128247; Instagram</span>
                    <a href="https://www.instagram.com/canal8_noticias/" target="_blank">Ver perfil</a>
                </div>
                <div class="red-body instagram-body">
                    <div class="instagram-logo">&#128247;</div>
                    <div class="instagram-nombre">@canal8_noticias</div>
                    <div class="instagram-desc">
                        Siguenos en Instagram para ver nuestras fotos,
                        videos y contenido exclusivo del canal.
                    </div>
                    <a href="https://www.instagram.com/canal8_noticias/"
                       target="_blank" class="instagram-btn">
                        &#128247; Seguir en Instagram
                    </a>
                    <div class="instagram-stats">
                        <div class="instagram-stat">
                            <strong>&#128247;</strong>
                            <span>Fotos y videos</span>
                        </div>
                        <div class="instagram-stat">
                            <strong>&#128640;</strong>
                            <span>Contenido exclusivo</span>
                        </div>
                        <div class="instagram-stat">
                            <strong>&#128226;</strong>
                            <span>Noticias al dia</span>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>


<div class="contacto-seccion">
    <div class="contacto-contenedor">
        <h2 class="contacto-titulo">&#128222; Contactanos</h2>
        <p class="contacto-subtitulo">
            Envianos tu mensaje y te responderemos a la brevedad.
        </p>

        <div class="contacto-card">

            <% if ("exito".equals(contactoMsg)) { %>
                <div class="contacto-alert contacto-alert-exito">
                    &#10003; Mensaje enviado correctamente. Te responderemos pronto.
                </div>
            <% } %>

            <% if ("error".equals(contactoMsg)) { %>
                <div class="contacto-alert contacto-alert-error">
                    &#9888; Ocurrio un error. Por favor intenta de nuevo.
                </div>
            <% } %>

            <form action="<%=request.getContextPath()%>/contacto" method="post">

                <div class="contacto-form-group">
                    <label for="nombre">Nombre completo</label>
                    <input type="text" id="nombre" name="nombre"
                           placeholder="Tu nombre" maxlength="100" required>
                </div>

                <div class="contacto-form-group">
                    <label for="email">Correo electronico</label>
                    <input type="email" id="email" name="email"
                           placeholder="tu@correo.com" maxlength="150" required>
                </div>

                <div class="contacto-form-group">
                    <label for="mensaje">Mensaje</label>
                    <textarea id="mensaje" name="mensaje"
                              placeholder="Escribe tu mensaje aqui..."
                              maxlength="1000" required
                              oninput="contarMensaje()"></textarea>
                    <div class="contacto-char-count" id="mensajeCount">
                        0 / 1000 caracteres
                    </div>
                </div>

                <button type="submit" class="btn-contacto">
                    &#128228; Enviar Mensaje
                </button>

            </form>
        </div>
    </div>
</div>


<div class="footer">
    <div class="footer-redes">
        <a href="https://www.facebook.com/LosSaucesTV" target="_blank">
            &#128081; Facebook
        </a>
        <a href="https://www.instagram.com/canal8_noticias/" target="_blank">
            &#128247; Instagram
        </a>
    </div>
    <strong>Canal 8 Los Sauces TV</strong>
    <p>&copy; 2026 Todos los derechos reservados &middot; Los Sauces, Chile</p>
</div>

<script>
    const fecha = new Date();
    const opciones = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
    document.getElementById('fechaHoy').textContent =
        fecha.toLocaleDateString('es-CL', opciones);

    function contarMensaje() {
        const textarea = document.getElementById('mensaje');
        const contador = document.getElementById('mensajeCount');
        const largo    = textarea.value.length;
        contador.textContent = largo + ' / 1000 caracteres';
        contador.className = 'contacto-char-count';
        if (largo > 900) contador.className = 'contacto-char-count danger';
        else if (largo > 700) contador.className = 'contacto-char-count warning';
    }

    function toggleBuscador() {
        const overlay = document.getElementById('buscadorOverlay');
        const btn     = document.getElementById('btnLupa');
        overlay.classList.toggle('abierto');
        btn.classList.toggle('activo');
    }

    // Abrir buscador automaticamente si hay busqueda activa
    <% if (esBusqueda) { %>
        document.getElementById('buscadorOverlay').classList.add('abierto');
        document.getElementById('btnLupa').classList.add('activo');
    <% } %>
</script>

</body>
</html>