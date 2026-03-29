<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Editar Empleado</title>
</head>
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

    /* Estilos de la Tabla */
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

    /* Estilos de Botones y Enlaces */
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

    /* Formulario de Edición */
    form {
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.05);
        width: 100%;
        max-width: 400px;
    }

    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 10px;
        margin: 8px 0 20px;
        border: 1px solid #ddd;
        border-radius: 5px;
        box-sizing: border-box;
    }

    input[type="submit"] {
        background-color: var(--primary);
        color: white;
        border: none;
        padding: 12px;
        width: 100%;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
        font-weight: bold;
    }
</style>
<body>
    <h2>Editar Empleado</h2>
    <form action="Controlador" method="POST">
        <input type="hidden" name="txtId" value="${empleadoEditar.id}">
        Nombre: <input type="text" name="txtNombre" value="${empleadoEditar.nombre}"><br>
        Apellido: <input type="text" name="txtApellido" value="${empleadoEditar.apellido}"><br>
        Usuario: <input type="text" name="txtUsuario" value="${empleadoEditar.usuario}"><br>
        Clave: <input type="password" name="txtPassword" value="${empleadoEditar.passwordHash}"><br>
        <input type="submit" name="btnAccion" value="Actualizar">
    </form>
</body>
</html>