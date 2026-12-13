<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>設定 | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .shell { max-width: 960px; margin: 48px auto; padding: 24px; }
        .panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .grid { display:grid; gap: 18px; margin-top: 16px; }
        .item { background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius:12px; padding: 16px; display:flex; justify-content:space-between; align-items:center; }
        .item input[type="checkbox"] { width: 18px; height: 18px; }
        .primary-btn { border: none; border-radius: 10px; background: #e9e65b; color: #111827; padding: 12px 18px; font-weight:800; cursor:pointer; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a class="active" href="${pageContext.request.contextPath}/settings.jsp">設定</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="shell">
        <div class="panel">
            <h1>設定</h1>
            <div class="grid">
                <div class="item">
                    <span>アプリ言語</span>
                    <select aria-label="言語"><option>日本語</option><option>English</option></select>
                </div>
                <div class="item">
                    <span>通知</span>
                    <input type="checkbox" checked>
                </div>
                <div class="item">
                    <span>音量</span>
                    <input type="range" min="0" max="100" value="70">
                </div>
                <div class="item">
                    <span>グラフィック</span>
                    <select aria-label="グラフィック"><option>高</option><option>中</option><option>低</option></select>
                </div>
                <div class="item">
                    <span>ストレージ保存先</span>
                    <input type="text" value="C:\\Games\\Boar-BANANA">
                </div>
            </div>
            <div style="margin-top: 20px;">
                <button class="primary-btn" type="button" onclick="alert('設定が保存されました。')">保存</button>
            </div>
        </div>
    </div>
</body>
</html>
