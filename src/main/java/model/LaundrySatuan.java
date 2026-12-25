package model;

import exception.InputTidakValidException;

public class LaundrySatuan extends LayananLaundry {
    private String jenisBarang;
    private int jumlah;
    private double hargaSatuan;

    public LaundrySatuan(String namaPaket, String jenisBarang, int jumlah, double hargaSatuan) {
        super(namaPaket);
        if (jenisBarang == null || jenisBarang.isEmpty())
            throw new InputTidakValidException("Jenis barang harus diisi");
        if (jumlah <= 0) throw new InputTidakValidException("Jumlah item harus > 0");
        if (hargaSatuan <= 0) throw new InputTidakValidException("Harga satuan harus > 0");
        this.jenisBarang = jenisBarang;
        this.jumlah = jumlah;
        this.hargaSatuan = hargaSatuan;
    }

    @Override
    public double hitungBiaya() {
        this.totalHarga = jumlah * hargaSatuan;
        return totalHarga;
    }

    @Override public String getTipe() { return "satuan"; }

    @Override
    public String getDetail() {
        return String.format("%s x %d", jenisBarang, jumlah);
    }

    @Override
    public double getHargaSatuan() { return hargaSatuan; }

    public String getJenisBarang() { return jenisBarang; }
    public int getJumlah() { return jumlah; }
}
