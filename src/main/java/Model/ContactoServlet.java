package Model;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ContactoServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final ContactoDAO contactoDAO = new ContactoDAO();

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String nombre  = request.getParameter("nombre");
        String email   = request.getParameter("email");
        String mensaje = request.getParameter("mensaje");

     
        if (nombre == null || nombre.isBlank()
                || email == null || email.isBlank()
                || mensaje == null || mensaje.isBlank()) {
            response.sendRedirect(
                request.getContextPath() + "/noticias?contacto=error");
            return;
        }

        boolean ok = contactoDAO.guardarContacto(nombre, email, mensaje);

        if (ok) {
            response.sendRedirect(
                request.getContextPath() + "/noticias?contacto=exito");
        } else {
            response.sendRedirect(
                request.getContextPath() + "/noticias?contacto=error");
        }
    }
}