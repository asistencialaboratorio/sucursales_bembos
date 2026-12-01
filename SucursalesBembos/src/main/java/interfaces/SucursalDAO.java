package interfaces;

import java.util.List;

import entidad.Sucursal;

public interface SucursalDAO {

	public int insertaSucursal(Sucursal obj);

	public List<Sucursal> listaSucursal();

	public boolean existeNombre(String nombre);
}
