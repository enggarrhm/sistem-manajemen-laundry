package model;

public enum StatusPembayaran {
    BELUM_BAYAR("belum_bayar"),
    SUDAH_LUNAS("sudah_lunas");

    private final String label;
    StatusPembayaran(String label) { this.label = label; }
    public String getLabel() { return label; }
}