<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.text.SimpleDateFormat, java.util.Date, controller.SucursalServlet"%>
<%!
	// devuelve el valor enviado (si hubo error) escapado para no romper el html
	String val(javax.servlet.http.HttpServletRequest req, String campo) {
		String v = req.getParameter(campo);
		if (v == null) return "";
		return v.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
	}
%>
<%
	String regionSel = val(request, "region");
	String estadoSel = request.getParameter("estado") == null ? "true" : request.getParameter("estado");
%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Registrar sucursal - Bembos</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
	<%@ include file="menu.jsp"%>
	<div class="container py-4">
		<div class="row justify-content-center">
			<div class="col-lg-9">
				<div class="card shadow-sm">
					<div class="card-header bg-bembos text-white">
						<h4 class="mb-0">Registrar Sucursal</h4>
					</div>
					<div class="card-body">
						<%
							@SuppressWarnings("unchecked") List<String> errores = (List<String>) request.getAttribute("errores");
							if (errores != null) {
						%>
						<div class="alert alert-danger">
							<strong>Revise los datos:</strong>
							<ul class="mb-0">
								<% for (String e : errores) { %><li><%= e.replace("<", "&lt;") %></li><% } %>
							</ul>
						</div>
						<% } %>

						<form id="frmSucursal" action="sucursal" method="post" class="needs-validation" novalidate>
							<div class="row">
								<div class="col-md-8 mb-3">
									<label for="nombre" class="form-label">Nombre de la sucursal <span class="text-danger">*</span></label>
									<input type="text" class="form-control" id="nombre" name="nombre" pattern=".{3,60}" maxlength="60" required value="<%= val(request, "nombre") %>">
									<div class="invalid-feedback">El nombre es requerido y debe tener de 3 a 60 caracteres.</div>
								</div>
								<div class="col-md-4 mb-3">
									<label for="fechaRegistro" class="form-label">Fecha de registro</label>
									<input type="text" class="form-control" id="fechaRegistro" readonly value="<%= new SimpleDateFormat("dd/MM/yyyy").format(new Date()) %>">
									<div class="form-text">Tomada del sistema.</div>
								</div>
							</div>
							<div class="row">
								<div class="col-md-4 mb-3">
									<label for="region" class="form-label">Región <span class="text-danger">*</span></label>
									<select class="form-select" id="region" name="region" required>
										<option value="">-- Seleccione --</option>
										<% for (String r : SucursalServlet.REGIONES) { %>
										<option <%= r.equals(regionSel) ? "selected" : "" %>><%= r %></option>
										<% } %>
									</select>
									<div class="invalid-feedback">Seleccione la región.</div>
								</div>
								<div class="col-md-4 mb-3">
									<label for="provincia" class="form-label">Provincia <span class="text-danger">*</span></label>
									<input type="text" class="form-control" id="provincia" name="provincia" maxlength="50" required
										pattern="[A-Za-zÁÉÍÓÚáéíóúÑñÜü]+( [A-Za-zÁÉÍÓÚáéíóúÑñÜü]+)*" value="<%= val(request, "provincia") %>">
									<div class="invalid-feedback">La provincia es requerida (solo letras).</div>
								</div>
								<div class="col-md-4 mb-3">
									<label for="distrito" class="form-label">Distrito <span class="text-danger">*</span></label>
									<input type="text" class="form-control" id="distrito" name="distrito" maxlength="50" required
										pattern="[A-Za-zÁÉÍÓÚáéíóúÑñÜü]+( [A-Za-zÁÉÍÓÚáéíóúÑñÜü]+)*" value="<%= val(request, "distrito") %>">
									<div class="invalid-feedback">El distrito es requerido (solo letras).</div>
								</div>
							</div>
							<div class="mb-3">
								<label for="direccion" class="form-label">Dirección <span class="text-danger">*</span></label>
								<input type="text" class="form-control" id="direccion" name="direccion" pattern=".{5,150}" maxlength="150" required value="<%= val(request, "direccion") %>">
								<div class="invalid-feedback">La dirección es requerida (de 5 a 150 caracteres).</div>
							</div>
							<div class="row">
								<div class="col-md-8 mb-3">
									<label for="gerente" class="form-label">Gerente asignado (nombres y apellidos) <span class="text-danger">*</span></label>
									<input type="text" class="form-control" id="gerente" name="gerente" maxlength="100" required
										pattern="[A-Za-zÁÉÍÓÚáéíóúÑñÜü]{2,}( [A-Za-zÁÉÍÓÚáéíóúÑñÜü]{2,})+" value="<%= val(request, "gerente") %>">
									<div class="invalid-feedback">Escriba nombres y apellidos del gerente (solo letras).</div>
								</div>
								<div class="col-md-4 mb-3">
									<label for="dniGerente" class="form-label">DNI del gerente <span class="text-danger">*</span></label>
									<input type="text" class="form-control" id="dniGerente" name="dniGerente" pattern="\d{8}" maxlength="8" inputmode="numeric" required value="<%= val(request, "dniGerente") %>">
									<div class="invalid-feedback">El DNI debe tener 8 dígitos.</div>
								</div>
							</div>
							<div class="mb-4">
								<label class="form-label d-block">Estado de la sucursal <span class="text-danger">*</span></label>
								<div class="form-check form-check-inline">
									<input class="form-check-input" type="radio" name="estado" id="abierto" value="true" required <%= "true".equals(estadoSel) ? "checked" : "" %>>
									<label class="form-check-label" for="abierto">Abierto</label>
								</div>
								<div class="form-check form-check-inline">
									<input class="form-check-input" type="radio" name="estado" id="cerrado" value="false" <%= "false".equals(estadoSel) ? "checked" : "" %>>
									<label class="form-check-label" for="cerrado">Cerrado</label>
								</div>
							</div>
							<button type="submit" class="btn btn-bembos">Registrar</button>
							<button type="reset" class="btn btn-outline-secondary">Limpiar</button>
							<a href="sucursal?accion=listar" class="btn btn-link">Ver listado</a>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
	<script>
		const frm = document.getElementById('frmSucursal');
		// el DNI solo acepta numeros mientras se escribe
		document.getElementById('dniGerente').addEventListener('input', function () {
			this.value = this.value.replace(/\D/g, '');
		});
		frm.addEventListener('submit', function (e) {
			if (!frm.checkValidity()) {
				e.preventDefault();
				e.stopPropagation();
			}
			frm.classList.add('was-validated');
		});
	</script>
</body>
</html>
