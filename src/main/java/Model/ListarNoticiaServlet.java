package Model;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class ListarNoticiaServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final NoticiaDAO noticiaDAO = new NoticiaDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

      
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        
        String accion  = request.getParameter("accion");
        String idStr   = request.getParameter("id");

        if ("eliminar".equals(accion) && idStr != null) {
            int idNoticia = Integer.parseInt(idStr);
            noticiaDAO.eliminarNoticia(idNoticia);
            response.sendRedirect(request.getContextPath() + "/listarNoticias");
            return;
        }

    
        List<?> noticias = noticiaDAO.listarNoticias();
        request.setAttribute("noticias", noticias);
        request.getRequestDispatcher("ListarNoticias.jsp").forward(request, response);
    }
}