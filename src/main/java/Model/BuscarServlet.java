package Model;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class BuscarServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String keyword   = request.getParameter("keyword");
        String categoria = request.getParameter("categoria");
        String fecha     = request.getParameter("fecha");

        StringBuilder url = new StringBuilder(
            request.getContextPath() + "/noticias?");

        if (keyword != null && !keyword.isBlank())
            url.append("keyword=").append(keyword).append("&");
        if (categoria != null && !categoria.isBlank())
            url.append("categoria=").append(categoria).append("&");
        if (fecha != null && !fecha.isBlank())
            url.append("fecha=").append(fecha);

        response.sendRedirect(url.toString());
    }
}