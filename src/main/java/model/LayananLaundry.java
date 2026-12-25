package model;

public abstract class LayananLaundry {
    protected String namaPaket;
    protected double totalHarga;

    public LayananLaundry(String namaPaket) {
        this.namaPaket = namaPaket;
    }

    public abstract double hitungBiaya();

    public abstract String getTipe();

    public abstract String getDetail();

    public abstract double getHargaSatuan();

    public String getNamaPaket() { return namaPaket; }
    public double getTotalHarga() { return totalHarga; }
}