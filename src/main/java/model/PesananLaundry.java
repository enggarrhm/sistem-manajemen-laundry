package model;

import java.util.ArrayList;
import java.util.List;

public class PesananLaundry {
    private String idPesanan;
    private String idPelanggan;
    private String namaPelanggan;
    private String noHP;
    private String tanggalMasuk;
    private List<LayananLaundry> daftarPaket = new ArrayList<>();
    private String estimasiSelesai;
    private String tanggalKeluar;
    private double totalBiaya;
    private StatusLaundry statusLaundry = StatusLaundry.DITERIMA;
    private StatusPembayaran statusPembayaran = StatusPembayaran.BELUM_BAYAR;

    public void catatLaundryMasuk() { this.statusLaundry = StatusLaundry.DITERIMA; }

    public double hitungTotalBiaya() {
        double total = 0;
        for (LayananLaundry l : daftarPaket) total += l.hitungBiaya();
        this.totalBiaya = total;
        return total;
    }

    public void ubahStatus(StatusLaundry baru) { this.statusLaundry = baru; }

    public String getNamaPelangganDisplay() {
        return (namaPelanggan != null && !namaPelanggan.isEmpty()) ? namaPelanggan : idPelanggan;
    }

    public boolean isLunas() {
        return statusPembayaran == StatusPembayaran.SUDAH_LUNAS;
    }

    public boolean isBelumDiambil() {
        return tanggalKeluar == null || tanggalKeluar.isEmpty();
    }

    public boolean isSiapDiambil() {
        return statusLaundry == StatusLaundry.SELESAI && isBelumDiambil();
    }

    public boolean isMasihProses() {
        return statusLaundry == StatusLaundry.DITERIMA || statusLaundry == StatusLaundry.PROSES;
    }

    public String getIdPesanan() { return idPesanan; }
    public void setIdPesanan(String idPesanan) { this.idPesanan = idPesanan; }
    public String getIdPelanggan() { return idPelanggan; }
    public void setIdPelanggan(String idPelanggan) { this.idPelanggan = idPelanggan; }
    public String getNamaPelanggan() { return namaPelanggan; }
    public void setNamaPelanggan(String namaPelanggan) { this.namaPelanggan = namaPelanggan; }
    public String getNoHP() { return noHP; }
    public void setNoHP(String noHP) { this.noHP = noHP; }
    public String getTanggalMasuk() { return tanggalMasuk; }
    public void setTanggalMasuk(String tanggalMasuk) { this.tanggalMasuk = tanggalMasuk; }
    public List<LayananLaundry> getDaftarPaket() { return daftarPaket; }
    public void setDaftarPaket(List<LayananLaundry> daftarPaket) { this.daftarPaket = daftarPaket; }
    public String getEstimasiSelesai() { return estimasiSelesai; }
    public void setEstimasiSelesai(String estimasiSelesai) { this.estimasiSelesai = estimasiSelesai; }
    public String getTanggalKeluar() { return tanggalKeluar; }
    public void setTanggalKeluar(String tanggalKeluar) { this.tanggalKeluar = tanggalKeluar; }
    public double getTotalBiaya() { return totalBiaya; }
    public void setTotalBiaya(double totalBiaya) { this.totalBiaya = totalBiaya; }
    public StatusLaundry getStatusLaundry() { return statusLaundry; }
    public void setStatusLaundry(StatusLaundry statusLaundry) { this.statusLaundry = statusLaundry; }
    public StatusPembayaran getStatusPembayaran() { return statusPembayaran; }
    public void setStatusPembayaran(StatusPembayaran statusPembayaran) { this.statusPembayaran = statusPembayaran; }
}
