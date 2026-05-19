package Model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContactoDAO {

    public boolean guardarContacto(String nombre, String email, String mensaje) {
        String sql = "INSERT INTO tb_contacto (nombre, email, mensaje) "
                   + "VALUES (?, ?, ?)";

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = ConexionBD.getConexion();
            ps   = conn.prepareStatement(sql);
            ps.setString(1, nombre);
            ps.setString(2, email);
            ps.setString(3, mensaje);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("Error al guardar contacto: " + e.getMessage());
            return false;
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
            ConexionBD.cerrarConexion(conn);
        }
    }
    
    public List<String[]> listarMensajes() {
        List<String[]> mensajes = new ArrayList<>();
        String sql = "SELECT id_contacto, nombre, email, mensaje, fecha, leido "
                   + "FROM tb_contacto ORDER BY fecha DESC";

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = ConexionBD.getConexion();
            ps   = conn.prepareStatement(sql);
            rs   = ps.executeQuery();

            while (rs.next()) {
                String[] m = {
                    rs.getString("id_contacto"),
                    rs.getString("nombre"),
                    rs.getString("email"),
                    rs.getString("mensaje"),
                    rs.getString("fecha"),
                    rs.getString("leido")
                };
                mensajes.add(m);
            }
        } catch (SQLException e) {
            System.err.println("Error al listar mensajes: " + e.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException ignored) {}
            try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
            ConexionBD.cerrarConexion(conn);
        }
        return mensajes;
    }

    public boolean marcarLeido(int idContacto) {
        String sql = "UPDATE tb_contacto SET leido = 1 WHERE id_contacto = ?";
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = ConexionBD.getConexion();
            ps   = conn.prepareStatement(sql);
            ps.setInt(1, idContacto);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al marcar leido: " + e.getMessage());
            return false;
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
            ConexionBD.cerrarConexion(conn);
        }
    }

    public boolean eliminarMensaje(int idContacto) {
        String sql = "DELETE FROM tb_contacto WHERE id_contacto = ?";
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = ConexionBD.getConexion();
            ps   = conn.prepareStatement(sql);
            ps.setInt(1, idContacto);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al eliminar mensaje: " + e.getMessage());
            return false;
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
            ConexionBD.cerrarConexion(conn);
        }
    }
}