package dao;

import model.Pelanggan;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PelangganDAO {

    public List<Pelanggan> findAll() throws SQLException {
        List<Pelanggan> list = new ArrayList<>();
        String sql = "SELECT * FROM pelanggan ORDER BY id_pelanggan DESC";
        try (Connection c = Database.getConnection();
                Statement st = c.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            while (rs.next())
                list.add(map(rs));
        }
        return list;
    }

    public Pelanggan findById(String id) throws SQLException {
        String sql = "SELECT * FROM pelanggan WHERE id_pelanggan = ?";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next())
                return map(rs);
        }
        return null;
    }

    public String generateId() throws SQLException {
        String sql = "SELECT id_pelanggan FROM pelanggan ORDER BY id_pelanggan DESC LIMIT 1";
        try (Connection c = Database.getConnection();
                Statement st = c.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) {
                String last = rs.getString("id_pelanggan");
                String numStr = last.replaceAll("[^0-9]", "");
                if (!numStr.isEmpty()) {
                    int next = Integer.parseInt(numStr) + 1;
                    return String.format("PL%03d", next);
                }
            }
        }
        return "PL001";
    }

    public void insert(Pelanggan p) throws SQLException {
        String sql = "INSERT INTO pelanggan VALUES (?, ?, ?, ?)";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getIdPelanggan());
            ps.setString(2, p.getNamaPelanggan());
            ps.setString(3, p.getNoHP());
            ps.setString(4, p.getAlamat());
            ps.executeUpdate();
        }
    }

    public void update(Pelanggan p) throws SQLException {
        String sql = "UPDATE pelanggan SET nama_pelanggan=?, no_hp=?, alamat=? WHERE id_pelanggan=?";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getNamaPelanggan());
            ps.setString(2, p.getNoHP());
            ps.setString(3, p.getAlamat());
            ps.setString(4, p.getIdPelanggan());
            ps.executeUpdate();
        }
    }

    public void delete(String id) throws SQLException {
        String sql = "DELETE FROM pelanggan WHERE id_pelanggan = ?";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, id);
            ps.executeUpdate();
        }
    }

    private Pelanggan map(ResultSet rs) throws SQLException {
        return new Pelanggan(
                rs.getString("id_pelanggan"),
                rs.getString("nama_pelanggan"),
                rs.getString("no_hp"),
                rs.getString("alamat"));
    }
}