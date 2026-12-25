package dao;

import model.*;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PesananDAO {

    public List<PesananLaundry> findAll() throws SQLException {
        List<PesananLaundry> list = new ArrayList<>();
        String sql = "SELECT p.*, pl.nama_pelanggan, pl.no_hp FROM pesanan_laundry p " +
                "LEFT JOIN pelanggan pl ON p.id_pelanggan = pl.id_pelanggan " +
                "ORDER BY p.tanggal_masuk DESC, p.id_pesanan DESC";
        try (Connection c = Database.getConnection();
                Statement st = c.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapWithPaket(rs, c));
        }
        return list;
    }

    public List<PesananLaundry> findBelumDiambil() throws SQLException {
        List<PesananLaundry> list = new ArrayList<>();
        String sql = "SELECT p.*, pl.nama_pelanggan, pl.no_hp FROM pesanan_laundry p " +
                "LEFT JOIN pelanggan pl ON p.id_pelanggan = pl.id_pelanggan " +
                "WHERE p.tanggal_keluar IS NULL " +
                "ORDER BY p.tanggal_masuk DESC, p.id_pesanan DESC";
        try (Connection c = Database.getConnection();
                Statement st = c.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapWithPaket(rs, c));
        }
        return list;
    }

    public List<PesananLaundry> findSelesaiBelumLunas() throws SQLException {
        List<PesananLaundry> list = new ArrayList<>();
        String sql = "SELECT p.*, pl.nama_pelanggan, pl.no_hp FROM pesanan_laundry p " +
                "LEFT JOIN pelanggan pl ON p.id_pelanggan = pl.id_pelanggan " +
                "WHERE p.status_laundry = 'selesai' AND p.status_pembayaran = 'belum_bayar' " +
                "ORDER BY p.tanggal_masuk DESC, p.id_pesanan DESC";
        try (Connection c = Database.getConnection();
                Statement st = c.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapWithPaket(rs, c));
        }
        return list;
    }

    public List<PesananLaundry> findByStatusBelumDiambil(String status) throws SQLException {
        List<PesananLaundry> list = new ArrayList<>();
        String sql = "SELECT p.*, pl.nama_pelanggan, pl.no_hp FROM pesanan_laundry p " +
                "LEFT JOIN pelanggan pl ON p.id_pelanggan = pl.id_pelanggan " +
                "WHERE p.tanggal_keluar IS NULL AND p.status_laundry = ? " +
                "ORDER BY p.tanggal_masuk DESC, p.id_pesanan DESC";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapWithPaket(rs, c));
        }
        return list;
    }

    public PesananLaundry findById(String id) throws SQLException {
        String sql = "SELECT p.*, pl.nama_pelanggan, pl.no_hp FROM pesanan_laundry p " +
                "LEFT JOIN pelanggan pl ON p.id_pelanggan = pl.id_pelanggan " +
                "WHERE p.id_pesanan = ?";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapWithPaket(rs, c);
        }
        return null;
    }

    public PesananLaundry findByInvoice(String invoice) throws SQLException {
        return findById(invoice);
    }

    public String generateInvoice() throws SQLException {
        String prefix = "INV-" + java.time.LocalDate.now().toString().replace("-", "") + "-";
        String sql = "SELECT id_pesanan FROM pesanan_laundry WHERE id_pesanan LIKE ? ORDER BY id_pesanan DESC LIMIT 1";
        int next = 1;
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, prefix + "%");
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                String last = rs.getString("id_pesanan");
                String num = last.substring(prefix.length());
                next = Integer.parseInt(num) + 1;
            }
        }
        return prefix + String.format("%04d", next);
    }

    public void insert(PesananLaundry p) throws SQLException {
        Connection c = Database.getConnection();
        try {
            c.setAutoCommit(false);

            String sql = "INSERT INTO pesanan_laundry " +
                    "(id_pesanan, id_pelanggan, tanggal_masuk, estimasi_selesai, " +
                    "total_biaya, status_laundry, status_pembayaran) VALUES (?,?,?,?,?,?,?)";
            try (PreparedStatement ps = c.prepareStatement(sql)) {
                ps.setString(1, p.getIdPesanan());
                ps.setString(2, p.getIdPelanggan());
                ps.setString(3, p.getTanggalMasuk());
                ps.setString(4, p.getEstimasiSelesai());
                ps.setDouble(5, p.getTotalBiaya());
                ps.setString(6, p.getStatusLaundry().getLabel());
                ps.setString(7, p.getStatusPembayaran().getLabel());
                ps.executeUpdate();
            }

            String sqlPaket = "INSERT INTO paket_laundry " +
                    "(id_pesanan, tipe, nama_paket, jumlah_berat, jenis_barang, jumlah, total_harga, harga_satuan) " +
                    "VALUES (?,?,?,?,?,?,?,?)";
            try (PreparedStatement ps = c.prepareStatement(sqlPaket)) {
                for (LayananLaundry l : p.getDaftarPaket()) {
                    ps.setString(1, p.getIdPesanan());
                    ps.setString(2, l.getTipe());
                    ps.setString(3, l.getNamaPaket());

                    if (l instanceof LaundryKiloan) {
                        LaundryKiloan lk = (LaundryKiloan) l;
                        ps.setDouble(4, lk.getJumlahBerat());
                        ps.setNull(5, Types.VARCHAR);
                        ps.setNull(6, Types.INTEGER);
                    } else if (l instanceof LaundrySatuan) {
                        LaundrySatuan ls = (LaundrySatuan) l;
                        ps.setNull(4, Types.DOUBLE);
                        ps.setString(5, ls.getJenisBarang());
                        ps.setInt(6, ls.getJumlah());
                    }

                    ps.setDouble(7, l.hitungBiaya());
                    ps.setDouble(8, l.getHargaSatuan());
                    ps.addBatch();
                }
                ps.executeBatch();
            }

            c.commit();
        } catch (SQLException e) {
            c.rollback();
            throw e;
        } finally {
            c.setAutoCommit(true);
            c.close();
        }
    }

    public void updateStatus(String id, String status) throws SQLException {
        String sql = "UPDATE pesanan_laundry SET status_laundry = ? WHERE id_pesanan = ?";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setString(2, id);
            ps.executeUpdate();
        }
    }

    public void updateTanggalKeluar(String id, String tgl) throws SQLException {
        String sql = "UPDATE pesanan_laundry SET tanggal_keluar = ?, status_laundry='diambil' WHERE id_pesanan = ?";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, tgl);
            ps.setString(2, id);
            ps.executeUpdate();
        }
    }

    public void updateStatusPembayaran(String id, String status) throws SQLException {
        String sql = "UPDATE pesanan_laundry SET status_pembayaran = ? WHERE id_pesanan = ?";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setString(2, id);
            ps.executeUpdate();
        }
    }

    public void delete(String id) throws SQLException {
        String sql = "DELETE FROM pesanan_laundry WHERE id_pesanan = ?";
        try (Connection c = Database.getConnection();
                PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, id);
            ps.executeUpdate();
        }
    }

    private PesananLaundry mapWithPaket(ResultSet rs, Connection c) throws SQLException {
        PesananLaundry p = new PesananLaundry();
        p.setIdPesanan(rs.getString("id_pesanan"));
        p.setIdPelanggan(rs.getString("id_pelanggan"));
        p.setNamaPelanggan(rs.getString("nama_pelanggan"));
        p.setNoHP(rs.getString("no_hp"));
        p.setTanggalMasuk(rs.getString("tanggal_masuk"));
        p.setEstimasiSelesai(rs.getString("estimasi_selesai"));
        p.setTanggalKeluar(rs.getString("tanggal_keluar"));
        p.setTotalBiaya(rs.getDouble("total_biaya"));
        p.setStatusLaundry(StatusLaundry.fromString(rs.getString("status_laundry")));
        String sp = rs.getString("status_pembayaran");
        p.setStatusPembayaran("sudah_lunas".equalsIgnoreCase(sp)
                ? StatusPembayaran.SUDAH_LUNAS
                : StatusPembayaran.BELUM_BAYAR);

        String sqlPaket = "SELECT * FROM paket_laundry WHERE id_pesanan = ?";
        try (PreparedStatement ps = c.prepareStatement(sqlPaket)) {
            ps.setString(1, p.getIdPesanan());
            ResultSet r = ps.executeQuery();
            while (r.next()) {
                String tipe = r.getString("tipe");
                double hargaSatuan = r.getDouble("harga_satuan");

                if ("kiloan".equals(tipe)) {
                    LayananLaundry l = new LaundryKiloan(
                            r.getString("nama_paket"),
                            r.getDouble("jumlah_berat"));
                    l.hitungBiaya();
                    p.getDaftarPaket().add(l);
                } else {
                    if (hargaSatuan <= 0) hargaSatuan = 15000;
                    LayananLaundry l = new LaundrySatuan(
                            r.getString("nama_paket"),
                            r.getString("jenis_barang"),
                            r.getInt("jumlah"),
                            hargaSatuan);
                    l.hitungBiaya();
                    p.getDaftarPaket().add(l);
                }
            }
        }
        return p;
    }
}
