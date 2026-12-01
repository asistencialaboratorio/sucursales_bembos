<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Gestión de Sucursales - Bembos</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
	<%@ include file="menu.jsp"%>
	<div class="container py-5">
		<div class="p-5 mb-4 bg-white rounded-3 shadow-sm border-start border-5 border-warning">
			<h1 class="display-6 fw-bold text-bembos">Gestión de Sucursales a nivel nacional</h1>
			<p class="lead">Registro y consulta de las sucursales de Bembos por región, provincia y distrito, con su gerente asignado y su estado de atención.</p>
			<a href="sucursal?accion=nuevo" class="btn btn-bembos btn-lg me-2">Registrar sucursal</a>
			<a href="sucursal?accion=listar" class="btn btn-outline-primary btn-lg">Listar sucursales</a>
		</div>
	</div>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
