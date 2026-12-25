package servlets;

import dao.PelangganDAO;
import dao.PembayaranDAO;
import dao.PesananDAO;
import exception.PembayaranTidakValidException;
import exception.PesananTidakDitemukanException;
import model.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/pembayaran")
public class PembayaranServlet extends HttpServlet {
    private final PembayaranDAO pembayaranDAO = new PembayaranDAO();
    private final PesananDAO pesananDAO = new PesananDAO();
    private final PelangganDAO pelangganDAO = new PelangganDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String aksi = req.getParameter("aksi");

        if ("struk".equals(aksi)) {
            String id = req.getParameter("id");
            try {
                PesananLaundry p = pesananDAO.findById(id);
                if (p == null) {
                    throw new PesananTidakDitemukanException(id);
                }
                req.setAttribute("pesanan", p);
                req.setAttribute("pelanggan", pelangganDAO.findById(p.getIdPelanggan()));
                req.setAttribute("pembayaran", pembayaranDAO.findByPesanan(id));
            } catch (Exception e) {
                req.setAttribute("error", e.getMessage());
            }
            req.getRequestDispatcher("/struk.jsp").forward(req, resp);
            return;
        }

        String idLangsung = req.getParameter("id");
        if (idLangsung != null && !idLangsung.isEmpty()) {
            try {
                PesananLaundry p = pesananDAO.findById(idLangsung);
                if (p == null) {
                    throw new PesananTidakDitemukanException(idLangsung);
                }
                if (p.isLunas()) {
                    throw new PembayaranTidakValidException(
                        "Invoice " + idLangsung + " sudah lunas dan tidak dapat dibayar lagi.");
                }
                req.setAttribute("pesananCari", p);
                req.setAttribute("pelangganCari", pelangganDAO.findById(p.getIdPelanggan()));
            } catch (Exception e) {
                req.setAttribute("error", e.getMessage());
            }
        }

        if ("cariInvoice".equals(aksi)) {
            String invoice = req.getParameter("kodeInvoice");
            try {
                PesananLaundry p = pesananDAO.findByInvoice(invoice);
                if (p == null) {
                    throw new PesananTidakDitemukanException(invoice);
                }
                if (p.isLunas()) {
                    throw new PembayaranTidakValidException(
                        "Invoice " + invoice + " sudah lunas dan tidak dapat dibayar lagi.");
                }
                req.setAttribute("pesananCari", p);
                req.setAttribute("pelangganCari", pelangganDAO.findById(p.getIdPelanggan()));
            } catch (Exception e) {
                req.setAttribute("error", e.getMessage());
            }
        }

        HttpSession session = req.getSession(false);
        if (session != null) {
            Object flash = session.getAttribute("flashSuccess");
            Object flashInv = session.getAttribute("flashInvoice");
            if (flash != null) {
                req.setAttribute("success", flash.toString());
                req.setAttribute("lastInvoice", flashInv != null ? flashInv.toString() : null);
                session.removeAttribute("flashSuccess");
                session.removeAttribute("flashInvoice");
            }
        }

        req.setAttribute("activeMenu", "pembayaran");
        try {
            req.setAttribute("list", pesananDAO.findSelesaiBelumLunas());
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
        }
        req.getRequestDispatcher("/pembayaran.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String aksi = req.getParameter("aksi");
        try {
            if ("cariInvoice".equals(aksi)) {
                String invoice = req.getParameter("kodeInvoice");
                PesananLaundry p = pesananDAO.findByInvoice(invoice);
                if (p == null) {
                    throw new PesananTidakDitemukanException(invoice);
                }
                if (p.isLunas()) {
                    throw new PembayaranTidakValidException(
                        "Invoice " + invoice + " sudah lunas dan tidak dapat dibayar lagi.");
                }
                req.setAttribute("pesananCari", p);
                req.setAttribute("pelangganCari", pelangganDAO.findById(p.getIdPelanggan()));
                req.setAttribute("activeMenu", "pembayaran");
                req.setAttribute("list", pesananDAO.findSelesaiBelumLunas());
                req.getRequestDispatcher("/pembayaran.jsp").forward(req, resp);
                return;
            }

            if ("bayarAmbil".equals(aksi)) {
                String idPesanan = req.getParameter("idPesanan");
                double jumlah = parseDouble(req.getParameter("jumlahBayar"));
                String metode = req.getParameter("metode");

                PesananLaundry p = pesananDAO.findById(idPesanan);
                if (p == null) {
                    throw new PesananTidakDitemukanException(idPesanan);
                }
                if (p.isLunas()) {
                    throw new PembayaranTidakValidException(
                        "Pesanan " + idPesanan + " sudah lunas, tidak dapat dibayar lagi.");
                }

                double total = p.getTotalBiaya();
                if (jumlah < total) {
                    req.setAttribute("pesananCari", p);
                    req.setAttribute("pelangganCari", pelangganDAO.findById(p.getIdPelanggan()));
                    throw new PembayaranTidakValidException(String.format(
                        "Uang kurang! Total tagihan Rp %.0f, jumlah bayar Rp %.0f",
                        total, jumlah));
                }

                MetodePembayaran m = "tunai".equalsIgnoreCase(metode)
                    ? new PembayaranTunai() : new PembayaranNonTunai();
                if (!m.prosesPembayaran(jumlah)) {
                    throw new PembayaranTidakValidException("Jumlah bayar harus lebih dari 0.");
                }

                Pembayaran pb = new Pembayaran();
                pb.setIdPembayaran(pembayaranDAO.generateIdPembayaran());
                pb.setIdPesanan(idPesanan);
                pb.setJumlahBayar(jumlah);
                pb.setMetode(m);
                pb.setStatusPembayaran(StatusPembayaran.SUDAH_LUNAS);
                pb.setTanggalBayar(LocalDate.now().toString());
                pembayaranDAO.insert(pb);

                pesananDAO.updateStatusPembayaran(idPesanan, StatusPembayaran.SUDAH_LUNAS.getLabel());
                pesananDAO.updateTanggalKeluar(idPesanan, LocalDate.now().toString());

                req.getSession().setAttribute("flashSuccess",
                    "Pembayaran berhasil untuk invoice " + idPesanan + ".");
                req.getSession().setAttribute("flashInvoice", idPesanan);

                resp.sendRedirect("pembayaran");
                return;
            }

        } catch (PesananTidakDitemukanException | PembayaranTidakValidException e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("activeMenu", "pembayaran");
            try {
                req.setAttribute("list", pesananDAO.findSelesaiBelumLunas());
            } catch (Exception ignored) {}
            req.getRequestDispatcher("/pembayaran.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", "Terjadi kesalahan sistem: " + e.getMessage());
            req.setAttribute("activeMenu", "pembayaran");
            try {
                req.setAttribute("list", pesananDAO.findSelesaiBelumLunas());
            } catch (Exception ignored) {}
            req.getRequestDispatcher("/pembayaran.jsp").forward(req, resp);
        }
    }

    private double parseDouble(String val) {
        try { return (val != null && !val.isEmpty()) ? Double.parseDouble(val) : 0; }
        catch (NumberFormatException e) { return 0; }
    }
}
