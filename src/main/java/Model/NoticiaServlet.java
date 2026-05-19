package Model;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class NoticiaServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final NoticiaDAO noticiaDAO = new NoticiaDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Verificar sesión
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // Cargar categorias para el formulario
        List<String[]> categorias = noticiaDAO.obtenerCategorias();
        request.setAttribute("categorias", categorias);
        request.getRequestDispatcher("CrearNoticias.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Verificar sesión
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String titulo      = request.getParameter("titulo");
        String contenido   = request.getParameter("contenido");
        String estado      = request.getParameter("estado");
        String idCatStr    = request.getParameter("id_categoria");

        // Validar campos
        if (titulo == null || titulo.isBlank()
                || contenido == null || contenido.isBlank()) {
            request.setAttribute("error", "Titulo y contenido son obligatorios.");
            List<String[]> categorias = noticiaDAO.obtenerCategorias();
            request.setAttribute("categorias", categorias);
            request.getRequestDispatcher("CrearNoticias.jsp").forward(request, response);
            return;
        }

        // Obtener usuario de la sesión
        Usuario usuario = (Usuario) session.getAttribute("usuario");
        int idUsuario    = usuario.getId();
        int idCategoria  = Integer.parseInt(idCatStr);

        boolean ok = noticiaDAO.guardarNoticia(titulo, contenido, estado, idUsuario, idCategoria);

        if (ok) {
            request.setAttribute("exito", "Noticia guardada correctamente.");
        } else {
            request.setAttribute("error", "Error al guardar la noticia.");
        }

        List<String[]> categorias = noticiaDAO.obtenerCategorias();
        request.setAttribute("categorias", categorias);
        request.getRequestDispatcher("CrearNoticias.jsp").forward(request, response);
    }
}