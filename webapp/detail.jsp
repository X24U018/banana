<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="boarbanana.util.StoreCatalog.GameItem" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= ((GameItem) request.getAttribute("game")).getTitle() %> | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .detail-shell {
            max-width: 1100px;
            margin: 40px auto;
            padding: 24px;
        }
        .detail-card {
            background: rgba(21, 31, 45, 0.95);
            border: 1px solid #2c3d54;
            border-radius: 20px;
            overflow: hidden;
        }
        .detail-hero {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            min-height: 420px;
        }
        .detail-art {
            background: linear-gradient(135deg, #2a3957, #101b2b);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 5rem;
        }
        .detail-body {
            padding: 32px;
        }
        .eyebrow {
            color: #e9e65b;
            letter-spacing: 2px;
            font-size: 12px;
            font-weight: 800;
        }
        .detail-body h1 {
            margin: 14px 0 14px;
            font-size: 2.7rem;
        }
        .tag-group {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            margin-bottom: 18px;
        }
        .tag {
            background: rgba(255,255,255,0.04);
            border: 1px solid #44576d;
            border-radius: 999px;
            padding: 6px 12px;
            font-size: 12px;
            color: #dfeaf6;
        }
        .price-row {
            display: flex;
            align-items: baseline;
            gap: 14px;
            margin: 20px 0 26px;
        }
        .price-row strong {
            font-size: 2.2rem;
        }
        .original-price {
            text-decoration: line-through;
            color: #9ba9be;
            font-size: 1rem;
        }
        .detail-actions {
            display: flex;
            gap: 14px;
            flex-wrap: wrap;
            margin-bottom: 22px;
        }
        .primary-btn, .secondary-btn {
            border: none;
            border-radius: 10px;
            padding: 14px 20px;
            font-weight: 800;
            cursor: pointer;
        }
        .primary-btn {
            background: #e9e65b;
            color: #111827;
        }
        .secondary-btn {
            background: rgba(255,255,255,0.04);
            border: 1px solid #465a73;
            color: #edf3fc;
        }
        .detail-description {
            color: #dce7f7;
            line-height: 1.8;
        }
        .meta-list {
            margin-top: 30px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }
        .meta-box {
            padding: 16px;
            background: rgba(11,17,27,0.9);
            border-radius: 12px;
            border: 1px solid #2c3d54;
        }
        .meta-box strong {
            display: block;
            margin-bottom: 8px;
            color: #e9e65b;
        }
        @media (max-width: 720px) {
            .detail-hero { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a class="active" href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a href="${pageContext.request.contextPath}/logout">ログアウト</a>
            </nav>
            <div class="header-actions">
                <span class="account-icon">●</span>
                <span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span>
            </div>
        </div>
    </header>

    <%
        GameItem game = (GameItem) request.getAttribute("game");
    %>

    <div class="detail-shell">
        <div class="detail-card">
            <div class="detail-hero">
                <div class="detail-art">🎮</div>
                <div class="detail-body">
                    <div class="eyebrow">GAME DETAIL</div>
                    <h1><%= game.getTitle() %></h1>
                    <div class="tag-group">
                        <span class="tag"><%= game.getGenre() %></span>
                        <span class="tag"><%= game.getDownloads() %> DL</span>
                        <span class="tag"><%= game.getReleaseDate() %></span>
                    </div>

                    <div class="price-row">
                        <strong>¥<%= game.getPrice() %></strong>
                        <% if (game.getOriginalPrice() > game.getPrice()) { %>
                            <span class="original-price">¥<%= game.getOriginalPrice() %></span>
                            <span class="tag">-<%= game.getDiscountRate() %>%</span>
                        <% } %>
                    </div>

                    <div class="detail-actions">
                        <button type="button" class="primary-btn" onclick="addToCart(<%= game.getId() %>,'<%= game.getTitle().replace("'", "\\'") %>', <%= game.getPrice() %>)">カートに追加</button>
                        <button type="button" class="secondary-btn" onclick="location.href='${pageContext.request.contextPath}/store.jsp'">一覧へ戻る</button>
                    </div>

                    <div class="detail-description">
                        <%= game.getDescription() %>
                    </div>

                    <div class="meta-list">
                        <div class="meta-box">
                            <strong>動作環境</strong>
                            Windows 10 / 11, 8GB RAM, GTX 1060相当
                        </div>
                        <div class="meta-box">
                            <strong>対応言語</strong>
                            日本語 / 英語
                        </div>
                        <div class="meta-box">
                            <strong>プレイ人数</strong>
                            1人〜4人
                        </div>
                        <div class="meta-box">
                            <strong>配信形式</strong>
                            デジタル購入
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function addToCart(id, name, price) {
            const key = 'boarbanana_cart';
            const current = JSON.parse(localStorage.getItem(key) || '[]');
            const item = current.find(entry => entry.id === id);
            if (item) {
                item.quantity += 1;
            } else {
                current.push({ id: id, name: name, price: price, quantity: 1 });
            }
            localStorage.setItem(key, JSON.stringify(current));
            alert(name + ' をカートに追加しました。');
        }
    </script>
</body>
</html>
