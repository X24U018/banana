<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>審査ステータス | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .shell { max-width: 980px; margin: 48px auto; padding: 24px; }
        .panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .status-list { display:grid; gap:16px; margin-top:18px; }
        .status-item { background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius:12px; padding:16px; }
        .badge { display:inline-block; padding:4px 8px; border-radius:999px; font-size:12px; }
        .approved { background: rgba(99,229,183,0.12); color:#dffef2; }
        .pending { background: rgba(233,230,91,0.14); color:#f3eeb1; }
        .rejected { background: rgba(255,125,125,0.12); color:#ffd0d0; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/admin-dashboard.jsp">管理者</a>
                <a class="active" href="${pageContext.request.contextPath}/review-status.jsp">審査状況</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span>admin</span></div>
        </div>
    </header>

    <div class="shell">
        <div class="panel">
            <h1>審査ステータス</h1>
            <div class="status-list">
                <div class="status-item">
                    <span class="badge approved">承認済み</span>
                    <h3>NEON FRONTIER</h3>
                    <p>公開申請が承認されました。ストアに表示中です。</p>
                </div>
                <div class="status-item">
                    <span class="badge pending">審査中</span>
                    <h3>DUNGEON QUEST</h3>
                    <p>更新内容の確認を行っています。結果は24時間以内に通知されます。</p>
                </div>
                <div class="status-item">
                    <span class="badge rejected">修正要請</span>
                    <h3>CITY BUILDER</h3>
                    <p>説明文の表現改善が必要です。修正後に再審査を申請してください。</p>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
