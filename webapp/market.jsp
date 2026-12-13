<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>マーケット | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .market-shell { max-width: 1100px; margin: 48px auto; padding: 24px; }
        .market-panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .listing-grid { display:grid; grid-template-columns: repeat(auto-fit, minmax(220px,1fr)); gap: 18px; margin-top: 22px; }
        .listing-card { background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius: 12px; padding: 18px; }
        .price { font-size: 1.8rem; font-weight: 800; color: #e9e65b; }
        .primary-btn { border: none; border-radius:10px; background:#e9e65b; color:#111827; padding: 11px 16px; font-weight:800; cursor:pointer; }
        .muted { color:#a9bad0; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a href="${pageContext.request.contextPath}/community.jsp">コミュニティ</a>
                <a class="active" href="${pageContext.request.contextPath}/market.jsp">マーケット</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="market-shell">
        <div class="market-panel">
            <h1>マーケット</h1>
            <div class="listing-grid">
                <div class="listing-card">
                    <div class="muted">レアカード</div>
                    <h3>ネオンローダー SR</h3>
                    <div class="price">¥3,800</div>
                    <p class="muted">出品者: Yuki</p>
                    <button class="primary-btn" type="button" onclick="alert('購入確認ダイアログは今後実装予定です。')">購入確認</button>
                </div>
                <div class="listing-card">
                    <div class="muted">トレーディングカード</div>
                    <h3>ドラゴンの証</h3>
                    <div class="price">¥1,200</div>
                    <p class="muted">出品者: Rin</p>
                    <button class="primary-btn" type="button" onclick="alert('購入確認ダイアログは今後実装予定です。')">購入確認</button>
                </div>
                <div class="listing-card">
                    <div class="muted">スキン</div>
                    <h3>月光アーマー</h3>
                    <div class="price">¥2,500</div>
                    <p class="muted">出品者: Ken</p>
                    <button class="primary-btn" type="button" onclick="alert('購入確認ダイアログは今後実装予定です。')">購入確認</button>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
