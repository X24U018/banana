<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="boarbanana.dao.BoarBANANADAO" %>
<%@ page import="boarbanana.dto.BoarBANANADTO" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>プロフィール | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .profile-wrapper {
            max-width: 980px;
            margin: 48px auto;
            padding: 24px;
        }
        .profile-card {
            background: rgba(21, 31, 45, 0.95);
            border: 1px solid #2b3a4d;
            border-radius: 20px;
            padding: 32px;
        }
        .profile-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 24px;
            border-bottom: 1px solid #2b3a4d;
            padding-bottom: 22px;
            margin-bottom: 24px;
        }
        .profile-user {
            display: flex;
            align-items: center;
            gap: 18px;
        }
        .avatar {
            width: 72px;
            height: 72px;
            border-radius: 18px;
            background: linear-gradient(135deg, #f4d35e, #66c5f4);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            font-weight: 800;
            color: #101722;
        }
        .profile-meta h1 {
            margin: 0 0 6px;
            font-size: 2rem;
        }
        .profile-meta p {
            margin: 0;
            color: #a9bad0;
        }
        .primary-btn {
            border: 0;
            background: #e9e65b;
            color: #142027;
            border-radius: 8px;
            padding: 12px 18px;
            font-weight: 800;
            cursor: pointer;
        }
        .profile-grid {
            display: grid;
            grid-template-columns: 1.2fr 0.8fr;
            gap: 28px;
        }
        .panel {
            background: rgba(11, 17, 27, 0.9);
            border: 1px solid #2d3a4d;
            border-radius: 16px;
            padding: 22px;
        }
        .panel h2 {
            margin-top: 0;
            font-size: 1.1rem;
        }
        .info-list {
            display: grid;
            gap: 14px;
            color: #dfeaf8;
        }
        .field {
            display: grid;
            gap: 8px;
            margin-top: 12px;
        }
        .field label {
            color: #bfcadc;
            font-weight: 700;
        }
        .field input,
        .field textarea {
            width: 100%;
            background: rgba(255,255,255,0.02);
            border: 1px solid #364a62;
            border-radius: 10px;
            color: #edf3fc;
            padding: 12px 14px;
            font: inherit;
        }
        .field textarea {
            min-height: 140px;
            resize: vertical;
        }
        .message {
            margin-bottom: 16px;
            padding: 12px 14px;
            border-radius: 10px;
            font-size: 0.92rem;
        }
        .message.error { background: rgba(255,125,125,0.1); color: #ffd0d0; }
        .message.success { background: rgba(99,229,183,0.1); color: #dffef2; }
        @media (max-width: 768px) {
            .profile-grid { grid-template-columns: 1fr; }
            .profile-header { flex-direction: column; align-items: flex-start; }
        }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a class="active" href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a href="${pageContext.request.contextPath}/logout">ログアウト</a>
            </nav>
            <div class="header-actions">
                <span class="account-icon">●</span>
                <span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span>
            </div>
        </div>
    </header>

    <div class="profile-wrapper">
        <div class="profile-card">
            <div class="profile-header">
                <div class="profile-user">
                    <div class="avatar">B</div>
                    <div class="profile-meta">
                        <h1>
                            <%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %>
                        </h1>
                        <p>
                            <%= session.getAttribute("loginUser") != null ? session.getAttribute("loginUser") : "未ログイン" %>
                        </p>
                    </div>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="primary-btn">ログアウト</a>
            </div>

            <div class="profile-grid">
                <div class="panel">
                    <h2>プロフィール情報</h2>
                    <%
                        String profileMessage = (String) request.getAttribute("profileMessage");
                        String profileMessageType = (String) request.getAttribute("profileMessageType");
                        if (profileMessage != null && !profileMessage.isEmpty()) {
                    %>
                        <div class="message <%= "error".equals(profileMessageType) ? "error" : "success" %>"><%= profileMessage %></div>
                    <% }
                        String loginUser = (String) session.getAttribute("loginUser");
                        BoarBANANADTO currentUser = loginUser == null ? null : BoarBANANADAO.findByEmail(loginUser);
                    %>

                    <form action="${pageContext.request.contextPath}/profile" method="post">
                        <div class="field">
                            <label for="username">ユーザー名</label>
                            <input id="username" name="username" type="text" value="<%= currentUser != null ? currentUser.getUsername() : "" %>">
                        </div>
                        <div class="field">
                            <label for="bio">自己紹介</label>
                            <textarea id="bio" name="bio"><%= currentUser != null ? currentUser.getBio() : "" %></textarea>
                        </div>
                        <div class="field" style="margin-top: 18px;">
                            <button class="primary-btn" type="submit">保存する</button>
                        </div>
                    </form>
                </div>

                <div class="panel">
                    <h2>アカウント情報</h2>
                    <div class="info-list">
                        <div><strong>メールアドレス</strong><br><span><%= loginUser != null ? loginUser : "未ログイン" %></span></div>
                        <div><strong>ステータス</strong><br><span>アクティブ</span></div>
                        <div><strong>会員種別</strong><br><span>標準ユーザー</span></div>
                        <div><strong>登録日</strong><br><span><%= currentUser != null && currentUser.getCreatedAt() != null ? currentUser.getCreatedAt().toLocalDate() : "-" %></span></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
