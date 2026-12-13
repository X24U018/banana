package boarbanana.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import boarbanana.util.StoreCatalog;
import boarbanana.util.StoreCatalog.GameItem;

@WebServlet(urlPatterns = { "/store-detail" })
public class StoreServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String gameIdParam = request.getParameter("id");
        if (gameIdParam == null || gameIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/store.jsp");
            return;
        }

        try {
            int gameId = Integer.parseInt(gameIdParam);
            GameItem game = StoreCatalog.findById(gameId);
            if (game == null) {
                response.sendRedirect(request.getContextPath() + "/store.jsp");
                return;
            }

            request.setAttribute("game", game);
            request.getRequestDispatcher("/detail.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/store.jsp");
        }
    }
}
