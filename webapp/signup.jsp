<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>新規登録 | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css">
</head>
<body>
    <div class="auth-shell">
        <aside class="brand-panel">
            <div class="brand-badge">🚀</div>
            <h1>Boar<span>BANANA</span></h1>
            <p class="lead">新しいプロジェクトを立ち上げる準備ができました。チームメンバーと一緒に、アイデアを形にしていきましょう。</p>
            <ul class="feature-list">
                <li><span class="icon">✓</span> すぐに始められるメンバー招待</li>
                <li><span class="icon">✓</span> 開発進行状況の可視化</li>
                <li><span class="icon">✓</span> 共同作業のための共有スペース</li>
            </ul>
        </aside>

        <main class="auth-panel">
            <div class="auth-card">
                <p class="eyebrow">JOIN US</p>
                <h2>新規登録</h2>

                <%
                    String signupMessage = (String) request.getAttribute("signupMessage");
                    String signupMessageType = (String) request.getAttribute("signupMessageType");
                    if (signupMessage != null && !signupMessage.isEmpty()) {
                %>
                    <div class="message <%= "error".equals(signupMessageType) ? "error" : "success" %>"><%= signupMessage %></div>
                <% } %>

                <form class="auth-form" action="${pageContext.request.contextPath}/auth" method="post">
                    <input type="hidden" name="action" value="signup">

                    <div class="field">
                        <label for="username">ユーザー名</label>
                        <input id="username" name="username" type="text" placeholder="例：banana_dev" required>
                    </div>

                    <div class="field">
                        <label for="signup-email">メールアドレス</label>
                        <input id="signup-email" name="email" type="email" placeholder="example@boarbanana.jp" required>
                    </div>

                    <div class="field">
                        <label for="signup-password">パスワード</label>
                        <input id="signup-password" name="password" type="password" placeholder="8文字以上" required>
                    </div>

                    <div class="field">
                        <label for="confirmPassword">パスワード確認</label>
                        <input id="confirmPassword" name="confirmPassword" type="password" placeholder="もう一度入力してください" required>
                    </div>

                    <button class="primary-btn" type="submit">アカウントを作成</button>
                </form>

                <div class="switch">
                    すでにアカウントをお持ちの方は <a href="${pageContext.request.contextPath}/login.jsp">ログイン</a>
                </div>
            </div>
        </main>
    </div>
</body>
</html>