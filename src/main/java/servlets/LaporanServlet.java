package servlets;

import dao.PembayaranDAO;
import model.LaporanKeuangan;
import model.Pembayaran;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.text.NumberFormat;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

@WebServlet("/laporan")
public class LaporanServlet extends HttpServlet {
    private final PembayaranDAO dao = new PembayaranDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String mulai = req.getParameter("mulai");
        String akhir = req.getParameter("akhir");
        String metode = req.getParameter("metode");
        String export = req.getParameter("export");

        if (mulai == null) mulai = "";
        if (akhir == null) akhir = "";
        if (metode == null || metode.isEmpty()) metode = "semua";

        try {
            List<Pembayaran> allList = dao.findLunasSelesai(mulai, akhir);

            double totalTunai = 0, totalNonTunai = 0;
            int countTunai = 0, countNonTunai = 0;
            for (Pembayaran pb : allList) {
                if ("Tunai".equalsIgnoreCase(pb.getMetode().getNamaMetode())) {
                    totalTunai += pb.getJumlahBayar();
                    countTunai++;
                } else {
                    totalNonTunai += pb.getJumlahBayar();
                    countNonTunai++;
                }
            }

            List<Pembayaran> list = new ArrayList<>();
            for (Pembayaran pb : allList) {
                boolean isTunai = "Tunai".equalsIgnoreCase(pb.getMetode().getNamaMetode());
                if ("semua".equalsIgnoreCase(metode)
                        || ("tunai".equalsIgnoreCase(metode) && isTunai)
                        || ("nontunai".equalsIgnoreCase(metode) && !isTunai)) {
                    list.add(pb);
                }
            }

            double total = 0;
            for (Pembayaran pb : list) total += pb.getJumlahBayar();

            String labelPeriode;
            if (mulai.isEmpty() && akhir.isEmpty()) {
                labelPeriode = "Semua Periode";
            } else if (mulai.isEmpty()) {
                labelPeriode = "s/d " + akhir;
            } else if (akhir.isEmpty()) {
                labelPeriode = "sejak " + mulai;
            } else {
                labelPeriode = mulai + " s/d " + akhir;
            }

            // ===== EXPORT EXCEL =====
            if ("xls".equalsIgnoreCase(export)) {
                resp.setContentType("application/vnd.ms-excel;charset=UTF-8");

                String namaPeriode;
                if (mulai.isEmpty() && akhir.isEmpty()) {
                    namaPeriode = "Semua_Periode";
                } else if (mulai.isEmpty()) {
                    namaPeriode = "sd_" + akhir;
                } else if (akhir.isEmpty()) {
                    namaPeriode = "sejak_" + mulai;
                } else if (mulai.equals(akhir)) {
                    namaPeriode = mulai;
                } else {
                    namaPeriode = mulai + "_sd_" + akhir;
                }
                String namaMetode = "semua".equalsIgnoreCase(metode) ? "" : "_" + metode;
                String filename = "Laporan_Pendapatan_" + namaPeriode + namaMetode + ".xls";
                resp.setHeader("Content-Disposition", "attachment; filename=\"" + filename + "\"");

                String labelPeriodePanjang = formatPeriodePanjang(mulai, akhir);
                String B = "border:0.5pt solid #999;";

                StringBuilder sb = new StringBuilder();
                sb.append("<html><head><meta charset='UTF-8'></head><body>");
                sb.append("<table cellspacing='0' cellpadding='4' style='border-collapse:collapse;'>");

                sb.append("<tr><td colspan='8' style='border:none; text-align:center; font-size:12pt; font-weight:bold;'>LAPORAN PENDAPATAN</td></tr>");
                sb.append("<tr><td colspan='8' style='border:none; text-align:center;'>Periode: ")
                  .append(labelPeriodePanjang)
                  .append("</td></tr>");
                if (!"semua".equalsIgnoreCase(metode)) {
                    sb.append("<tr><td colspan='8' style='border:none; text-align:center;'>Metode: ")
                      .append(metode).append("</td></tr>");
                }
                sb.append("<tr><td colspan='8' style='border:none; height:6px;'></td></tr>");

                sb.append("<thead><tr>")
                  .append("<th style='").append(B).append("'>ID Pembayaran</th>")
                  .append("<th style='").append(B).append("'>Invoice</th>")
                  .append("<th style='").append(B).append("'>Tanggal Bayar</th>")
                  .append("<th style='").append(B).append("'>Pelanggan</th>")
                  .append("<th style='").append(B).append("'>No HP</th>")
                  .append("<th style='").append(B).append("'>Detail Layanan</th>")
                  .append("<th style='").append(B).append("'>Metode</th>")
                  .append("<th style='").append(B).append("'>Total</th>")
                  .append("</tr></thead><tbody>");

                for (Pembayaran pb : list) {
                    sb.append("<tr>")
                      .append("<td style='").append(B).append("'>").append(pb.getIdPembayaran()).append("</td>")
                      .append("<td style='").append(B).append("'>").append(pb.getIdPesanan()).append("</td>")
                      .append("<td style='").append(B).append("'>").append(pb.getTanggalBayar()).append("</td>")
                      .append("<td style='").append(B).append("'>").append(pb.getNamaPelanggan() == null ? "-" : pb.getNamaPelanggan()).append("</td>")
                      .append("<td style='").append(B).append("'>").append(pb.getNoHP() == null ? "-" : pb.getNoHP()).append("</td>")
                      .append("<td style='").append(B).append("'>").append(pb.getDetailLayanan() == null ? "-" : pb.getDetailLayanan()).append("</td>")
                      .append("<td style='").append(B).append("'>").append(pb.getMetode().getNamaMetode()).append("</td>")
                      .append("<td style='").append(B).append(" text-align:right;'>").append(formatRupiah(pb.getJumlahBayar())).append("</td>")
                      .append("</tr>");
                }
                sb.append("<tr>")
                  .append("<td colspan='7' style='").append(B).append(" text-align:right; font-weight:bold;'>Grand Total</td>")
                  .append("<td style='").append(B).append(" text-align:right; font-weight:bold;'>").append(formatRupiah(total)).append("</td>")
                  .append("</tr>");
                sb.append("</tbody></table>");
                sb.append("</body></html>");

                resp.getWriter().write(sb.toString());
                return;
            }

            LaporanKeuangan lap = new LaporanKeuangan(labelPeriode, total);
            req.setAttribute("laporan", lap);
            req.setAttribute("pembayaranList", list);
            req.setAttribute("totalTunai", totalTunai);
            req.setAttribute("countTunai", countTunai);
            req.setAttribute("totalNonTunai", totalNonTunai);
            req.setAttribute("countNonTunai", countNonTunai);
            req.setAttribute("mulai", mulai);
            req.setAttribute("akhir", akhir);
            req.setAttribute("metode", metode);
            req.setAttribute("activeMenu", "laporan");
            req.getRequestDispatcher("/laporan.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("activeMenu", "laporan");
            req.getRequestDispatcher("/laporan.jsp").forward(req, resp);
        }
    }

    private String formatPeriodePanjang(String mulai, String akhir) {
        if (mulai.isEmpty() && akhir.isEmpty()) return "Semua Periode";
        if (mulai.isEmpty()) return "s/d " + formatTanggalIndo(akhir);
        if (akhir.isEmpty()) return "sejak " + formatTanggalIndo(mulai);
        return formatTanggalIndo(mulai) + " s/d " + formatTanggalIndo(akhir);
    }

    private String formatTanggalIndo(String tgl) {
        try {
            LocalDate d = LocalDate.parse(tgl);
            String[] bulan = {"Januari","Februari","Maret","April","Mei","Juni",
                              "Juli","Agustus","September","Oktober","November","Desember"};
            return String.format("%02d %s %d", d.getDayOfMonth(), bulan[d.getMonthValue()-1], d.getYear());
        } catch (Exception e) {
            return tgl;
        }
    }

    private String formatRupiah(double angka) {
        NumberFormat nf = NumberFormat.getInstance(new Locale("id", "ID"));
        nf.setMaximumFractionDigits(0);
        return "Rp" + nf.format(angka);
    }
}
