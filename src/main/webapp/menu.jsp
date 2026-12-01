<%@ page pageEncoding="UTF-8"%>
<style>
	.bg-bembos { background-color: #0b3c8c; }
	.text-bembos { color: #0b3c8c; }
	.btn-bembos { background-color: #ffc20e; border-color: #ffc20e; color: #0b3c8c; font-weight: 600; }
	.btn-bembos:hover { background-color: #e6ae00; border-color: #e6ae00; color: #0b3c8c; }
</style>
<nav class="navbar navbar-expand-lg navbar-dark bg-bembos shadow-sm">
	<div class="container">
		<a class="navbar-brand fw-bold" href="index.jsp">Bembos · <span class="text-warning">Sucursales</span></a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="menu">
			<ul class="navbar-nav ms-auto">
				<li class="nav-item"><a class="nav-link" href="sucursal?accion=nuevo">Registrar sucursal</a></li>
				<li class="nav-item"><a class="nav-link" href="sucursal?accion=listar">Listar sucursales</a></li>
			</ul>
		</div>
	</div>
</nav>
