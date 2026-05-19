package Model;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


public class MensajesServlet extends HttpServlet {
	
	 private static final long serialVersionUID = 1L;
	    private final ContactoDAO contactoDAO = new ContactoDAO();

	    @Override
	    protected void doGet(HttpServletRequest request,
	                         HttpServletResponse response)
	            throws ServletException, IOException {

	      
	        HttpSession session = request.getSession(false);
	        if (session == null || session.getAttribute("usuario") == null) {
	            response.sendRedirect(request.getContextPath() + "/login.jsp");
	            return;
	        }

	        String accion = request.getParameter("accion");
	        String idStr  = request.getParameter("id");

	        
	        if ("leido".equals(accion) && idStr != null) {
	            contactoDAO.marcarLeido(Integer.parseInt(idStr));
	            response.sendRedirect(request.getContextPath() + "/mensajes");
	            return;
	        }

	        
	        if ("eliminar".equals(accion) && idStr != null) {
	            contactoDAO.eliminarMensaje(Integer.parseInt(idStr));
	            response.sendRedirect(request.getContextPath() + "/mensajes");
	            return;
	        }

	        
	        List<?> mensajes = contactoDAO.listarMensajes();
	        request.setAttribute("mensajes", mensajes);
	        request.getRequestDispatcher("Mensajes.jsp").forward(request, response);
	    }

}
