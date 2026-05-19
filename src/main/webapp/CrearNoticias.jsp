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
    String error       = (String) request.getAttribute("error");
    String exito       = (String) request.getAttribute("exito");
    List<?> categorias = (List<?>) request.getAttribute("categorias");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Crear Noticia - Canal 8</title>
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
            margin-bottom: 30px;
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
        .top-bar-usuario {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .top-bar-usuario span {
            color: #7fa8cc;
            font-size: 13px;
        }
        .top-bar-usuario strong { color: white; }

        
        .nav-btns {
            display: flex;
            gap: 10px;
            max-width: 750px;
            margin: 0 auto 25px auto;
        }
        .nav-btns a {
            padding: 8px 16px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            transition: background 0.2s;
        }
        .btn-noticias {
            background: #1a3a5c;
            color: white;
        }
        .btn-noticias:hover { background: #122840; }
        .btn-listar {
            background: rgba(255,255,255,0.1);
            color: #7fa8cc;
        }
        .btn-listar:hover { background: rgba(255,255,255,0.2); color: white; }
        .btn-salir {
            background: rgba(231,76,60,0.2);
            color: #e74c3c;
            margin-left: auto;
        }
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
            margin-bottom: 5px;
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
        .alert-error  { background: #fdecea; border-color: #e74c3c; color: #c0392b; }
        .alert-exito  { background: #e8f5e9; border-color: #27ae60; color: #1e8449; }

     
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
        .form-group textarea { resize: vertical; min-height: 180px; line-height: 1.6; }

        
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

        /* Botones formulario */
        .form-actions {
            display: flex;
            gap: 12px;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #f0f0f0;
        }
        .btn-guardar {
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
        .btn-guardar:hover  { background: #122840; }
        .btn-guardar:active { transform: scale(0.98); }
        .btn-limpiar {
            padding: 12px 24px;
            background: #f0f0f0;
            color: #555;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }
        .btn-limpiar:hover { background: #e0e0e0; }

        @media (max-width: 600px) {
            .form-row { grid-template-columns: 1fr; }
            .top-bar { flex-direction: column; gap: 10px; text-align: center; }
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
    <a href="<%=request.getContextPath()%>/noticia" class="nav-btns btn-noticias">
        &#43; Nueva Noticia
    </a>
    <a href="<%=request.getContextPath()%>/listarNoticias" class="nav-btns btn-listar">
        &#128240; Ver Noticias
    </a>
    <a href="<%=request.getContextPath()%>/noticias" class="nav-btns btn-listar">
        &#127760; Sitio Web
    </a>
    <a href="<%=request.getContextPath()%>/mensajes" class="nav-btns btn-listar">
    &#128222; Mensajes
	</a>
    <a href="<%=request.getContextPath()%>/logout" class="nav-btns btn-salir">
        &#128274; Cerrar Sesión
    </a>
</div>


<div class="form-card">
    <h2>&#128221; Crear Nueva Noticia</h2>

    <% if (error != null) { %>
        <div class="alert alert-error">&#9888; <%=error%></div>
    <% } %>

    <% if (exito != null) { %>
        <div class="alert alert-exito">&#10003; <%=exito%></div>
    <% } %>

    <form action="<%=request.getContextPath()%>/noticia" method="post">

        <div class="form-group">
            <label for="titulo">Título de la noticia</label>
            <input type="text"
                   id="titulo"
                   name="titulo"
                   placeholder="Escribe el título aquí..."
                   maxlength="200"
                   required>
        </div>

        <div class="form-group">
            <label for="contenido">Contenido</label>
            <textarea id="contenido"
                      name="contenido"
                      placeholder="Escribe el contenido de la noticia..."
                      maxlength="2000"
                      required
                      oninput="contarCaracteres()"></textarea>
            <div class="char-count" id="charCount">0 / 2000 caracteres</div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="id_categoria">Categoría</label>
                <select id="id_categoria" name="id_categoria" required>
                    <option value="">-- Selecciona --</option>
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

            <div class="form-group">
                <label for="estado">Estado</label>
                <select id="estado" name="estado">
                    <option value="Borrador">Borrador</option>
                    <option value="Publicada">Publicada</option>
                </select>
            </div>
        </div>

        <div class="form-actions">
            <button type="submit" class="btn-guardar">Guardar Noticia</button>
            <button type="reset" class="btn-limpiar" onclick="resetContador()">Limpiar</button>
        </div>

    </form>
</div>

<script>
    function contarCaracteres() {
        const textarea  = document.getElementById('contenido');
        const contador  = document.getElementById('charCount');
        const largo     = textarea.value.length;
        const maximo    = 2000;
        contador.textContent = largo + ' / ' + maximo + ' caracteres';
        contador.className = 'char-count';
        if (largo > 1800) contador.className = 'char-count danger';
        else if (largo > 1500) contador.className = 'char-count warning';
    }

    function resetContador() {
        const contador = document.getElementById('charCount');
        contador.textContent = '0 / 2000 caracteres';
        contador.className = 'char-count';
    }
</script>

</body>
</html>