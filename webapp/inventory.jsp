<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>インベントリ | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .shell { max-width: 1040px; margin: 48px auto; padding: 24px; }
        .panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .grid { display:grid; grid-template-columns: repeat(auto-fit, minmax(220px,1fr)); gap: 18px; margin-top: 20px; }
        .item { background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius:12px; padding: 18px; }
        .tag { display:inline-block; padding:4px 8px; border-radius:999px; font-size:12px; background: rgba(109,217,255,0.12); color:#cfeefe; }
        .primary-btn { border: none; border-radius:10px; background:#e9e65b; color:#111827; padding: 10px 14px; font-weight:800; cursor:pointer; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a class="active" href="${pageContext.request.contextPath}/inventory.jsp">インベントリ</a>
                <a href="${pageContext.request.contextPath}/market.jsp">マーケット</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="shell">
        <div class="panel">
            <h1>インベントリ</h1>
            <div class="grid">
                <div class="item">
                    <span class="tag">レア</span>
                    <h3>ネオンローダー SR</h3>
                    <p>保有数: 1</p>
                    <button class="primary-btn" type="button">出品</button>
                </div>
                <div class="item">
                    <span class="tag">エピック</span>
                    <h3>月光アーマー</h3>
                    <p>保有数: 2</p>
                    <button class="primary-btn" type="button">出品</button>
                </div>
                <div class="item">
                    <span class="tag">コモン</span>
                    <h3>ドラゴンの証</h3>
                    <p>保有数: 4</p>
                    <button class="primary-btn" type="button">出品</button>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
