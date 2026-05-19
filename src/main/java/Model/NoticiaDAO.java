package Model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NoticiaDAO {
	
	 public boolean guardarNoticia(String titulo, String contenido, 
            String estado, int idUsuario, int idCategoria) {
			String sql = "INSERT INTO tb_noticias (titulo, contenido, estado, id_usuario, id_categoria) "
			+ "VALUES (?, ?, ?, ?, ?)";

		Connection conn = null;
		PreparedStatement ps = null;
		
		try {
		conn = ConexionBD.getConexion();
		ps   = conn.prepareStatement(sql);
		ps.setString(1, titulo);
		ps.setString(2, contenido);
		ps.setString(3, estado);
		ps.setInt(4, idUsuario);
		ps.setInt(5, idCategoria);
		return ps.executeUpdate() > 0;
		
		} catch (SQLException e) {
		System.err.println("Error al guardar noticia: " + e.getMessage());
		return false;
		} finally {
		try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
		ConexionBD.cerrarConexion(conn);
		}
		}
		
		public List<String[]> obtenerCategorias() {
		List<String[]> categorias = new ArrayList<>();
		String sql = "SELECT id_categoria, nombre FROM tb_categorias";
		
		Connection conn = null;
		PreparedStatement ps = null;
		ResultSet rs = null;
		
		try {
		conn = ConexionBD.getConexion();
		ps   = conn.prepareStatement(sql);
		rs   = ps.executeQuery();
		
		while (rs.next()) {
		String[] cat = {
		rs.getString("id_categoria"),
		rs.getString("nombre")
		};
		categorias.add(cat);
		}
		} catch (SQLException e) {
		System.err.println("Error al obtener categorias: " + e.getMessage());
		} finally {
		try { if (rs != null) rs.close(); } catch (SQLException ignored) {}
		try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
		ConexionBD.cerrarConexion(conn);
		}
		return categorias;
		}
		
		public List<String[]> listarNoticias() {
		    List<String[]> noticias = new ArrayList<>();
		    String sql = "SELECT n.id_noticia, n.titulo, n.contenido, n.fecha, "
		               + "n.estado, c.nombre as categoria "
		               + "FROM tb_noticias n "
		               + "LEFT JOIN tb_categorias c ON n.id_categoria = c.id_categoria "
		               + "ORDER BY n.fecha DESC";

		    Connection conn = null;
		    PreparedStatement ps = null;
		    ResultSet rs = null;

		    try {
		        conn = ConexionBD.getConexion();
		        ps   = conn.prepareStatement(sql);
		        rs   = ps.executeQuery();

		        while (rs.next()) {
		            String[] noticia = {
		                rs.getString("id_noticia"),
		                rs.getString("titulo"),
		                rs.getString("contenido"),
		                rs.getString("fecha"),
		                rs.getString("estado"),
		                rs.getString("categoria")
		            };
		            noticias.add(noticia);
		        }
		    } catch (SQLException e) {
		        System.err.println("Error al listar noticias: " + e.getMessage());
		    } finally {
		        try { if (rs != null) rs.close(); } catch (SQLException ignored) {}
		        try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
		        ConexionBD.cerrarConexion(conn);
		    }
		    return noticias;
		}


		public boolean eliminarNoticia(int idNoticia) {
		    String sql = "DELETE FROM tb_noticias WHERE id_noticia = ?";

		    Connection conn = null;
		    PreparedStatement ps = null;

		    try {
		        conn = ConexionBD.getConexion();
		        ps   = conn.prepareStatement(sql);
		        ps.setInt(1, idNoticia);
		        return ps.executeUpdate() > 0;

		    } catch (SQLException e) {
		        System.err.println("Error al eliminar noticia: " + e.getMessage());
		        return false;
		    } finally {
		        try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
		        ConexionBD.cerrarConexion(conn);
		    }
		}

	
		public String[] obtenerNoticiaPorId(int idNoticia) {
		    String sql = "SELECT n.id_noticia, n.titulo, n.contenido, n.fecha, "
		               + "n.estado, n.id_categoria, c.nombre as categoria "
		               + "FROM tb_noticias n "
		               + "LEFT JOIN tb_categorias c ON n.id_categoria = c.id_categoria "
		               + "WHERE n.id_noticia = ?";

		    Connection conn = null;
		    PreparedStatement ps = null;
		    ResultSet rs = null;

		    try {
		        conn = ConexionBD.getConexion();
		        ps   = conn.prepareStatement(sql);
		        ps.setInt(1, idNoticia);
		        rs   = ps.executeQuery();

		        if (rs.next()) {
		            return new String[]{
		                rs.getString("id_noticia"),
		                rs.getString("titulo"),
		                rs.getString("contenido"),
		                rs.getString("fecha"),
		                rs.getString("estado"),
		                rs.getString("id_categoria"),
		                rs.getString("categoria")
		            };
		        }
		    } catch (SQLException e) {
		        System.err.println("Error al obtener noticia: " + e.getMessage());
		    } finally {
		        try { if (rs != null) rs.close(); } catch (SQLException ignored) {}
		        try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
		        ConexionBD.cerrarConexion(conn);
		    }
		    return null;
		}
		
		public boolean actualizarNoticia(int idNoticia, String titulo, 
                String contenido, String estado, 
                int idCategoria) {
		String sql = "UPDATE tb_noticias SET titulo = ?, contenido = ?, "
		+ "estado = ?, id_categoria = ? WHERE id_noticia = ?";
		
		Connection conn = null;
		PreparedStatement ps = null;
		
		try {
		conn = ConexionBD.getConexion();
		ps   = conn.prepareStatement(sql);
		ps.setString(1, titulo);
		ps.setString(2, contenido);
		ps.setString(3, estado);
		ps.setInt(4, idCategoria);
		ps.setInt(5, idNoticia);
		return ps.executeUpdate() > 0;
		
		} catch (SQLException e) {
		System.err.println("Error al actualizar noticia: " + e.getMessage());
		return false;
		} finally {
		try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
		ConexionBD.cerrarConexion(conn);
		}
		}
		
		public List<String[]> listarNoticiasPorCategoria(int idCategoria) {
		    List<String[]> noticias = new ArrayList<>();
		    String sql = "SELECT n.id_noticia, n.titulo, n.contenido, n.fecha, "
		               + "c.nombre as categoria "
		               + "FROM tb_noticias n "
		               + "LEFT JOIN tb_categorias c ON n.id_categoria = c.id_categoria "
		               + "WHERE n.estado = 'Publicada' AND n.id_categoria = ? "
		               + "ORDER BY n.fecha DESC";

		    Connection conn = null;
		    PreparedStatement ps = null;
		    ResultSet rs = null;

		    try {
		        conn = ConexionBD.getConexion();
		        ps   = conn.prepareStatement(sql);
		        ps.setInt(1, idCategoria);
		        rs   = ps.executeQuery();

		        while (rs.next()) {
		            String[] noticia = {
		                rs.getString("id_noticia"),
		                rs.getString("titulo"),
		                rs.getString("contenido"),
		                rs.getString("fecha"),
		                rs.getString("categoria")
		            };
		            noticias.add(noticia);
		        }
		    } catch (SQLException e) {
		        System.err.println("Error al listar por categoria: " + e.getMessage());
		    } finally {
		        try { if (rs != null) rs.close(); } catch (SQLException ignored) {}
		        try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
		        ConexionBD.cerrarConexion(conn);
		    }
		    return noticias;
		}
		
		public List<String[]> listarNoticiasPublicas() {
		    List<String[]> noticias = new ArrayList<>();
		    String sql = "SELECT n.id_noticia, n.titulo, n.contenido, n.fecha, "
		               + "c.nombre as categoria "
		               + "FROM tb_noticias n "
		               + "LEFT JOIN tb_categorias c ON n.id_categoria = c.id_categoria "
		               + "WHERE n.estado = 'Publicada' "
		               + "ORDER BY n.fecha DESC";

		    Connection conn = null;
		    PreparedStatement ps = null;
		    ResultSet rs = null;

		    try {
		        conn = ConexionBD.getConexion();
		        ps   = conn.prepareStatement(sql);
		        rs   = ps.executeQuery();

		        while (rs.next()) {
		            String[] noticia = {
		                rs.getString("id_noticia"),
		                rs.getString("titulo"),
		                rs.getString("contenido"),
		                rs.getString("fecha"),
		                rs.getString("categoria")
		            };
		            noticias.add(noticia);
		        }
		    } catch (SQLException e) {
		        System.err.println("Error al listar noticias publicas: " + e.getMessage());
		    } finally {
		        try { if (rs != null) rs.close(); } catch (SQLException ignored) {}
		        try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
		        ConexionBD.cerrarConexion(conn);
		    }
		    return noticias;
		}
		
		public List<String[]> buscarNoticias(String keyword, String categoria, String fecha) {
		    List<String[]> noticias = new ArrayList<>();

		    StringBuilder sql = new StringBuilder(
		        "SELECT n.id_noticia, n.titulo, n.contenido, n.fecha, c.nombre as categoria "
		      + "FROM tb_noticias n "
		      + "LEFT JOIN tb_categorias c ON n.id_categoria = c.id_categoria "
		      + "WHERE n.estado = 'Publicada' "
		    );

		    if (keyword != null && !keyword.isBlank()) {
		        sql.append("AND (n.titulo LIKE ? OR n.contenido LIKE ?) ");
		    }
		    if (categoria != null && !categoria.isBlank()) {
		        sql.append("AND n.id_categoria = ? ");
		    }
		    if (fecha != null && !fecha.isBlank()) {
		        sql.append("AND DATE(n.fecha) = ? ");
		    }

		    sql.append("ORDER BY n.fecha DESC");

		    Connection conn = null;
		    PreparedStatement ps = null;
		    ResultSet rs = null;

		    try {
		        conn = ConexionBD.getConexion();
		        ps   = conn.prepareStatement(sql.toString());

		        int index = 1;
		        if (keyword != null && !keyword.isBlank()) {
		            ps.setString(index++, "%" + keyword + "%");
		            ps.setString(index++, "%" + keyword + "%");
		        }
		        if (categoria != null && !categoria.isBlank()) {
		            ps.setInt(index++, Integer.parseInt(categoria));
		        }
		        if (fecha != null && !fecha.isBlank()) {
		            ps.setString(index++, fecha);
		        }

		        rs = ps.executeQuery();

		        while (rs.next()) {
		            String[] n = {
		                rs.getString("id_noticia"),
		                rs.getString("titulo"),
		                rs.getString("contenido"),
		                rs.getString("fecha"),
		                rs.getString("categoria")
		            };
		            noticias.add(n);
		        }
		    } catch (SQLException e) {
		        System.err.println("Error en buscarNoticias(): " + e.getMessage());
		    } finally {
		        try { if (rs != null) rs.close(); } catch (SQLException ignored) {}
		        try { if (ps != null) ps.close(); } catch (SQLException ignored) {}
		        ConexionBD.cerrarConexion(conn);
		    }
		    return noticias;
		}

}
