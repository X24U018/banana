<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>コミュニティ | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .community-shell { max-width: 1100px; margin: 48px auto; padding: 24px; }
        .community-panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .friend-grid { display:grid; grid-template-columns: repeat(auto-fit, minmax(220px,1fr)); gap: 16px; margin-top: 20px; }
        .friend-card { background: rgba(11,17,27,0.9); border:1px solid #2d3d52; border-radius: 12px; padding: 16px; }
        .status { display:inline-block; background: rgba(99,229,183,0.15); color:#dffef2; border-radius:999px; padding: 4px 8px; font-size: 12px; }
        .chat-box { margin-top: 24px; border:1px solid #2d3d52; border-radius: 12px; overflow:hidden; }
        .chat-header { background: rgba(11,17,27,0.9); padding: 14px 16px; border-bottom: 1px solid #2d3d52; }
        .chat-body { background: rgba(17,25,35,0.8); padding: 16px; min-height: 180px; }
        .chat-item { margin: 8px 0; }
        .chat-item.self { text-align: right; }
        .bubble { display:inline-block; max-width: 80%; padding: 10px 14px; border-radius: 12px; background: rgba(255,255,255,0.05); }
        .chat-item.self .bubble { background: rgba(233,230,91,0.2); }
        .chat-input { display:flex; gap:12px; padding: 14px 16px; border-top:1px solid #2d3d52; }
        .chat-input input { flex:1; background: rgba(255,255,255,0.02); border:1px solid #3a526d; border-radius: 10px; color:#edf3fc; padding: 12px; }
        .primary-btn { border: none; border-radius: 10px; background: #e9e65b; color: #111827; padding: 12px 18px; font-weight: 800; cursor: pointer; }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a class="active" href="${pageContext.request.contextPath}/community.jsp">コミュニティ</a>
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="community-shell">
        <div class="community-panel">
            <h1>フレンド & チャット</h1>
            <div class="friend-grid">
                <div class="friend-card">
                    <h3>Yuki</h3>
                    <span class="status">オンライン</span>
                    <p>最近 NEON FRONTIER を開始しました。</p>
                </div>
                <div class="friend-card">
                    <h3>Rin</h3>
                    <span class="status">オンライン</span>
                    <p>今夜のマッチング待機中です。</p>
                </div>
                <div class="friend-card">
                    <h3>Ken</h3>
                    <span class="status">オフライン</span>
                    <p>ゲームの攻略動画を投稿しました。</p>
                </div>
            </div>

            <div class="chat-box">
                <div class="chat-header"><strong>Yuki</strong> とチャット</div>
                <div class="chat-body" id="chatBody">
                    <div class="chat-item"><div class="bubble">今日の夜に一緒にプレイしませんか？</div></div>
                    <div class="chat-item self"><div class="bubble">いいね！今なら入れるよ。</div></div>
                    <div class="chat-item"><div class="bubble">マッチングのロビーで待機してるね。</div></div>
                </div>
                <div class="chat-input">
                    <input id="chatInput" type="text" placeholder="メッセージを入力...">
                    <button class="primary-btn" type="button" onclick="sendMessage()">送信</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        function sendMessage() {
            const input = document.getElementById('chatInput');
            const chatBody = document.getElementById('chatBody');
            if (!input || !chatBody) return;
            const value = input.value.trim();
            if (!value) return;
            const row = document.createElement('div');
            row.className = 'chat-item self';
            row.innerHTML = '<div class="bubble">' + value.replace(/[<>&"']/g, function(ch) {
                const map = { '<': '&lt;', '>': '&gt;', '&': '&amp;', '"': '&quot;', "'": '&#39;' };
                return map[ch];
            }) + '</div>';
            chatBody.appendChild(row);
            input.value = '';
            chatBody.scrollTop = chatBody.scrollHeight;
        }
    </script>
</body>
</html>
