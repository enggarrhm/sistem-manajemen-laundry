package servlets;

import dao.PelangganDAO;
import dao.PesananDAO;
import exception.InputTidakValidException;
import model.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/pesanan")
public class PesananServlet extends HttpServlet {
    private final PesananDAO dao = new PesananDAO();
    private final PelangganDAO pelangganDAO = new PelangganDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String aksi = req.getParameter("aksi");
        try {
            if ("hapus".equals(aksi)) {
                dao.delete(req.getParameter("id"));
                resp.sendRedirect("pesanan");
                return;
            }
            if ("status".equals(aksi)) {
                PesananLaundry p = dao.findById(req.getParameter("id"));
                p.ubahStatus(StatusLaundry.fromString(req.getParameter("status")));
                dao.updateStatus(p.getIdPesanan(), p.getStatusLaundry().getLabel());
                resp.sendRedirect("pesanan");
                return;
            }
            if ("nota".equals(aksi)) {
                PesananLaundry p = dao.findById(req.getParameter("id"));
                req.setAttribute("pesanan", p);
                if (p != null) {
                    req.setAttribute("pelanggan", pelangganDAO.findById(p.getIdPelanggan()));
                }
                req.getRequestDispatcher("/nota.jsp").forward(req, resp);
                return;
            }

            String filterStatus = req.getParameter("status");
            if (filterStatus == null || filterStatus.isEmpty()) filterStatus = "semua";

            if ("semua".equals(filterStatus)) {
                req.setAttribute("list", dao.findBelumDiambil());
            } else {
                req.setAttribute("list", dao.findByStatusBelumDiambil(filterStatus));
            }
            req.setAttribute("filterStatus", filterStatus);
            req.setAttribute("pelangganList", pelangganDAO.findAll());
            req.setAttribute("activeMenu", "pesanan");
            req.getRequestDispatcher("/pesanan.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("activeMenu", "pesanan");
            req.getRequestDispatcher("/pesanan.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            PesananLaundry p = new PesananLaundry();
            String invoice = dao.generateInvoice();
            p.setIdPesanan(invoice);
            p.setIdPelanggan(req.getParameter("idPelanggan"));
            p.setTanggalMasuk(LocalDate.now().toString());
            p.setEstimasiSelesai(req.getParameter("estimasiSelesai"));
            p.catatLaundryMasuk();

            String[] tipes = req.getParameterValues("tipe");
            String[] berats = req.getParameterValues("berat");
            String[] jenisBarangs = req.getParameterValues("jenisBarang");
            String[] jumlahs = req.getParameterValues("jumlah");
            String[] hargaSatuans = req.getParameterValues("hargaSatuan");

            if (tipes == null || tipes.length == 0)
                throw new InputTidakValidException("Minimal satu item layanan harus diisi");

            for (int i = 0; i < tipes.length; i++) {
                if ("kiloan".equals(tipes[i])) {
                    double berat = parseDoubleArr(berats, i);
                    if (berat <= 0)
                        throw new InputTidakValidException("Berat kiloan harus > 0");
                    p.getDaftarPaket().add(new LaundryKiloan("Kiloan", berat));
                } else {
                    String barang = (jenisBarangs != null && i < jenisBarangs.length) ? jenisBarangs[i] : "";
                    int jml = parseIntArr(jumlahs, i);
                    double harga = parseDoubleArr(hargaSatuans, i);
                    if (harga <= 0) harga = 15000;
                    p.getDaftarPaket().add(new LaundrySatuan("Satuan", barang, jml, harga));
                }
            }

            p.hitungTotalBiaya();
            dao.insert(p);

            req.setAttribute("pesananBaru", p);
            req.setAttribute("filterStatus", "semua");
            req.setAttribute("list", dao.findBelumDiambil());
            req.setAttribute("pelangganList", pelangganDAO.findAll());
            req.setAttribute("activeMenu", "pesanan");
            req.getRequestDispatcher("/pesanan.jsp").forward(req, resp);

        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            req.setAttribute("activeMenu", "pesanan");
            try {
                req.setAttribute("list", dao.findBelumDiambil());
                req.setAttribute("pelangganList", pelangganDAO.findAll());
            } catch (Exception ignored) {}
            req.getRequestDispatcher("/pesanan.jsp").forward(req, resp);
        }
    }

    private double parseDoubleArr(String[] arr, int i) {
        try {
            return (arr != null && i < arr.length && arr[i] != null && !arr[i].isEmpty())
                ? Double.parseDouble(arr[i]) : 0;
        } catch (NumberFormatException e) { return 0; }
    }

    private int parseIntArr(String[] arr, int i) {
        try {
            return (arr != null && i < arr.length && arr[i] != null && !arr[i].isEmpty())
                ? Integer.parseInt(arr[i]) : 0;
        } catch (NumberFormatException e) { return 0; }
    }
}
