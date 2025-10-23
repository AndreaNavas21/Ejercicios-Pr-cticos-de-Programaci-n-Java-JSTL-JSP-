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
    <!-- Google Material Symbols -->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200">
    <!-- Estilos personalizados -->
    <link rel="stylesheet" href="css/estilo.css">
    <title>Ejercicios con JSTL</title>
    <style>
        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        #encabezado {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            backdrop-filter: blur(10px);
            box-shadow: 0 8px 32px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        .btn-ejercicio {
            background: linear-gradient(45deg, #ff6b6b, #ee5a24);
            border: none;
            color: white;
            padding: 12px 25px;
            border-radius: 50px;
            font-weight: bold;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            position: relative;
            overflow: hidden;
        }
        .btn-ejercicio:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
            color: white;
        }
        .btn-ejercicio::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }
        .btn-ejercicio:hover::before {
            left: 100%;
        }
        .card-ejercicio {
            background: rgba(255,255,255,0.9);
            backdrop-filter: blur(10px);
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            transition: transform 0.3s ease, opacity 0.5s ease;
            opacity: 0;
            animation: fadeInUp 0.5s ease forwards;
        }
        .card-ejercicio:hover {
            transform: translateY(-5px) rotate(2deg); /* Novedad: rotación sutil en hover */
        }
        @keyframes fadeInUp {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .card-ejercicio:nth-child(1) { animation-delay: 0.1s; }
        .card-ejercicio:nth-child(2) { animation-delay: 0.2s; }
        .card-ejercicio:nth-child(3) { animation-delay: 0.3s; }
        .card-ejercicio:nth-child(4) { animation-delay: 0.4s; }
        .card-ejercicio:nth-child(5) { animation-delay: 0.5s; }
        .card-ejercicio:nth-child(6) { animation-delay: 0.6s; }

        footer {
            background: linear-gradient(135deg, #2c3e50 0%, #1a252f 100%);
            box-shadow: 0 -4px 15px rgba(0,0,0,0.2);
        }
    </style>
</head>

<body class="d-flex flex-column justify-content-center align-items-center">
    <!-- Encabezado -->
    <header id="encabezado" class="w-100 p-3 mb-4 d-flex flex-row justify-content-between align-items-center"></header>

    <!-- Sección de ejercicios en grid de 6 cards con enlaces -->
    <section id="ejercicios" class="container p-4 mb-5">
        <h1 class="text-center mb-5 text-primary"><strong>Ejercicios JSTL</strong></h1>
        <div class="row justify-content-center">
            <!-- Ejercicio 1 -->
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card card-ejercicio text-center h-100 d-flex flex-column justify-content-center">
                    <div class="card-body">
                        <i class="fas fa-play-circle fa-3x text-warning mb-3"></i>
                        <h4 class="card-title text-dark">Ejercicio 1</h4>
                        <p class="card-text text-muted">Impresión de datos a partir de comando c:out JSTL.</p>
                        <a href="Ejer1/1.jsp" class="btn btn-ejercicio btn-block">Iniciar Ejercicio</a>
                    </div>
                </div>
            </div>
            <!-- Ejercicio 2 -->
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card card-ejercicio text-center h-100 d-flex flex-column justify-content-center">
                    <div class="card-body">
                        <i class="fas fa-cogs fa-3x text-success mb-3"></i>
                        <h4 class="card-title text-dark">Ejercicio 2</h4>
                        <p class="card-text text-muted">Guardado e impresión de datos a partir de comando c:set JSTL</p>
                        <a href="Ejer2/2.jsp" class="btn btn-ejercicio btn-block">Iniciar Ejercicio</a>
                    </div>
                </div>
            </div>
            <!-- Ejercicio 3 -->
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card card-ejercicio text-center h-100 d-flex flex-column justify-content-center">
                    <div class="card-body">
                        <i class="fas fa-code-branch fa-3x text-danger mb-3"></i>
                        <h4 class="card-title text-dark">Ejercicio 3</h4>
                        <p class="card-text text-muted">Condicional c:if</p>
                        <a href="Ejer3/3.jsp" class="btn btn-ejercicio btn-block">Iniciar Ejercicio</a>
                    </div>
                </div>
            </div>
            <!-- Ejercicio 4 -->
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card card-ejercicio text-center h-100 d-flex flex-column justify-content-center">
                    <div class="card-body">
                        <i class="fas fa-file-code fa-3x text-primary mb-3"></i>
                        <h4 class="card-title text-dark">Ejercicio 4</h4>
                        <p class="card-text text-muted">c:choose, when y otherwise</p>
                        <a href="Ejer4/4.jsp" class="btn btn-ejercicio btn-block">Iniciar Ejercicio</a>
                    </div>
                </div>
            </div>
            <!-- Ejercicio 5 -->
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card card-ejercicio text-center h-100 d-flex flex-column justify-content-center">
                    <div class="card-body">
                        <i class="fas fa-play-circle fa-3x text-warning mb-3"></i>
                        <h4 class="card-title text-dark">Ejercicio 5</h4>
                        <p class="card-text text-muted">Captura de excepciones con c:catch</p>
                        <a href="Ejer5/5.jsp" class="btn btn-ejercicio btn-block">Iniciar Ejercicio</a>
                    </div>
                </div>
            </div>
            <!-- Ejercicio 6 -->
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card card-ejercicio text-center h-100 d-flex flex-column justify-content-center">
                    <div class="card-body">
                        <i class="fas fa-cogs fa-3x text-success mb-3"></i>
                        <h4 class="card-title text-dark">Ejercicio 6</h4>
                        <p class="card-text text-muted">C:forEach</p>
                        <a href="Ejer6/6.jsp" class="btn btn-ejercicio btn-block">Iniciar Ejercicio</a>
                    </div>
                </div>
            </div>
            <!-- Ejercicio 7 -->
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card card-ejercicio text-center h-100 d-flex flex-column justify-content-center">
                    <div class="card-body">
                        <i class="fas fa-code-branch fa-3x text-danger mb-3"></i>
                        <h4 class="card-title text-dark">Ejercicio 7</h4>
                        <p class="card-text text-muted">c:for JSTL</p>
                        <a href="Ejer7/7.jsp" class="btn btn-ejercicio btn-block">Iniciar Ejercicio</a>
                    </div>
                </div>
            </div>
            <!-- Ejercicio 8 -->
            <div class="col-md-6 col-lg-4 mb-4">
                <div class="card card-ejercicio text-center h-100 d-flex flex-column justify-content-center">
                    <div class="card-body">
                        <i class="fas fa-database fa-3x text-info mb-3"></i>
                        <h4 class="card-title text-dark">Ejercicio 8</h4>
                        <p class="card-text text-muted">SQL</p>
                        <a href="Ejer8/8.jsp" class="btn btn-ejercicio btn-block">Iniciar Ejercicio</a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="w-100 p-4 text-center text-white">
        <p><i class="fas fa-copyright mr-2"></i>Derechos reservados || Andrea Becerra Navas</p>
    </footer>

    <!-- Scripts para Bootstrap 4 -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js" integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js" integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN" crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js" integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbRyjV/QSN6gW6b/IcZ23Dbz0tGKnYOhFBYVnH" crossorigin="anonymous"></script>
</body>
</html>