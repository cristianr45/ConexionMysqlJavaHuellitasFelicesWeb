package modelo;

import config.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmpleadoDAO {
    Conexion cn = new Conexion();
    Connection con;
    PreparedStatement ps;
    ResultSet rs;

    public List<Empleado> obtenerEmpleados() {
        List<Empleado> lista = new ArrayList<>();
        String sql = "SELECT * FROM empleado";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                Empleado em = new Empleado();
                em.setId(rs.getInt("id_empleado"));
                em.setNombre(rs.getString("nombre"));
                em.setApellido(rs.getString("apellido"));
                em.setUsuario(rs.getString("usuario"));
                em.setPasswordHash(rs.getString("password_hash"));
                lista.add(em);
            }
        } catch (SQLException e) { 
            e.printStackTrace(); 
        }
        return lista;
    }

    public void crearEmpleado(Empleado emp) {
        String sql = "INSERT INTO empleado (nombre, apellido, usuario, password_hash) VALUES (?, ?, ?, ?)";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, emp.getNombre());
            ps.setString(2, emp.getApellido());
            ps.setString(3, emp.getUsuario());
            ps.setString(4, emp.getPasswordHash());
            ps.executeUpdate();
        } catch (SQLException e) { 
            e.printStackTrace(); 
        }
    }

    public Empleado listarId(int id) {
        Empleado emp = new Empleado();
        String sql = "SELECT * FROM empleado WHERE id_empleado = ?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                emp.setId(rs.getInt("id_empleado"));
                emp.setNombre(rs.getString("nombre"));
                emp.setApellido(rs.getString("apellido"));
                emp.setUsuario(rs.getString("usuario"));
                emp.setPasswordHash(rs.getString("password_hash"));
            }
        } catch (SQLException e) { 
            e.printStackTrace(); 
        }
        return emp;
    }

    public void actualizarEmpleado(Empleado emp) {
        String sql = "UPDATE empleado SET nombre=?, apellido=?, usuario=?, password_hash=? WHERE id_empleado=?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, emp.getNombre());
            ps.setString(2, emp.getApellido());
            ps.setString(3, emp.getUsuario());
            ps.setString(4, emp.getPasswordHash());
            ps.setInt(5, emp.getId());
            ps.executeUpdate();
        } catch (SQLException e) { 
            e.printStackTrace(); 
        }
    }

    public void eliminarEmpleado(int id) {
        String sql = "DELETE FROM empleado WHERE id_empleado = ?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) { 
            e.printStackTrace(); 
        }
    }
}