package controller;

import java.io.IOException;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import entidad.Sucursal;
import fabrica.DAOFactory;
import interfaces.SucursalDAO;

@WebServlet("/sucursal")
public class SucursalServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public static final List<String> REGIONES = Arrays.asList("Amazonas", "Áncash", "Apurímac", "Arequipa",
			"Ayacucho", "Cajamarca", "Callao", "Cusco", "Huancavelica", "Huánuco", "Ica", "Junín", "La Libertad",
			"Lambayeque", "Lima", "Loreto", "Madre de Dios", "Moquegua", "Pasco", "Piura", "Puno", "San Martín",
			"Tacna", "Tumbes", "Ucayali");

	private static final String LETRAS = "[A-Za-zÁÉÍÓÚáéíóúÑñÜü]";

	private SucursalDAO dao = DAOFactory.getDAOFactory(DAOFactory.MYSQL).getSucursalDAO();

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String accion = request.getParameter("accion");
		if ("nuevo".equals(accion)) {
			request.getRequestDispatcher("registraSucursal.jsp").forward(request, response);
		} else {
			request.setAttribute("sucursales", dao.listaSucursal());
			request.getRequestDispatcher("listaSucursal.jsp").forward(request, response);
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		request.setCharacterEncoding("UTF-8");

		String nombre = limpia(request.getParameter("nombre"));
		String region = limpia(request.getParameter("region"));
		String provincia = limpia(request.getParameter("provincia"));
		String distrito = limpia(request.getParameter("distrito"));
		String direccion = limpia(request.getParameter("direccion"));
		String gerente = limpia(request.getParameter("gerente"));
		String dni = limpia(request.getParameter("dniGerente"));
		String estado = limpia(request.getParameter("estado"));

		// se valida tambien en el servidor por si desactivan el javascript
		List<String> errores = new ArrayList<>();
		if (nombre.length() < 3 || nombre.length() > 60)
			errores.add("El nombre de la sucursal es requerido y debe tener de 3 a 60 caracteres.");
		else if (dao.existeNombre(nombre))
			errores.add("Ya existe una sucursal con el nombre \"" + nombre + "\".");
		if (!REGIONES.contains(region))
			errores.add("Seleccione la región de la sucursal.");
		if (!provincia.matches(LETRAS + "+( " + LETRAS + "+)*") || provincia.length() > 50)
			errores.add("La provincia es requerida (solo letras).");
		if (!distrito.matches(LETRAS + "+( " + LETRAS + "+)*") || distrito.length() > 50)
			errores.add("El distrito es requerido (solo letras).");
		if (direccion.length() < 5 || direccion.length() > 150)
			errores.add("La dirección es requerida y debe tener de 5 a 150 caracteres.");
		if (!gerente.matches(LETRAS + "{2,}( " + LETRAS + "{2,})+") || gerente.length() > 100)
			errores.add("El gerente es requerido: escriba nombres y apellidos (solo letras).");
		if (!dni.matches("\\d{8}"))
			errores.add("El DNI del gerente es requerido y debe tener 8 dígitos.");
		if (!estado.equals("true") && !estado.equals("false"))
			errores.add("Seleccione el estado de la sucursal.");

		if (!errores.isEmpty()) {
			request.setAttribute("errores", errores);
			request.getRequestDispatcher("registraSucursal.jsp").forward(request, response);
			return;
		}

		Sucursal obj = new Sucursal();
		obj.setNombre(nombre);
		obj.setRegion(region);
		obj.setProvincia(provincia);
		obj.setDistrito(distrito);
		obj.setDireccion(direccion);
		obj.setFechaRegistro(new Timestamp(System.currentTimeMillis())); // la fecha la pone el sistema
		obj.setGerente(gerente);
		obj.setDniGerente(dni);
		obj.setEstado(Boolean.parseBoolean(estado));

		if (dao.insertaSucursal(obj) > 0) {
			request.getSession().setAttribute("mensaje", "Sucursal \"" + nombre + "\" registrada correctamente.");
			response.sendRedirect("sucursal?accion=listar");
		} else {
			errores.add("No se pudo registrar la sucursal en la base de datos.");
			request.setAttribute("errores", errores);
			request.getRequestDispatcher("registraSucursal.jsp").forward(request, response);
		}
	}

	private String limpia(String s) {
		return s == null ? "" : s.trim().replaceAll("\\s+", " ");
	}
}
