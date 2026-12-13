<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ライブラリ | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .library-shell { max-width: 1000px; margin: 48px auto; padding: 24px; }
        .library-panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .library-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 18px; margin-top: 20px; }
        .game-box { background: rgba(11,17,27,0.9); border: 1px solid #2c3d54; border-radius: 14px; padding: 18px; }
        .game-box h3 { margin: 0 0 10px; }
        .primary-btn { border: none; border-radius: 10px; background: #e9e65b; color: #111827; padding: 10px 14px; font-weight: 800; cursor: pointer; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a class="active" href="${pageContext.request.contextPath}/library.jsp">ライブラリ</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="library-shell">
        <div class="library-panel">
            <h1>ライブラリ</h1>
            <div class="library-grid">
                <%
                    java.util.List<String> libraryItems = (java.util.List<String>) session.getAttribute("libraryItems");
                    if (libraryItems == null || libraryItems.isEmpty()) {
                        libraryItems = java.util.Arrays.asList("NEON FRONTIER", "DUNGEON QUEST");
                    }
                    for (String gameName : libraryItems) {
                %>
                    <div class="game-box">
                        <h3><%= gameName %></h3>
                        <p>インストール済み / 更新対応</p>
                        <button class="primary-btn" type="button">起動</button>
                    </div>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>
