
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>ログイン | Boar-BANANA</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/auth.css">
</head>

<body>
    <div class="auth-shell">

        <aside class="brand-panel">
            <div class="brand-badge">🍌</div>

            <h1>Boar<span>BANANA</span></h1>

            <p class="lead">
                チームでゲームを企画し、開発し、
                共有するためのコミュニティプラットフォームです。
                ログインしてプロジェクトを進めましょう。
            </p>

            <ul class="feature-list">
                <li>
                    <span class="icon">✓</span>
                    チーム向けのタスク管理
                </li>
                <li>
                    <span class="icon">✓</span>
                    ストアとプロジェクトの管理
                </li>
                <li>
                    <span class="icon">✓</span>
                    開発メモや連携の共有
                </li>
            </ul>
        </aside>

        <main class="auth-panel">
            <div class="auth-card">

                <p class="eyebrow">WELCOME BACK</p>
                <h2>ログイン</h2>

                <%
                    String loginMessage =
                        (String) request.getAttribute("loginMessage");

                    String loginMessageType =
                        (String) request.getAttribute("loginMessageType");

                    if (loginMessage != null
                            && !loginMessage.isEmpty()) {

                        String safeMessage = loginMessage
                            .replace("&", "&amp;")
                            .replace("<", "&lt;")
                            .replace(">", "&gt;")
                            .replace("\"", "&quot;")
                            .replace("'", "&#39;");
                %>

                <div class="message <%= "error".equals(loginMessageType)
                        ? "error" : "success" %>">
                    <%= safeMessage %>
                </div>

                <%
                    }
                %>

                <form class="auth-form"
                      action="${pageContext.request.contextPath}/auth"
                      method="post">

                    <input type="hidden"
                           name="action"
                           value="login">

                    <div class="field">
                        <label for="email">
                            メールアドレス
                        </label>

                        <input id="email"
                               name="email"
                               type="email"
                               placeholder="admin@boarbanana.jp"
                               required>
                    </div>

                    <div class="field">
                        <label for="password">
                            パスワード
                        </label>

                        <input id="password"
                               name="password"
                               type="password"
                               placeholder="パスワードを入力"
                               required>
                    </div>

                    <div class="form-row">
                        <label class="checkbox">
                            <input type="checkbox"
                                   name="remember"
                                   value="on">

                            <span>ログイン状態を保持</span>
                        </label>

                        <a href="#" class="link-btn">
                            パスワードを忘れた
                        </a>
                    </div>

                    <button class="primary-btn"
                            type="submit">
                        ログイン
                    </button>
                </form>

                <div class="switch">
                    アカウントをお持ちでない方は
                    <a href="${pageContext.request.contextPath}/signup.jsp">
                        新規登録
                    </a>
                </div>

            </div>
        </main>

    </div>
</body>
</html>
