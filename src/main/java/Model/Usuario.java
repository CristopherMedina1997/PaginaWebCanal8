package Model;

public class Usuario {
	private int       rut;
    private String    nombre;
    private String    apellido;
    private String    email;
    private String    password;
    private boolean   activo;

    public Usuario() {}

    public int getId()                        { return rut; }
    public void setId(int rut)                 { this.rut = rut; }

    public String getNombre()                 { return nombre; }
    public void setNombre(String nombre)      { this.nombre = nombre; }

    public String getApellido()               { return apellido; }
    public void setApellido(String apellido)  { this.apellido = apellido; }

    public String getEmail()                  { return email; }
    public void setEmail(String email)        { this.email = email; }

    public String getPassword()               { return password; }
    public void setPassword(String password)  { this.password = password; }

    public boolean isActivo()                 { return activo; }
    public void setActivo(boolean activo)     { this.activo = activo; }

  

    public String getNombreCompleto() {
        return nombre + " " + apellido;
    }
}
