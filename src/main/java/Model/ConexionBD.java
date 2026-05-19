package Model;



import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Connection;

/**
 * Servlet implementation class loginServlet
 */
@WebServlet("/loginServlet")
public class ConexionBD extends HttpServlet {
	
	private static final long serialVersionUID = 1L;
	
	private static final String URL      = "jdbc:mysql://localhost:3306/bd_canal8";
	private static final String USUARIO  = "root";
	private static final String PASSWORD = "1997";

	    public static Connection getConexion() {
	        Connection con = null;
	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");
	            con = DriverManager.getConnection(URL, USUARIO, PASSWORD);
	            System.out.println("Conexion OK");
	        } catch (ClassNotFoundException e) {
	            System.out.println("Error >> Driver no instalado");
	        } catch (SQLException e) {
	            System.out.println("Error >> Conexion fallida: " + e.getMessage());
	        }
	        return con;
	    }

	    public static void cerrarConexion(Connection conn) {
	        if (conn != null) {
	            try {
	                conn.close();
	            } catch (SQLException e) {
	                System.out.println("Error al cerrar conexion: " + e.getMessage());
	            }
	        }
	    }
	}
       



