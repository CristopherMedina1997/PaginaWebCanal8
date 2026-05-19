package Model;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet {
	 private static final long serialVersionUID = 1L;
	    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

	    @Override
	    protected void doPost(HttpServletRequest request,
	                          HttpServletResponse response)
	            throws ServletException, IOException {

	        String email    = request.getParameter("txtCorreo");
	        String password = request.getParameter("txtContraseña");

	        if (email == null || email.isBlank()
	                || password == null || password.isBlank()) {
	            request.setAttribute("error", "Por favor completa todos los campos.");
	            request.getRequestDispatcher("login.jsp").forward(request, response);
	            return;
	        }

	        Usuario usuario = usuarioDAO.autenticar(email, password);

	        if (usuario != null) {
	            HttpSession session = request.getSession(true);
	            session.setAttribute("usuario", usuario);
	            session.setMaxInactiveInterval(30 * 60);
	            response.sendRedirect(request.getContextPath() + "/noticia");
	        } else {
	            request.setAttribute("error", "Correo o contraseña incorrectos.");
	            request.setAttribute("emailIngresado", email);
	            request.getRequestDispatcher("login.jsp").forward(request, response);
	        }
	    }

	    @Override
	    protected void doGet(HttpServletRequest request,
	                         HttpServletResponse response)
	            throws ServletException, IOException {
	        HttpSession session = request.getSession(false);
	        if (session != null && session.getAttribute("usuario") != null) {
	            response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
	        } else {
	            request.getRequestDispatcher("login.jsp").forward(request, response);
	        }
	    }
}
