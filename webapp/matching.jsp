<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>マッチング | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .shell { max-width: 980px; margin: 48px auto; padding: 24px; }
        .panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .list { display:grid; gap: 14px; margin-top: 18px; }
        .row { display:flex; justify-content:space-between; align-items:center; background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius:12px; padding: 16px; }
        .status { color:#dffef2; background: rgba(99,229,183,0.12); border-radius:999px; padding: 4px 8px; font-size:12px; }
        .primary-btn { border: none; border-radius: 10px; background: #e9e65b; color: #111827; padding: 10px 14px; font-weight:800; cursor:pointer; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/community.jsp">コミュニティ</a>
                <a class="active" href="${pageContext.request.contextPath}/matching.jsp">マッチング</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="shell">
        <div class="panel">
            <h1>マッチング</h1>
            <div class="list">
                <div class="row">
                    <div><strong>Yuki</strong><br><span>NEON FRONTIER</span></div>
                    <div><span class="status">プレイ中</span></div>
                    <button class="primary-btn" type="button">招待を送る</button>
                </div>
                <div class="row">
                    <div><strong>Rin</strong><br><span>FOREST STORY</span></div>
                    <div><span class="status">待機中</span></div>
                    <button class="primary-btn" type="button">参加申請</button>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
