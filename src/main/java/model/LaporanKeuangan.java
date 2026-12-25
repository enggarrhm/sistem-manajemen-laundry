package model;

public class LaporanKeuangan {
    private String periode;
    private double totalPendapatan;

    public LaporanKeuangan(String periode, double totalPendapatan) {
        this.periode = periode;
        this.totalPendapatan = totalPendapatan;
    }

    public String getPeriode() { return periode; }
    public double getTotalPendapatan() { return totalPendapatan; }
}
