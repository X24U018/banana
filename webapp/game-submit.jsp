<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ゲーム投稿 | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .submit-shell { max-width: 760px; margin: 48px auto; padding: 24px; }
        .submit-panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .field { display: grid; gap: 8px; margin-top: 18px; }
        .field label { color: #dce7f7; font-weight: 700; }
        .field input, .field textarea, .field select { width: 100%; background: rgba(255,255,255,0.02); border: 1px solid #3a526d; border-radius: 10px; color: #edf3fc; padding: 12px; }
        .field textarea { min-height: 140px; resize: vertical; }
        .primary-btn { border: none; border-radius:10px; background:#e9e65b; color:#111827; padding: 12px 18px; font-weight:800; cursor:pointer; }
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

    <div class="submit-shell">
        <div class="submit-panel">
            <h1>ゲーム投稿</h1>
            <form>
                <div class="field">
                    <label for="title">ゲームタイトル</label>
                    <input id="title" name="title" type="text" placeholder="例: GALAXY RUNNER">
                </div>
                <div class="field">
                    <label for="category">カテゴリ</label>
                    <select id="category" name="category">
                        <option>アクション</option>
                        <option>RPG</option>
                        <option>シミュレーション</option>
                        <option>アドベンチャー</option>
                        <option>シューティング</option>
                    </select>
                </div>
                <div class="field">
                    <label for="price">価格</label>
                    <input id="price" name="price" type="number" value="2980">
                </div>
                <div class="field">
                    <label for="description">説明文</label>
                    <textarea id="description" name="description">新しいゲームの説明を入力してください。</textarea>
                </div>
                <div class="field">
                    <button class="primary-btn" type="button" onclick="alert('ゲーム投稿は今後の実装対象です。')">投稿する</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
