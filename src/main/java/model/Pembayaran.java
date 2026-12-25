package model;

public class Pembayaran {
    private String idPembayaran;
    private String idPesanan;
    private String namaPelanggan;
    private String noHP;
    private String detailLayanan;
    private double jumlahBayar;
    private MetodePembayaran metode;
    private StatusPembayaran statusPembayaran;
    private String tanggalBayar;

    public String getIdPembayaran() { return idPembayaran; }
    public void setIdPembayaran(String idPembayaran) { this.idPembayaran = idPembayaran; }
    public String getIdPesanan() { return idPesanan; }
    public void setIdPesanan(String idPesanan) { this.idPesanan = idPesanan; }
    public String getNamaPelanggan() { return namaPelanggan; }
    public void setNamaPelanggan(String namaPelanggan) { this.namaPelanggan = namaPelanggan; }
    public String getNoHP() { return noHP; }
    public void setNoHP(String noHP) { this.noHP = noHP; }
    public String getDetailLayanan() { return detailLayanan; }
    public void setDetailLayanan(String detailLayanan) { this.detailLayanan = detailLayanan; }
    public double getJumlahBayar() { return jumlahBayar; }
    public void setJumlahBayar(double jumlahBayar) { this.jumlahBayar = jumlahBayar; }
    public MetodePembayaran getMetode() { return metode; }
    public void setMetode(MetodePembayaran metode) { this.metode = metode; }
    public StatusPembayaran getStatusPembayaran() { return statusPembayaran; }
    public void setStatusPembayaran(StatusPembayaran statusPembayaran) { this.statusPembayaran = statusPembayaran; }
    public String getTanggalBayar() { return tanggalBayar; }
    public void setTanggalBayar(String tanggalBayar) { this.tanggalBayar = tanggalBayar; }
}
