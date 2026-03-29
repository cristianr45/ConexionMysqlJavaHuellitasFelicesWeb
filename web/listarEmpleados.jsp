<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Lista de Empleados - Huellitas</title>
    <style>
        :root {
            --primary: #4a90e2;
            --secondary: #f5f7fa;
            --danger: #e74c3c;
            --success: #2ecc71;
            --dark: #2c3e50;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--secondary);
            color: var(--dark);
            margin: 0;
            padding: 40px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        h2 { color: var(--dark); margin-bottom: 20px; }

        table {
            background: white;
            border-collapse: collapse;
            width: 100%;
            max-width: 900px;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        }

        th, td { padding: 15px 20px; text-align: left; border-bottom: 1px solid #eee; }

        th { background-color: var(--primary); color: white; text-transform: uppercase; font-size: 13px; letter-spacing: 1px; }

        tr:hover { background-color: #f9fbff; }

        .btn-edit { color: var(--primary); text-decoration: none; font-weight: 600; }
        .btn-delete { color: var(--danger); text-decoration: none; font-weight: 600; margin-left: 10px; }
        
        .btn-add {
            background-color: var(--success);
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
            font-weight: bold;
            transition: 0.3s;
            margin-top: 20px;
        }
        
        .btn-add:hover { opacity: 0.8; transform: translateY(-2px); }
    </style>
</head>
<body>
    <h2>Personal Registrado</h2>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Apellido</th>
                <th>Usuario</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="em" items="${listaEmpleados}">
                <tr>
                    <td>${em.id}</td>
                    <td>${em.nombre}</td>
                    <td>${em.apellido}</td>
                    <td>${em.usuario}</td>
                    <td>
                        <a href="Controlador?accion=editar&id=${em.id}" class="btn-edit">Editar</a>
                        <a href="Controlador?accion=eliminar&id=${em.id}" class="btn-delete" onclick="return confirm('¿Está seguro de eliminar este registro?')">Eliminar</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
    
    <a href="index.html" class="btn-add">Registrar Nuevo</a>
</body>
</html>