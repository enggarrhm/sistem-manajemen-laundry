package model;

import exception.InputTidakValidException;

public class LaundryKiloan extends LayananLaundry {
    private double jumlahBerat;
    private static final double HARGA_PER_KG = 7000;

    public LaundryKiloan(String namaPaket, double jumlahBerat) {
        super(namaPaket);
        if (jumlahBerat <= 0) throw new InputTidakValidException("Berat kiloan harus > 0");
        this.jumlahBerat = jumlahBerat;
    }

    @Override
    public double hitungBiaya() {
        this.totalHarga = jumlahBerat * HARGA_PER_KG;
        return totalHarga;
    }

    @Override public String getTipe() { return "kiloan"; }

    @Override
    public String getDetail() {
        return String.format("%s kg", jumlahBerat);
    }

    @Override
    public double getHargaSatuan() { return HARGA_PER_KG; }

    public double getJumlahBerat() { return jumlahBerat; }
}