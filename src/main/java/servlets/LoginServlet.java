package servlets;

import dao.KasirDAO;
import model.Kasir;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String u = req.getParameter("username");
        String p = req.getParameter("password");
        try {
            Kasir kasir = new KasirDAO().findByUsername(u);
            if (kasir != null && kasir.login(u, p)) {
                HttpSession session = req.getSession();
                session.setAttribute("kasir", kasir);
                resp.sendRedirect("dashboard");
                return;
            }
        } catch (Exception e) {
            req.setAttribute("error", "Error: " + e.getMessage());
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }
        req.setAttribute("error", "Username atau password salah");
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }
}