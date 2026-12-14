package DAO;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import DTO.pokemon;


public class PokemonDao {
	public ArrayList<pokemon> findAll(){

		Connection con = null;
		Statement stmt = null;
		
		final String URL = "jdbc:mysql://localhost:3306/pokemonuranai";
		final String USER = "root";
		final String PASSWORD = "";

		try {
			con = DriverManager.getConnection(URL, USER, PASSWORD);

			String sql = "SELECT pokemon.pokemonName,ptype.typeName,pdtype.secoundTypeName,ptitle.titleName,ptitle.areaName,ptitle.titleNumber FROM pokemon \r\n"
					+ "INNER JOIN ptype ON pokemon.typeID = ptype.typeID\r\n"
					+ "INNER JOIN pdtype ON pokemon.doubleTypeID = pdtype.doubleTypeID \r\n"
					+ "INNER JOIN ptitle ON pokemon.titleID=ptitle.titleID;";

			stmt = con.createStatement();

			ResultSet rs = stmt.executeQuery(sql);
			
			ArrayList<pokemon>pokemonList=new ArrayList<pokemon>();
			while(rs.next()) {
				pokemon p=new pokemon();
				p.setName(rs.getString("pokemonName"));
				p.setType(rs.getString("typeName"));
				p.setType2(rs.getString("secoundTypeName"));
				p.setTitle(rs.getString("titleName"));
				p.setArea(rs.getString("areaName"));
				p.setSedai(rs.getInt("titleNumber"));
				pokemonList.add(p);
			}
			return pokemonList;
			
			
			
		} catch (SQLException e) {
			e.printStackTrace();
			return null;
		} finally {
			if (con != null) {
				try {
					con.close();
				} catch (SQLException e) {
					e.printStackTrace();
				}
			}
		}


	} 
}
