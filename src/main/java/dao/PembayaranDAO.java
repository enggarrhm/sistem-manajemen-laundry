package dao;

import model.*;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PembayaranDAO {

    public String generateIdPembayaran() throws SQLException {
        String sql = "SELECT id_pembayaran FROM pembayaran ORDER BY id_pembayaran DESC LIMIT 1";
        try (Connection c = Database.getConnection();
             Statement st = c.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) {
                String last = rs.getString("id_pembayaran");
                String numStr = last.replaceAll("[^0-9]", "");
                if (!numStr.isEmpty()) {
                    int next = Integer.parseInt(numStr) + 1;
                    return String.format("BY%03d", next);
                }
            }
        }
        return "BY001";
    }

    public void insert(Pembayaran p) throws SQLException {
        String sql = "INSERT INTO pembayaran (id_pembayaran, id_pesanan, jumlah_bayar, metode, status_pembayaran, tanggal_bayar) VALUES (?,?,?,?,?,?)";
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getIdPembayaran());
            ps.setString(2, p.getIdPesanan());
            ps.setDouble(3, p.getJumlahBayar());
            ps.setString(4, p.getMetode().getNamaMetode());
            ps.setString(5, p.getStatusPembayaran().getLabel());
            ps.setString(6, p.getTanggalBayar());
            ps.executeUpdate();
        }
    }

    public List<Pembayaran> findLunasSelesai(String tglMulai, String tglAkhir) throws SQLException {
    List<Pembayaran> list = new ArrayList<>();
    boolean adaMulai = tglMulai != null && !tglMulai.isEmpty();
    boolean adaAkhir = tglAkhir != null && !tglAkhir.isEmpty();

    String sql = "SELECT pb.*, p.total_biaya, pl.nama_pelanggan, pl.no_hp, " + // DIPERBAIKI
                 "(SELECT GROUP_CONCAT(CONCAT(pl2.nama_paket, ':', " +
                 "  CASE WHEN pl2.tipe='kiloan' THEN CONCAT(pl2.jumlah_berat,'kg') " +
                 "       ELSE CONCAT(pl2.jenis_barang,'x',pl2.jumlah) END) SEPARATOR ', ') " +
                 " FROM paket_laundry pl2 WHERE pl2.id_pesanan = pb.id_pesanan) AS detail_layanan " +
                 "FROM pembayaran pb " +
                 "JOIN pesanan_laundry p ON pb.id_pesanan = p.id_pesanan " +
                 "LEFT JOIN pelanggan pl ON p.id_pelanggan = pl.id_pelanggan " +
                 "WHERE pb.status_pembayaran = 'sudah_lunas' " +
                 "AND p.status_laundry IN ('selesai','diambil') ";

    if (adaMulai && adaAkhir) {
        sql += "AND p.tanggal_keluar BETWEEN ? AND ? ";
    } else if (adaMulai) {
        sql += "AND p.tanggal_keluar >= ? ";
    } else if (adaAkhir) {
        sql += "AND p.tanggal_keluar <= ? ";
    }
    sql += "ORDER BY pb.tanggal_bayar DESC, pb.id_pembayaran DESC";

    try (Connection c = Database.getConnection();
         PreparedStatement ps = c.prepareStatement(sql)) {
        int idx = 1;
        if (adaMulai && adaAkhir) {
            ps.setString(idx++, tglMulai);
            ps.setString(idx++, tglAkhir);
        } else if (adaMulai) {
            ps.setString(idx++, tglMulai);
        } else if (adaAkhir) {
            ps.setString(idx++, tglAkhir);
        }
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            Pembayaran pb = new Pembayaran();
            pb.setIdPembayaran(rs.getString("id_pembayaran"));
            pb.setIdPesanan(rs.getString("id_pesanan"));
            pb.setNamaPelanggan(rs.getString("nama_pelanggan"));
            pb.setNoHP(rs.getString("no_hp"));
            pb.setDetailLayanan(rs.getString("detail_layanan"));
            pb.setJumlahBayar(rs.getDouble("total_biaya")); // DIPERBAIKI
            String m = rs.getString("metode");
            pb.setMetode("Tunai".equalsIgnoreCase(m) ? new PembayaranTunai() : new PembayaranNonTunai());
            pb.setStatusPembayaran(StatusPembayaran.SUDAH_LUNAS);
            pb.setTanggalBayar(rs.getString("tanggal_bayar"));
            list.add(pb);
        }
    }
    return list;
}

    public Pembayaran findByPesanan(String idPesanan) throws SQLException {
        String sql = "SELECT * FROM pembayaran WHERE id_pesanan = ? ORDER BY tanggal_bayar DESC LIMIT 1";
        try (Connection c = Database.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, idPesanan);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Pembayaran pb = new Pembayaran();
                pb.setIdPembayaran(rs.getString("id_pembayaran"));
                pb.setIdPesanan(rs.getString("id_pesanan"));
                pb.setJumlahBayar(rs.getDouble("jumlah_bayar"));
                String m = rs.getString("metode");
                pb.setMetode("Tunai".equalsIgnoreCase(m) ? new PembayaranTunai() : new PembayaranNonTunai());
                String sp = rs.getString("status_pembayaran");
                pb.setStatusPembayaran("sudah_lunas".equalsIgnoreCase(sp)
                    ? StatusPembayaran.SUDAH_LUNAS : StatusPembayaran.BELUM_BAYAR);
                pb.setTanggalBayar(rs.getString("tanggal_bayar"));
                return pb;
            }
        }
        return null;
    }
}