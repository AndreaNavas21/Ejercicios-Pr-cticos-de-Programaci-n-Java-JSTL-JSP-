<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> <!-- Bibli. etiquetas JSTL Core, proporciona etiquetas para tareas básicas como iteraciones (<forEach>), condicionales (<if>), y gestión de variables. El prefijo c se usa para referenciar estas etiquetas-->
<%@ taglib prefix="x" uri="http://java.sun.com/jsp/jstl/xml" %> <!-- Bibli de etiquetas JSTL XML. Contiene etiquetas para manipular documentos XML-->
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %> <!-- Bibli de etiquetas JSTL Formatting, etiquetas para dar formato a datos sensibles a la localización, como fechas, números y monedas.-->
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %> <!-- Bibli de etiquetas JSTL SQL, etiquetas para acceder a bases de datos y ejecutar consultas SQL directamente desde la página JSP.-->
<%@page contentType="text/html" pageEncoding="UTF-8"%> <!-- Indica que el contenido es de text/html y contiene caracteres especiales-->
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap 4.6.2 CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
    <!-- Font Awesome 5.15.4 -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <!-- Estilos personalizados -->
    <link rel="stylesheet" href="css/estilo.css">
    <title>Ejercicio 1 - JSTL</title>
    <style>
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 70vh;
        }
        #encabezado {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        .card-contenido {
            background: rgba(255,255,255,0.9);
            backdrop-filter: blur(10px);
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
            animation: fadeIn 0.5s ease;
        }
        .card-contenido:hover {
            transform: translateY(-5px);
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .btn-volver {
            background: linear-gradient(45deg, #667eea 0%, #764ba2 200%);
            border: none;
            color: white;
            transition: all 0.3s ease;
        }
        .btn-volver:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 8px 25px rgb(255, 255, 255);
        }
        footer {
            background: linear-gradient(135deg, #2c3e50 0%, #1a252f 100%);
            box-shadow: 0 -4px 15px rgb(255, 255, 255);
        }
    </style>
</head>

<body class="d-flex flex-column justify-content-center align-items-center">
    <!-- Encabezado con botón de Inicio -->
    <header id="encabezado" class="w-100 p-3 mb-4 d-flex flex-row justify-content-center align-items-center">
        <div>
            <a href="../index.jsp" class="btn btn-outline-light rounded-pill px-4 py-2">
                <i class="fas fa-home mr-2"></i>Inicio
            </a>
        </div>
    </header>

    <!-- Contenido del Ejercicio 1 -->
    <section class="container p-4 mb-5">
        <h1 class="text-center mb-5 text-primary">
            <i class="fas fa-play-circle mr-3"></i>Ejercicio 1: Primer ejemplo con JSTL
        </h1>
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card card-contenido text-center p-4">
                    <h6 class="text-primary mb-3 font-weight-bold">Suma de valores.</h6>
                    <p class="text-muted">Cadena de caracteres: <strong><c:out value="1+2+3"/></strong></p>
                    <p class="text-muted">Suma de valores: <strong class="text-success"><c:out value="${1+2+3}"/></strong></p>
                    <div>
                        <a href="../index.jsp" class="btn btn-volver rounded-pill px-4"><strong>Volver al Inicio</strong></a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    

    <!-- Footer con botón volver (opcional, para redundancia) -->
    <footer class="w-100 p-4 text-center text-white">
        <p><i class="fas fa-copyright mr-2"></i>Derechos reservados || Andrea Becerra Navas</p>
    </footer>

    <!-- Scripts para Bootstrap 4 -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js" integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js" integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js" integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbRyjV/QSN6gW6b/IcZ23Dbz0tGKnYOhFBYVnH" crossorigin="anonymous"></script>
</body>
</html>