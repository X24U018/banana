package boarbanana.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import boarbanana.dao.BoarBANANADAO;
import boarbanana.dto.BoarBANANADTO;
import boarbanana.util.BoarBNANAUtil;

@WebServlet(urlPatterns = { "/profile" })
public class ProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loginUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loginUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String email = (String) session.getAttribute("loginUser");
        String username = BoarBNANAUtil.trim(request.getParameter("username"));
        String bio = BoarBNANAUtil.trim(request.getParameter("bio"));

        if (username.isEmpty()) {
            request.setAttribute("profileMessage", "ユーザー名を入力してください。");
            request.setAttribute("profileMessageType", "error");
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
            return;
        }

        BoarBANANADTO updated = BoarBANANADAO.updateUserProfile(email, username, bio);
        if (updated == null) {
            request.setAttribute("profileMessage", "プロフィールの更新に失敗しました。");
            request.setAttribute("profileMessageType", "error");
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
            return;
        }

        session.setAttribute("loginUserName", updated.getUsername());
        request.setAttribute("profileMessage", "プロフィールを更新しました。");
        request.setAttribute("profileMessageType", "success");
        request.getRequestDispatcher("/profile.jsp").forward(request, response);
    }
}
