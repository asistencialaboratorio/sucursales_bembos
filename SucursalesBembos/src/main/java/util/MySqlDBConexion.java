package util;

import java.sql.Connection;
import java.sql.DriverManager;

public class MySqlDBConexion {

	private static final String URL = "jdbc:mysql://localhost:3306/bd_sucursales_bembos?useSSL=false&serverTimezone=America/Lima&characterEncoding=UTF-8";
	private static final String USER = "root";
	private static final String PASS = "";

	public static Connection getConexion() {
		Connection con = null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection(URL, USER, PASS);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return con;
	}
}
