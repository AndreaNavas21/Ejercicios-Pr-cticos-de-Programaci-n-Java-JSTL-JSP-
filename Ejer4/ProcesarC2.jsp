<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="x" uri="http://java.sun.com/jsp/jstl/xml" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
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
    <link rel="shortcut icon" href="img/4.png" type="image/x-icon">
    <title>Ejercicio 4 - Resultado JSTL</title>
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
        .card-result {
            background: rgba(255,255,255,0.9);
            backdrop-filter: blur(10px);
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            animation: fadeIn 0.5s ease;
        }
        .card-result:hover {
            transform: translateY(-5px);
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .btn-action {
            background: linear-gradient(45deg, #667eea 0%, #764ba2 200%);
            border: none;
            color: white;
            padding: 10px 20px;
            border-radius: 50px;
            font-weight: bold;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }
        .btn-action:hover {
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 8px 25px rgba(0,0,0,0.3);
            color: white;
        }
        .btn-action::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }
        .btn-action:hover::before {
            left: 100%;
        }
        .result-text {
            color: #333;
            font-size: 1.2rem;
            margin-bottom: 1.5rem;
        }
        .result-text strong {
            color: #667eea;
        }
        footer {
            background: linear-gradient(135deg, #2c3e50 0%, #1a252f 100%);
            box-shadow: 0 -4px 15px rgba(0,0,0,0.2);
        }
        .img-lenguajes {
            max-width: 100%;
            border-radius: 15px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            animation: slideIn 0.5s ease;
        }
        @keyframes slideIn {
            from { opacity: 0; transform: translateX(-20px); }
            to { opacity: 1; transform: translateX(0); }
        }
    </style>
</head>
<body class="d-flex flex-column justify-content-between">
    <!-- Encabezado -->
    <header id="encabezado" class="w-100 p-3 mb-4 d-flex flex-row justify-content-center align-items-center">
        <div>
            <a href="../index.jsp" class="btn btn-outline-light rounded-pill px-4 py-2">
                <i class="fas fa-home mr-2"></i>Inicio
            </a>
        </div>
    </header>

    <!-- Contenido principal -->
    <section class="container p-4 mb-5">
        <h1 class="text-center mb-5 text-primary"><strong>Resultado de Selección</strong></h1>
        <div class="row justify-content-center align-items-center">
            <div class="col-md-5 mb-4">
                <img src="../img/lenguajes.jpg" alt="lenguajes" class="img-lenguajes">
            </div>
            <div class="col-md-5">
                <div class="card card-result p-4">
                    <h3 class="text-center text-primary mb-4">Resultado</h3>
                    <div class="text-center">
                        <c:choose>
                            <c:when test="${param.lenguaje == 'Java'}">
                                <p class="result-text">El rey de los lenguajes orientados a objetos: <strong><c:out value="${param.lenguaje}" /></strong></p>
                            </c:when>
                            <c:when test="${param.lenguaje == 'C++'}">
                                <p class="result-text">Ideal para aprender: <strong><c:out value="${param.lenguaje}" /></strong></p>
                            </c:when>
                            <c:when test="${param.lenguaje == 'Perl'}">
                                <p class="result-text">Lenguaje de scripting muy potente: <strong><c:out value="${param.lenguaje}" /></strong></p>
                            </c:when>
                            <c:otherwise>
                                <p class="result-text">No se seleccionó ningún lenguaje.</p>
                            </c:otherwise>
                        </c:choose>
                        <div class="d-flex justify-content-center align-items-center mt-4">
                        <a href="../index.jsp" class="btn btn-action rounded-pill px-4"><strong>Volver al Inicio</strong></a>
                        </div>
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