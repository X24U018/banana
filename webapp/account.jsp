<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>アカウント詳細 | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .shell { max-width: 1100px; margin: 48px auto; padding: 24px; }
        .panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        .box { background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius: 12px; padding: 18px; }
        .list { display:grid; gap: 12px; }
        .primary-btn { border: none; border-radius: 10px; background: #e9e65b; color: #111827; padding: 12px 16px; font-weight:800; cursor:pointer; }
        .muted { color:#a9bad0; }
        @media (max-width: 760px) { .grid { grid-template-columns:1fr; } }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a class="active" href="${pageContext.request.contextPath}/account.jsp">アカウント</a>
                <a href="${pageContext.request.contextPath}/settings.jsp">設定</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="shell">
        <div class="panel">
            <h1>アカウント詳細</h1>
            <div class="grid">
                <div class="box">
                    <h2>セキュリティ</h2>
                    <div class="list">
                        <div><strong>メールアドレス</strong><br><span class="muted">admin@boarbanana.jp</span></div>
                        <div><strong>二段階認証</strong><br><span class="muted">有効</span></div>
                        <div><strong>連携アカウント</strong><br><span class="muted">Google / Discord</span></div>
                        <button class="primary-btn" type="button" onclick="alert('再認証ダイアログを表示します。')">セキュリティ設定を変更</button>
                    </div>
                </div>
                <div class="box">
                    <h2>課金履歴</h2>
                    <div class="list">
                        <div><strong>2026.11.05</strong><br><span class="muted">NEON FRONTIER - ¥2,980</span></div>
                        <div><strong>2026.10.01</strong><br><span class="muted">DUNGEON QUEST - ¥3,980</span></div>
                        <div><strong>2026.09.22</strong><br><span class="muted">CITY BUILDER - ¥2,480</span></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
