package Model;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class EditarNoticiaServlet extends HttpServlet {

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

        // Obtener noticia por ID
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect(request.getContextPath() + "/listarNoticias");
            return;
        }

        int idNoticia = Integer.parseInt(idStr);
        String[] noticia = noticiaDAO.obtenerNoticiaPorId(idNoticia);
        List<?> categorias = noticiaDAO.obtenerCategorias();

        request.setAttribute("noticia", noticia);
        request.setAttribute("categorias", categorias);
        request.getRequestDispatcher("EditarNoticia.jsp").forward(request, response);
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

        String idStr     = request.getParameter("id_noticia");
        String titulo    = request.getParameter("titulo");
        String contenido = request.getParameter("contenido");
        String estado    = request.getParameter("estado");
        String idCatStr  = request.getParameter("id_categoria");

        int idNoticia   = Integer.parseInt(idStr);
        int idCategoria = Integer.parseInt(idCatStr);

        boolean ok = noticiaDAO.actualizarNoticia(idNoticia, titulo, contenido, estado, idCategoria);

        if (ok) {
            response.sendRedirect(request.getContextPath() + "/listarNoticias");
        } else {
            request.setAttribute("error", "Error al actualizar la noticia.");
            String[] noticia = noticiaDAO.obtenerNoticiaPorId(idNoticia);
            List<?> categorias = noticiaDAO.obtenerCategorias();
            request.setAttribute("noticia", noticia);
            request.setAttribute("categorias", categorias);
            request.getRequestDispatcher("EditarNoticia.jsp").forward(request, response);
        }
    }
}
