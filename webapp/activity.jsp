<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>アクティビティ | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .shell { max-width: 1040px; margin: 48px auto; padding: 24px; }
        .panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 18px; padding: 28px; }
        .feed { display:grid; gap: 16px; margin-top: 20px; }
        .item { background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius: 12px; padding: 16px; }
        .badge { display:inline-block; padding: 4px 8px; border-radius:999px; background: rgba(233,230,91,0.16); color: #f6f3b2; font-size: 11px; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a class="active" href="${pageContext.request.contextPath}/activity.jsp">アクティビティ</a>
                <a href="${pageContext.request.contextPath}/community.jsp">コミュニティ</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="shell">
        <div class="panel">
            <h1>アクティビティ</h1>
            <div class="feed">
                <div class="item">
                    <span class="badge">友だち</span>
                    <h3>Yuki が NEON FRONTIER を開始しました</h3>
                    <p>2時間前</p>
                </div>
                <div class="item">
                    <span class="badge">実績</span>
                    <h3>「導かれし冒険者」を解除しました</h3>
                    <p>昨日</p>
                </div>
                <div class="item">
                    <span class="badge">レビュー</span>
                    <h3>Rin が「DUNGEON QUEST」にレビューを投稿しました</h3>
                    <p>3日前</p>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
