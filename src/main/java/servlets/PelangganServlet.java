package servlets;

import dao.PelangganDAO;
import model.Pelanggan;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/pelanggan")
public class PelangganServlet extends HttpServlet {
    private final PelangganDAO dao = new PelangganDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String aksi = req.getParameter("aksi");
        try {
            if ("hapus".equals(aksi)) {
                try {
                    dao.delete(req.getParameter("id"));
                } catch (java.sql.SQLException e) {
                    String msg = e.getMessage() != null ? e.getMessage().toLowerCase() : "";
                    if (msg.contains("foreign key") || msg.contains("constraint")) {
                        req.setAttribute("error",
                                "Maaf, data pelanggan tidak dapat dihapus karena masih memiliki transaksi.");
                    } else {
                        req.setAttribute("error", "Gagal menghapus pelanggan: " + e.getMessage());
                    }
                    req.setAttribute("list", dao.findAll());
                    req.setAttribute("activeMenu", "pelanggan");
                    req.getRequestDispatcher("/pelanggan.jsp").forward(req, resp);
                    return;
                }
                resp.sendRedirect("pelanggan");
                return;
            }
            if ("edit".equals(aksi)) {
                Pelanggan p = dao.findById(req.getParameter("id"));
                req.setAttribute("edit", p);
            }
            req.setAttribute("list", dao.findAll());
            req.setAttribute("activeMenu", "pelanggan");
            req.getRequestDispatcher("/pelanggan.jsp").forward(req, resp);
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            try {
                req.setAttribute("list", dao.findAll());
            } catch (Exception ex) {
            }
            req.setAttribute("activeMenu", "pelanggan");
            req.getRequestDispatcher("/pelanggan.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String aksi = req.getParameter("aksi");
        try {
            if ("update".equals(aksi)) {
                Pelanggan p = new Pelanggan(
                        req.getParameter("idPelanggan"),
                        req.getParameter("namaPelanggan"),
                        req.getParameter("noHP"),
                        req.getParameter("alamat"));
                dao.update(p);
            } else {
                String newId = dao.generateId();
                Pelanggan p = new Pelanggan(
                        newId,
                        req.getParameter("namaPelanggan"),
                        req.getParameter("noHP"),
                        req.getParameter("alamat"));
                dao.insert(p);
            }
            resp.sendRedirect("pelanggan");
        } catch (Exception e) {
            req.setAttribute("error", e.getMessage());
            try {
                req.setAttribute("list", dao.findAll());
            } catch (Exception ex) {
            }
            req.setAttribute("activeMenu", "pelanggan");
            req.getRequestDispatcher("/pelanggan.jsp").forward(req, resp);
        }
    }
}
