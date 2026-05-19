<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="Model.Usuario" %>
<%@ page import="Model.NoticiaDAO" %>
<%
    HttpSession s = request.getSession(false);
    if (s == null || s.getAttribute("usuario") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String idStr = request.getParameter("id");
    String[] noticia = null;

    if (idStr != null) {
        NoticiaDAO dao = new NoticiaDAO();
        noticia = dao.obtenerNoticiaPorId(Integer.parseInt(idStr));
    }

    if (noticia == null) {
        response.sendRedirect(request.getContextPath() + "/listarNoticias");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title><%= noticia[1] %></title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: #f4f4f4; }
        .contenedor { max-width: 800px; margin: 0 auto; background: white;
                      padding: 30px; border-radius: 8px;
                      box-shadow: 0 2px 8px rgba(0,0,0,0.1); }
        h1 { color: #333; }
        .meta { color: #999; font-size: 14px; margin-bottom: 20px; }
        .contenido { line-height: 1.8; color: #444; font-size: 16px; }
        .categoria { display: inline-block; padding: 3px 8px;
                     background: #e0e0e0; border-radius: 12px; font-size: 13px; }
        .estado-publicada { display: inline-block; padding: 3px 8px;
                            background: #d4edda; color: #155724;
                            border-radius: 12px; font-size: 13px; }
        .estado-borrador { display: inline-block; padding: 3px 8px;
                           background: #fff3cd; color: #856404;
                           border-radius: 12px; font-size: 13px; }
        .acciones { margin-top: 30px; display: flex; gap: 10px; }
        .btn { padding: 8px 16px; text-decoration: none;
               border-radius: 4px; font-size: 14px; }
        .btn-volver  { background: #333; color: white; }
        .btn-editar  { background: #ffc107; color: #333; }
    </style>
</head>
<body>

<div class="contenedor">
    <span class="categoria"><%= noticia[6] != null ? noticia[6] : "Sin categoría" %></span>
    <span class="<%= "Publicada".equals(noticia[4]) ? "estado-publicada" : "estado-borrador" %>">
        <%= noticia[4] %>
    </span>

    <h1><%= noticia[1] %></h1>

    <div class="meta">
        📅 <%= noticia[3] %>
    </div>

    <div class="contenido">
        <%= noticia[2] %>
    </div>

    <div class="acciones">
        <a href="<%= request.getContextPath() %>/listarNoticias" class="btn btn-volver">
            ← Volver
        </a>
        <a href="<%= request.getContextPath() %>/editarNoticia?id=<%= noticia[0] %>" 
           class="btn btn-editar">
            Editar
        </a>
    </div>
</div>

</body>
</html>