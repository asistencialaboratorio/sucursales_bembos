package fabrica;

import interfaces.SucursalDAO;

public abstract class DAOFactory {

	public static final int MYSQL = 1;
	public static final int SQLSERVER = 2;

	public abstract SucursalDAO getSucursalDAO();

	public static DAOFactory getDAOFactory(int tipo) {
		switch (tipo) {
		case MYSQL:
			return new MySqlDAOFactory();
		default:
			return null; // por ahora solo hay MySQL
		}
	}
}
