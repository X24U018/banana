<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ダウンロード管理 | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .shell { max-width: 980px; margin: 48px auto; padding: 24px; }
        .panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .task { background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius: 12px; padding:18px; margin-top:18px; }
        .bar { width:100%; height:12px; border-radius:999px; background: rgba(255,255,255,0.06); overflow:hidden; }
        .bar > span { display:block; height:100%; width: 68%; background: linear-gradient(90deg, #e9e65b, #66c5f4); }
        .primary-btn { border: none; border-radius: 10px; background: #e9e65b; color: #111827; padding: 10px 14px; font-weight:800; cursor:pointer; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/library.jsp">ライブラリ</a>
                <a class="active" href="${pageContext.request.contextPath}/download-manager.jsp">更新管理</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="shell">
        <div class="panel">
            <h1>ダウンロード・更新管理</h1>
            <div class="task">
                <div style="display:flex; justify-content:space-between; gap:12px; align-items:center;">
                    <strong>NEON FRONTIER</strong>
                    <span>68% / 4.2GB</span>
                </div>
                <div class="bar" style="margin-top:12px;"><span></span></div>
            </div>
            <div class="task">
                <div style="display:flex; justify-content:space-between; gap:12px; align-items:center;">
                    <strong>DUNGEON QUEST</strong>
                    <span>更新完了</span>
                </div>
                <button class="primary-btn" type="button" style="margin-top:12px;">再インストール</button>
            </div>
        </div>
    </div>
</body>
</html>
