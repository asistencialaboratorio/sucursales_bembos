package fabrica;

import dao.MySqlSucursalDAO;
import interfaces.SucursalDAO;

public class MySqlDAOFactory extends DAOFactory {

	@Override
	public SucursalDAO getSucursalDAO() {
		return new MySqlSucursalDAO();
	}
}
