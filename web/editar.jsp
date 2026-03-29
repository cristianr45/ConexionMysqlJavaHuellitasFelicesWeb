<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Editar Empleado - Huellitas Felices</title>
    <style>
        :root {
            --primary: #4a90e2;
            --secondary: #f5f7fa;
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

        form {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.05);
            width: 100%;
            max-width: 400px;
        }

        label {
            font-weight: bold;
            display: block;
            margin-top: 10px;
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
            transition: 0.3s;
        }

        input[type="submit"]:hover {
            background-color: #357abd;
        }
    </style>
</head>
<body>
    <h2>Editar Empleado</h2>
    <form action="Controlador" method="POST">
        <input type="hidden" name="txtId" value="${empleadoEditar.id}">
        
        <label>Nombre:</label>
        <input type="text" name="txtNombre" value="${empleadoEditar.nombre}">
        
        <label>Apellido:</label>
        <input type="text" name="txtApellido" value="${empleadoEditar.apellido}">
        
        <label>Usuario:</label>
        <input type="text" name="txtUsuario" value="${empleadoEditar.usuario}">
        
        <label>Clave:</label>
        <input type="password" name="txtPassword" value="${empleadoEditar.passwordHash}">
        
        <input type="submit" name="btnAccion" value="Actualizar">
    </form>
</body>
</html>