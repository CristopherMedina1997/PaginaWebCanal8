package Model;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class NoticiaPublicaServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final NoticiaDAO noticiaDAO = new NoticiaDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String idStr       = request.getParameter("id");
        String categoriaId = request.getParameter("categoria");
        String keyword     = request.getParameter("keyword");
        String fecha       = request.getParameter("fecha");

        
        if (idStr != null) {
            int idNoticia      = Integer.parseInt(idStr);
            String[] noticia   = noticiaDAO.obtenerNoticiaPorId(idNoticia);
            List<?> categorias = noticiaDAO.obtenerCategorias();
            request.setAttribute("noticia",    noticia);
            request.setAttribute("categorias", categorias);
            request.getRequestDispatcher("DetalleNoticia.jsp").forward(request, response);
            return;
        }

        
        List<?> noticias;
        if ((keyword != null && !keyword.isBlank())
                || (fecha != null && !fecha.isBlank())) {
            noticias = noticiaDAO.buscarNoticias(keyword, categoriaId, fecha);
            request.setAttribute("esBusqueda", true);
            request.setAttribute("keyword",    keyword);
            request.setAttribute("fecha",      fecha);
        } else if (categoriaId != null && !categoriaId.isBlank()) {
            noticias = noticiaDAO.listarNoticiasPorCategoria(
                Integer.parseInt(categoriaId));
        } else {
            noticias = noticiaDAO.listarNoticiasPublicas();
        }

        List<?> categorias = noticiaDAO.obtenerCategorias();
        request.setAttribute("noticias",   noticias);
        request.setAttribute("categorias", categorias);
        request.getRequestDispatcher("Noticias.jsp").forward(request, response);
    }
}