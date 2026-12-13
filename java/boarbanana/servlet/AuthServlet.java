package boarbanana.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import boarbanana.dao.BoarBANANADAO;
import boarbanana.dto.BoarBANANADTO;
import boarbanana.util.BoarBNANAUtil;

@WebServlet(urlPatterns = { "/auth" })
public class AuthServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = BoarBNANAUtil.trim(request.getParameter("action"));

        if ("signup".equals(action)) {
            handleSignup(request, response);
            return;
        }

        handleLogin(request, response);
    }

    private void handleLogin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = BoarBNANAUtil.trim(request.getParameter("email"));
        String password = BoarBNANAUtil.trim(request.getParameter("password"));

        if (BoarBNANAUtil.isEmpty(email) || BoarBNANAUtil.isEmpty(password)) {
            request.setAttribute("loginMessage", "メールアドレスとパスワードを入力してください。");
            request.setAttribute("loginMessageType", "error");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        BoarBANANADTO user = BoarBANANADAO.findByEmail(email);
        if (user == null || !password.equals(user.getPassword())) {
            request.setAttribute("loginMessage", "ログインに失敗しました。入力内容を確認してください。");
            request.setAttribute("loginMessageType", "error");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        request.getSession().setAttribute("loginUser", user.getEmail());
        request.getSession().setAttribute("loginUserName", user.getUsername());
        response.sendRedirect(request.getContextPath() + "/store.jsp");
    }

    private void handleSignup(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = BoarBNANAUtil.trim(request.getParameter("username"));
        String email = BoarBNANAUtil.trim(request.getParameter("email"));
        String password = BoarBNANAUtil.trim(request.getParameter("password"));
        String confirmPassword = BoarBNANAUtil.trim(request.getParameter("confirmPassword"));

        if (username.isEmpty() || email.isEmpty() || password.isEmpty() || confirmPassword.isEmpty()) {
            request.setAttribute("signupMessage", "全ての項目を入力してください。");
            request.setAttribute("signupMessageType", "error");
            request.getRequestDispatcher("/signup.jsp").forward(request, response);
            return;
        }

        if (!BoarBNANAUtil.isValidEmail(email)) {
            request.setAttribute("signupMessage", "正しいメールアドレスを入力してください。");
            request.setAttribute("signupMessageType", "error");
            request.getRequestDispatcher("/signup.jsp").forward(request, response);
            return;
        }

        if (BoarBANANADAO.existsEmail(email)) {
            request.setAttribute("signupMessage", "このメールアドレスは既に登録されています。");
            request.setAttribute("signupMessageType", "error");
            request.getRequestDispatcher("/signup.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("signupMessage", "パスワードが一致しません。もう一度入力してください。");
            request.setAttribute("signupMessageType", "error");
            request.getRequestDispatcher("/signup.jsp").forward(request, response);
            return;
        }

        if (password.length() < 8) {
            request.setAttribute("signupMessage", "パスワードは8文字以上で入力してください。");
            request.setAttribute("signupMessageType", "error");
            request.getRequestDispatcher("/signup.jsp").forward(request, response);
            return;
        }

        BoarBANANADTO newUser = new BoarBANANADTO(username, email, password);
        BoarBANANADAO.saveUser(newUser);

        request.setAttribute("signupMessage", "仮登録が完了しました。ログインしてください。");
        request.setAttribute("signupMessageType", "success");
        request.getRequestDispatcher("/signup.jsp").forward(request, response);
    }
}