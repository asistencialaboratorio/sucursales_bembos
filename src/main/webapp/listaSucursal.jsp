<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.text.SimpleDateFormat, entidad.Sucursal"%>
<%!
	String esc(String s) {
		if (s == null) return "";
		return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
	}
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Listado de sucursales - Bembos</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
	<%@ include file="menu.jsp"%>
	<div class="container-fluid px-4 py-4">
		<div class="d-flex justify-content-between align-items-center mb-3">
			<h3 class="mb-0 text-bembos">Sucursales registradas</h3>
			<a href="sucursal?accion=nuevo" class="btn btn-bembos">+ Nueva sucursal</a>
		</div>
		<%
			String mensaje = (String) session.getAttribute("mensaje");
			if (mensaje != null) {
				session.removeAttribute("mensaje");
		%>
		<div class="alert alert-success alert-dismissible fade show">
			<%= esc(mensaje) %>
			<button type="button" class="btn-close" data-bs-dismiss="alert"></button>
		</div>
		<% } %>
		<div class="card shadow-sm">
			<div class="table-responsive">
				<table class="table table-striped table-hover align-middle mb-0">
					<thead class="table-dark">
						<tr>
							<th>ID</th>
							<th>Sucursal</th>
							<th>Región</th>
							<th>Provincia</th>
							<th>Distrito</th>
							<th>Dirección</th>
							<th>Fecha registro</th>
							<th>Gerente</th>
							<th>DNI gerente</th>
							<th>Estado</th>
						</tr>
					</thead>
					<tbody>
						<%
							@SuppressWarnings("unchecked") List<Sucursal> lista = (List<Sucursal>) request.getAttribute("sucursales");
							SimpleDateFormat fh = new SimpleDateFormat("dd/MM/yyyy HH:mm");
							if (lista == null || lista.isEmpty()) {
						%>
						<tr><td colspan="10" class="text-center text-muted py-4">No hay sucursales registradas.</td></tr>
						<%
							} else {
								for (Sucursal s : lista) {
						%>
						<tr>
							<td><%= s.getIdSucursal() %></td>
							<td class="fw-semibold"><%= esc(s.getNombre()) %></td>
							<td><%= esc(s.getRegion()) %></td>
							<td><%= esc(s.getProvincia()) %></td>
							<td><%= esc(s.getDistrito()) %></td>
							<td><%= esc(s.getDireccion()) %></td>
							<td><%= fh.format(s.getFechaRegistro()) %></td>
							<td><%= esc(s.getGerente()) %></td>
							<td><%= esc(s.getDniGerente()) %></td>
							<td><% if (s.isEstado()) { %><span class="badge bg-success">Abierto</span><% } else { %><span class="badge bg-secondary">Cerrado</span><% } %></td>
						</tr>
						<%
								}
							}
						%>
					</tbody>
				</table>
			</div>
			<div class="card-footer text-muted small">Total de sucursales: <%= lista == null ? 0 : lista.size() %></div>
		</div>
	</div>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
