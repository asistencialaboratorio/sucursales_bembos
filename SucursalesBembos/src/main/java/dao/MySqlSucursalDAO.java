package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import entidad.Sucursal;
import interfaces.SucursalDAO;
import util.MySqlDBConexion;

public class MySqlSucursalDAO implements SucursalDAO {

	@Override
	public int insertaSucursal(Sucursal obj) {
		int salida = -1;
		String sql = "insert into sucursal (nombre, region, provincia, distrito, direccion, fechaRegistro, gerente, dniGerente, estado) values (?,?,?,?,?,?,?,?,?)";
		try (Connection con = MySqlDBConexion.getConexion();
			 PreparedStatement pstm = con.prepareStatement(sql)) {
			pstm.setString(1, obj.getNombre());
			pstm.setString(2, obj.getRegion());
			pstm.setString(3, obj.getProvincia());
			pstm.setString(4, obj.getDistrito());
			pstm.setString(5, obj.getDireccion());
			pstm.setTimestamp(6, obj.getFechaRegistro());
			pstm.setString(7, obj.getGerente());
			pstm.setString(8, obj.getDniGerente());
			pstm.setBoolean(9, obj.isEstado());
			salida = pstm.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return salida;
	}

	@Override
	public List<Sucursal> listaSucursal() {
		List<Sucursal> lista = new ArrayList<>();
		String sql = "select * from sucursal order by idSucursal desc";
		try (Connection con = MySqlDBConexion.getConexion();
			 PreparedStatement pstm = con.prepareStatement(sql);
			 ResultSet rs = pstm.executeQuery()) {
			while (rs.next()) {
				Sucursal s = new Sucursal();
				s.setIdSucursal(rs.getInt("idSucursal"));
				s.setNombre(rs.getString("nombre"));
				s.setRegion(rs.getString("region"));
				s.setProvincia(rs.getString("provincia"));
				s.setDistrito(rs.getString("distrito"));
				s.setDireccion(rs.getString("direccion"));
				s.setFechaRegistro(rs.getTimestamp("fechaRegistro"));
				s.setGerente(rs.getString("gerente"));
				s.setDniGerente(rs.getString("dniGerente"));
				s.setEstado(rs.getBoolean("estado"));
				lista.add(s);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return lista;
	}

	@Override
	public boolean existeNombre(String nombre) {
		String sql = "select 1 from sucursal where nombre = ?";
		try (Connection con = MySqlDBConexion.getConexion();
			 PreparedStatement pstm = con.prepareStatement(sql)) {
			pstm.setString(1, nombre);
			try (ResultSet rs = pstm.executeQuery()) {
				return rs.next();
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return false;
	}
}
