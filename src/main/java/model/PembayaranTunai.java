package model;

public class PembayaranTunai implements MetodePembayaran {
    @Override
    public boolean prosesPembayaran(double jumlah) {
        return jumlah > 0;
    }
    @Override
    public String getNamaMetode() { return "Tunai"; }
}