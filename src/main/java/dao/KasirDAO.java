package dao;

import model.Kasir;
import java.sql.*;

public class KasirDAO {
    public Kasir findByUsername(String username) throws SQLException {
        String sql = "SELECT * FROM kasir WHERE username = ?";
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return new Kasir(rs.getString("id_kasir"),
                                 rs.getString("username"),
                                 rs.getString("password"));
            }
        }
        return null;
    }
}