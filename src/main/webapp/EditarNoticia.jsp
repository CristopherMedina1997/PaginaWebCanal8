<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Usuario" %>
<%@ page import="java.util.List" %>
<%
    HttpSession s = request.getSession(false);
    if (s == null || s.getAttribute("usuario") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Usuario usuario    = (Usuario) s.getAttribute("usuario");
    String[] noticia   = (String[]) request.getAttribute("noticia");
    List<?> categorias = (List<?>) request.getAttribute("categorias");
    String error       = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Noticia - Canal 8</title>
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
            max-width: 750px;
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
            max-width: 750px;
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
        .btn-listar  { background: rgba(255,255,255,0.1); color: #7fa8cc; }
        .btn-listar:hover { background: rgba(255,255,255,0.2); color: white; }
        .btn-sitio   { background: rgba(255,255,255,0.1); color: #7fa8cc; }
        .btn-sitio:hover { background: rgba(255,255,255,0.2); color: white; }
        .btn-salir   { background: rgba(231,76,60,0.2); color: #e74c3c; margin-left: auto; }
        .btn-salir:hover { background: rgba(231,76,60,0.35); }

        
        .form-card {
            background: white;
            border-radius: 12px;
            padding: 35px 30px;
            max-width: 750px;
            margin: 0 auto;
            box-shadow: 0 10px 40px rgba(0,0,0,0.3);
        }
        .form-card h2 {
            font-size: 1.3rem;
            color: #1a3a5c;
            font-weight: 700;
            padding-bottom: 15px;
            border-bottom: 3px solid #1a3a5c;
            margin-bottom: 25px;
        }

        
        .alert {
            padding: 12px 16px;
            border-radius: 6px;
            font-size: 14px;
            margin-bottom: 20px;
            border-left: 4px solid;
        }
        .alert-error { background: #fdecea; border-color: #e74c3c; color: #c0392b; }

        
        .form-group { margin-bottom: 20px; }
        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            color: #555;
            margin-bottom: 7px;
        }
        .form-group input[type="text"],
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 11px 14px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            color: #333;
            font-family: Arial, sans-serif;
            outline: none;
            transition: border-color 0.2s, box-shadow 0.2s;
        }
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #1a3a5c;
            box-shadow: 0 0 0 3px rgba(26,58,92,0.1);
        }
        .form-group textarea {
            resize: vertical;
            min-height: 180px;
            line-height: 1.6;
        }

        
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        
        .char-count {
            font-size: 12px;
            color: #999;
            text-align: right;
            margin-top: 4px;
        }
        .char-count.warning { color: #e67e22; }
        .char-count.danger  { color: #e74c3c; }

        
        .form-actions {
            display: flex;
            gap: 12px;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #f0f0f0;
        }
        .btn-actualizar {
            flex: 1;
            padding: 12px;
            background: #1a3a5c;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s, transform 0.1s;
        }
        .btn-actualizar:hover  { background: #122840; }
        .btn-actualizar:active { transform: scale(0.98); }
        .btn-cancelar {
            padding: 12px 24px;
            background: #f0f0f0;
            color: #555;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: flex;
            align-items: center;
            transition: background 0.2s;
        }
        .btn-cancelar:hover { background: #e0e0e0; }

        @media (max-width: 600px) {
            .form-row { grid-template-columns: 1fr; }
            .top-bar { flex-direction: column; gap: 10px; }
            .form-card { padding: 20px 15px; }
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
    <a href="<%=request.getContextPath()%>/listarNoticias" class="btn-listar">
        &#128240; Ver Noticias
    </a>
    <a href="<%=request.getContextPath()%>/noticias" class="btn-sitio">
        &#127760; Ver Sitio Web
    </a>
    <a href="<%=request.getContextPath()%>/logout" class="btn-salir">
        &#128274; Cerrar Sesión
    </a>
</div>


<div class="form-card">
    <h2>&#9998; Editar Noticia</h2>

    <% if (error != null) { %>
        <div class="alert alert-error">&#9888; <%=error%></div>
    <% } %>

    <% if (noticia != null) { %>
    <form action="<%=request.getContextPath()%>/editarNoticia" method="post">

        <input type="hidden" name="id_noticia" value="<%=noticia[0]%>">

        <div class="form-group">
            <label for="titulo">Título de la noticia</label>
            <input type="text"
                   id="titulo"
                   name="titulo"
                   value="<%=noticia[1]%>"
                   maxlength="200"
                   required>
        </div>

        <div class="form-group">
            <label for="contenido">Contenido</label>
            <textarea id="contenido"
                      name="contenido"
                      maxlength="2000"
                      required
                      oninput="contarCaracteres()"><%=noticia[2]%></textarea>
            <div class="char-count" id="charCount">
                <%=noticia[2].length()%> / 2000 caracteres
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="id_categoria">Categoría</label>
                <select id="id_categoria" name="id_categoria" required>
                    <%
                        if (categorias != null) {
                            for (int i = 0; i < categorias.size(); i++) {
                                String[] cat = (String[]) categorias.get(i);
                                String selected = cat[0].equals(noticia[5]) ? "selected" : "";
                    %>
                        <option value="<%=cat[0]%>" <%=selected%>><%=cat[1]%></option>
                    <%      }
                        }
                    %>
                </select>
            </div>

            <div class="form-group">
                <label for="estado">Estado</label>
                <select id="estado" name="estado">
                    <option value="Borrador"  <%="Borrador".equals(noticia[4])  ? "selected" : ""%>>Borrador</option>
                    <option value="Publicada" <%="Publicada".equals(noticia[4]) ? "selected" : ""%>>Publicada</option>
                </select>
            </div>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn-actualizar">
                &#10003; Actualizar Noticia
            </button>
            <a href="<%=request.getContextPath()%>/listarNoticias" class="btn-cancelar">
                Cancelar
            </a>
        </div>

    </form>
    <% } %>
</div>

<script>
    function contarCaracteres() {
        const textarea = document.getElementById('contenido');
        const contador = document.getElementById('charCount');
        const largo    = textarea.value.length;
        contador.textContent = largo + ' / 2000 caracteres';
        contador.className = 'char-count';
        if (largo > 1800) contador.className = 'char-count danger';
        else if (largo > 1500) contador.className = 'char-count warning';
    }
</script>

</body>
</html>