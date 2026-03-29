package controlador;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import modelo.Empleado;
import modelo.EmpleadoDAO;

@WebServlet(name = "Controlador", urlPatterns = {"/Controlador"})
public class Controlador extends HttpServlet {

    EmpleadoDAO dao = new EmpleadoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String accion = request.getParameter("accion");

        if (accion != null && accion.equals("eliminar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            dao.eliminarEmpleado(id);
            response.sendRedirect("Controlador?accion=listar");
        } 
        else if (accion != null && accion.equals("editar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Empleado e = dao.listarId(id);
            request.setAttribute("empleadoEditar", e);
            request.getRequestDispatcher("editar.jsp").forward(request, response);
        } 
        else {
            List<Empleado> lista = dao.obtenerEmpleados();
            request.setAttribute("listaEmpleados", lista);
            request.getRequestDispatcher("listarEmpleados.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        Empleado emp = new Empleado();
        String accion = request.getParameter("btnAccion");

        emp.setNombre(request.getParameter("txtNombre"));
        emp.setApellido(request.getParameter("txtApellido"));
        emp.setUsuario(request.getParameter("txtUsuario"));
        emp.setPasswordHash(request.getParameter("txtPassword"));

        if (accion != null && accion.equals("Actualizar")) {
            emp.setId(Integer.parseInt(request.getParameter("txtId")));
            dao.actualizarEmpleado(emp);
        } else {
            dao.crearEmpleado(emp);
        }
        response.sendRedirect("Controlador?accion=listar");
    }
}