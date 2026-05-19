package Model;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.sql.*;

public class UsuarioDAO {
	
	 public static String hashMD5(String texto) {
	        try {
	            MessageDigest md = MessageDigest.getInstance("MD5");
	            byte[] hash = md.digest(texto.getBytes());
	            StringBuilder sb = new StringBuilder();
	            for (byte b : hash) {
	                sb.append(String.format("%02x", b));
	            }
	            return sb.toString();
	        } catch (NoSuchAlgorithmException e) {
	            throw new RuntimeException("Error al hashear contraseña", e);
	        }
	    }

	    public Usuario autenticar(String correo, String password) {
	        String sql = "SELECT Rut, Nombre, Apellido, Correo, Rol "
	                   + "FROM tb_usuarios WHERE Correo = ? AND Contraseña = ?";

	        Connection conn = null;
	        PreparedStatement ps = null;
	        ResultSet rs = null;

	        try {
	            conn = ConexionBD.getConexion();
	            ps   = conn.prepareStatement(sql);
	            ps.setString(1, correo.trim());
	            ps.setString(2, hashMD5(password));

	            rs = ps.executeQuery();

	            if (rs.next()) {
	                Usuario u = new Usuario();
	                u.setId(rs.getInt("Rut"));
	                u.setNombre(rs.getString("Nombre"));
	                u.setApellido(rs.getString("Apellido"));
	                u.setEmail(rs.getString("Correo"));
	                return u;
	            }
	        } catch (SQLException e) {
	            System.err.println("Error en autenticar(): " + e.getMessage());
	        } finally {
	            try { if (rs != null) rs.close(); } catch (SQLException ignored) {}
	            try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
	            ConexionBD.cerrarConexion(conn);
	        }
	        return null;
	    }

}
