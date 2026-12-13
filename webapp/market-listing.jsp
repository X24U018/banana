<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>マーケット出品確認 | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .shell { max-width: 760px; margin: 48px auto; padding: 24px; }
        .panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .field { display:grid; gap:8px; margin-top: 16px; }
        .field input { background: rgba(255,255,255,0.02); border:1px solid #3a526d; border-radius:10px; color:#edf3fc; padding:12px; }
        .primary-btn { border: none; border-radius:10px; background:#e9e65b; color:#111827; padding: 12px 18px; font-weight:800; cursor:pointer; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/inventory.jsp">インベントリ</a>
                <a class="active" href="${pageContext.request.contextPath}/market-listing.jsp">出品確認</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="shell">
        <div class="panel">
            <h1>マーケット出品確認</h1>
            <div class="field">
                <label for="item">出品アイテム</label>
                <input id="item" type="text" value="ネオンローダー SR">
            </div>
            <div class="field">
                <label for="price">出品価格</label>
                <input id="price" type="number" value="3800">
            </div>
            <div class="field">
                <button class="primary-btn" type="button" onclick="alert('出品確認が完了しました。')">確認して出品する</button>
            </div>
        </div>
    </div>
</body>
</html>
