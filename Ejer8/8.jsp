<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>
<%@ include file="../WEB-INF/jspf/conexion.jspf" %>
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
    <title>Ejercicio 8 - JSTL</title>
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
        .card-form {
            background: rgba(255,255,255,0.9);
            backdrop-filter: blur(10px);
            border: none;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            animation: fadeIn 0.5s ease;
        }
        .card-form:hover {
            transform: translateY(-5px);
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .form-control {
            border: 2px solid #e0e0e0;
            border-radius: 50px;
            padding-left: 40px;
            transition: all 0.3s ease;
        }
        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 10px rgba(102, 126, 234, 0.3);
        }
        .input-group-prepend .input-group-text {
            background: transparent;
            border: none;
            position: absolute;
            z-index: 3;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #667eea;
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
        footer {
            background: linear-gradient(135deg, #2c3e50 0%, #1a252f 100%);
            box-shadow: 0 -4px 15px rgba(0,0,0,0.2);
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

    <!-- Formulario en card -->
    <section class="container p-4 mb-5">
        <h1 class="text-center mb-5 text-primary">
            <i class="fas fa-user mr-3"></i>Ejercicio 8: Datos Personales
        </h1>
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card card-form p-4">
                    <h3 class="text-center text-dark mb-4">Datos Personales</h3>
                    <form role="form" name="persona" action="procesarInfo.jsp" method="POST">
                        <div class="form-group mb-4 position-relative">
                            <label for="nombres" class="text-muted mb-2">Nombre:</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="fas fa-user"></i></span>
                                </div>
                                <input type="text" class="form-control pl-5" name="nombres" id="nombres" placeholder="Ingrese su Nombre">
                            </div>
                        </div>
                        <div class="form-group mb-4 position-relative">
                            <label for="apellido1" class="text-muted mb-2">Primer Apellido:</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="fas fa-id-card"></i></span>
                                </div>
                                <input type="text" class="form-control pl-5" id="apellido1" name="apellido1" placeholder="Ingrese su Primer Apellido">
                            </div>
                        </div>
                        <div class="form-group mb-4 position-relative">
                            <label for="apellido2" class="text-muted mb-2">Segundo Apellido:</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="fas fa-id-card"></i></span>
                                </div>
                                <input type="text" class="form-control pl-5" id="apellido2" name="apellido2" placeholder="Ingrese su Segundo Apellido">
                            </div>
                        </div>
                        <div class="form-group mb-4 position-relative">
                            <label for="edad" class="text-muted mb-2">Edad:</label>
                            <div class="input-group">
                                <div class="input-group-prepend">
                                    <span class="input-group-text"><i class="fas fa-calendar-alt"></i></span>
                                </div>
                                <input type="text" class="form-control pl-5" name="edad" id="edad" placeholder="Ingrese su edad">
                            </div>
                        </div>
                        <div class="d-flex justify-content-center align-items-center mt-4">
                            <input type="submit" class="btn btn-action mr-3" value="Enviar">
                            <a class="btn btn-action" href="../index.jsp">Volver</a>
                        </div>
                    </form>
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