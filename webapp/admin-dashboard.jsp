<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>管理者ダッシュボード | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .dashboard-shell { max-width: 1180px; margin: 48px auto; padding: 24px; }
        .dashboard-panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 18px; padding: 28px; }
        .stats { display:grid; grid-template-columns: repeat(auto-fit, minmax(180px, 1fr)); gap: 16px; margin: 20px 0; }
        .stat-box { background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius: 14px; padding: 18px; }
        .stat-box .label { color:#a9bad0; font-size: 0.8rem; }
        .stat-box .value { font-size: 2rem; font-weight: 800; margin-top: 8px; }
        .table-wrap { margin-top: 18px; overflow: auto; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 14px 12px; text-align: left; border-bottom: 1px solid #2c3d54; }
        th { color: #e9e65b; }
        .primary-btn { border: none; border-radius:10px; background:#e9e65b; color:#111827; padding: 12px 18px; font-weight:800; cursor: pointer; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a class="active" href="${pageContext.request.contextPath}/admin-dashboard.jsp">管理者</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span>admin</span></div>
        </div>
    </header>

    <div class="dashboard-shell">
        <div class="dashboard-panel">
            <h1>管理者ダッシュボード</h1>
            <div class="stats">
                <div class="stat-box">
                    <div class="label">売上</div>
                    <div class="value">¥1,250,000</div>
                </div>
                <div class="stat-box">
                    <div class="label">DL数</div>
                    <div class="value">158,200</div>
                </div>
                <div class="stat-box">
                    <div class="label">アクティブユーザー</div>
                    <div class="value">12,480</div>
                </div>
                <div class="stat-box">
                    <div class="label">新規登録</div>
                    <div class="value">2,310</div>
                </div>
            </div>

            <div style="margin-top: 24px; display:flex; justify-content:space-between; align-items:center; gap:12px; flex-wrap:wrap;">
                <h2>ゲーム投稿管理</h2>
                <button class="primary-btn" type="button" onclick="location.href='${pageContext.request.contextPath}/game-submit.jsp'">新規ゲームを投稿</button>
            </div>

            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>タイトル</th>
                            <th>カテゴリ</th>
                            <th>審査状態</th>
                            <th>売上</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>NEON FRONTIER</td>
                            <td>アクション</td>
                            <td>承認済み</td>
                            <td>¥480,000</td>
                        </tr>
                        <tr>
                            <td>DUNGEON QUEST</td>
                            <td>RPG</td>
                            <td>審査中</td>
                            <td>¥250,000</td>
                        </tr>
                        <tr>
                            <td>CITY BUILDER</td>
                            <td>シミュレーション</td>
                            <td>要修正</td>
                            <td>¥120,000</td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
