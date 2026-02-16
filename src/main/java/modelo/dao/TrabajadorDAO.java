

package modelo.dao;

import config.Conexion;
import modelo.Trabajador;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
 
public class TrabajadorDAO {
    private Connection cn = null;
    private PreparedStatement ps = null;
    private ResultSet rs = null;

    public ArrayList<Trabajador> ListarTodos() {
        ArrayList<Trabajador> lista = new ArrayList<>();

        try {
            cn = Conexion.getConnection();
            String sql = "select * from trabajador";
            ps = cn.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                Trabajador obj = new Trabajador();
                obj.setIdTrabajador(rs.getInt("idtrabajador"));
                obj.setCedula(rs.getString("cedula"));
                 obj.setNombre(rs.getString("nombre"));
                obj.setApellido(rs.getString("apellido"));
                obj.setFechaNacimiento(rs.getString("fechanacimiento"));
                obj.setEdad(rs.getInt("edad"));
                obj.setTelefono(rs.getString("telefono"));
                obj.setDireccion(rs.getString("direccion"));
                lista.add(obj);
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (rs != null) {
                    rs.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {

            }
        }

        return lista;
    }

    public int registrar(Trabajador obj) {
        int result = 0;

        try {
            cn = Conexion.getConnection();
            String sql = "INSERT INTO trabajador(cedula,nombre,apellido,fechanacimiento,edad,telefono,direccion) "
                    + "VALUES (?,?,?,?,?,?,?)";
            ps = cn.prepareStatement(sql);
            ps.setString(1, obj.getCedula());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getApellido());
            ps.setString(4, obj.getFechaNacimiento());
            ps.setInt(5, obj.getEdad());
            ps.setString(6, obj.getTelefono());
            ps.setString(7, obj.getDireccion());
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {

            }
        }

        return result;
    }

    public int editar(Trabajador obj) {
        int result = 0;

        try {
            cn = Conexion.getConnection();
            // OJO: deja un espacio antes de WHERE (en tu EmpleadoDAO falta ese espacio y puede romper el SQL)
            String sql = "UPDATE trabajador SET cedula=?, nombre=?, apellido=?, fechanacimiento=?, edad=?, telefono=?, direccion=? "
                    + "WHERE idtrabajador=?";
            ps = cn.prepareStatement(sql);
            ps.setString(1, obj.getCedula());
            ps.setString(2, obj.getNombre());
            ps.setString(3, obj.getApellido());
            ps.setString(4, obj.getFechaNacimiento());
            ps.setInt(5, obj.getEdad());
            ps.setString(6, obj.getTelefono());
            ps.setString(7, obj.getDireccion());
            ps.setInt(8, obj.getIdTrabajador());

            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {

            }
        }

        return result;
    
}
public int eliminar(int idTrabajador) {
        int result = 0;

        try {
            cn = Conexion.getConnection();
            String sql = "DELETE FROM trabajador WHERE idtrabajador = ?";
            ps = cn.prepareStatement(sql);
            ps.setInt(1, idTrabajador);
            result = ps.executeUpdate();
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {

            }
        }

        return result;
    }

    public Trabajador buscarPorId(int idTrabajador) {
        Trabajador obj = null;

        try {
            cn = Conexion.getConnection();
            String sql = "select * from trabajador where idtrabajador=?";
            ps = cn.prepareStatement(sql);
            ps.setInt(1, idTrabajador);
            rs = ps.executeQuery();

            if (rs.next()) {
                obj = new Trabajador();
                obj.setIdTrabajador(rs.getInt("idtrabajador"));
                obj.setCedula(rs.getString("cedula"));
                obj.setNombre(rs.getString("nombre"));
                obj.setApellido(rs.getString("apellido"));
                obj.setFechaNacimiento(rs.getString("fechanacimiento"));
                obj.setEdad(rs.getInt("edad"));
                obj.setTelefono(rs.getString("telefono"));
                obj.setDireccion(rs.getString("direccion"));
            }
        } catch (Exception ex) {
            ex.printStackTrace();
        } finally {
            try {
                if (cn != null) {
                    cn.close();
                }
                if (rs != null) {
                    rs.close();
                }
                if (ps != null) {
                    ps.close();
                }
            } catch (Exception ex) {

            }
        }

        return obj;
    }
    
    // aqui se agraga el paginado
   public int contarRegistros() {
    int total = 0;

    try {
        cn = Conexion.getConnection();
        String sql = "SELECT COUNT(*) FROM trabajador";
        ps = cn.prepareStatement(sql);
        rs = ps.executeQuery();

        if (rs.next()) {
            total = rs.getInt(1);
        }
    } catch (Exception ex) {
        ex.printStackTrace();
    } finally {
        try {
            if (cn != null) cn.close();
            if (rs != null) rs.close();
            if (ps != null) ps.close();
        } catch (Exception ex) {}
    }

    return total;
}


}


