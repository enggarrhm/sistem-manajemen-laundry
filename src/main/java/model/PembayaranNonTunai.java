package model;

public class PembayaranNonTunai implements MetodePembayaran {
    @Override
    public boolean prosesPembayaran(double jumlah) {
        return jumlah > 0;
    }
    @Override
    public String getNamaMetode() { return "Non Tunai"; }
}