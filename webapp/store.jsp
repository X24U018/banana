<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>ストア | Boar-BANANA</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
  <script src="${pageContext.request.contextPath}/js/store.js" defer></script>
</head>
<body>
  <header class="site-header">
    <div class="header-inner">
      <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
      <nav class="main-nav" aria-label="メインナビゲーション">
        <a class="active" href="${pageContext.request.contextPath}/store.jsp">ストア</a>
        <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
        <a href="${pageContext.request.contextPath}/cart.jsp">カート</a>
        <a href="${pageContext.request.contextPath}/logout">ログアウト</a>
      </nav>
      <div class="header-actions">
        <span class="account-icon">●</span>
        <span>
          <%
              String loginUserName = (String) session.getAttribute("loginUserName");
              if (loginUserName == null || loginUserName.trim().isEmpty()) {
                  out.print("ゲスト");
              } else {
                  out.print(loginUserName);
              }
          %>
        </span>
      </div>
    </div>
  </header>
  <main class="page">
    <div class="topline"><span>STORE / ホーム</span><a href="${pageContext.request.contextPath}/cart.jsp">🛒 カートを見る</a></div>
    <section class="hero" aria-labelledby="hero-title">
      <div class="hero-copy"><span class="eyebrow">FEATURED GAME · 今週の注目</span><h1 id="hero-title">NEON<br>FRONTIER</h1><p>光が消えた都市で、未知の冒険が始まる。仲間と駆け抜ける近未来アクション。</p><div class="hero-meta"><span class="tag">アクション</span><span class="tag">マルチプレイ</span></div><div class="hero-footer"><strong>¥2,980</strong><button class="primary-btn" data-pending="商品詳細">ゲームを見る <span>↗</span></button></div></div>
      <div class="hero-art" aria-hidden="true"><div class="hero-orb"></div><span class="hero-art-label">ENTER THE<br>UNKNOWN</span></div>
    </section>
    <section class="discover" aria-label="ゲームを探す"><div class="search-row"><label class="searchbox"><span>⌕</span><input id="searchInput" type="search" placeholder="ゲーム名・ジャンルで検索" aria-label="ゲーム名・ジャンルで検索"></label><select id="sortSelect" aria-label="並び替え"><option value="featured">おすすめ順</option><option value="price-low">価格が安い順</option><option value="price-high">価格が高い順</option><option value="newest">新着順</option><option value="popular">DL数順</option></select></div><div class="categories" id="categories" aria-label="ジャンルを選択"><button class="category active" data-category="すべて">すべて</button><button class="category" data-category="アクション">アクション</button><button class="category" data-category="RPG">RPG</button><button class="category" data-category="シミュレーション">シミュレーション</button><button class="category" data-category="アドベンチャー">アドベンチャー</button><button class="category" data-category="シューティング">シューティング</button></div></section>
    <section class="games-section" id="recommendations"><div class="section-heading"><div><span class="eyebrow">DISCOVER</span><h2>あなたへのおすすめ</h2></div><span class="result-count" id="resultCount"></span></div><div class="game-grid" id="gameGrid"></div><p class="empty-message" id="emptyMessage" hidden>条件に一致するゲームがありません。検索条件を変更してください。</p></section>
    <section class="games-section" id="sales"><div class="section-heading"><div><span class="eyebrow">LIMITED OFFERS</span><h2>スペシャルセール</h2></div><span class="section-note">今だけのお得なタイトル</span></div><div class="game-grid" id="saleGrid"></div></section>
    <section class="games-section" id="newGames"><div class="section-heading"><div><span class="eyebrow">JUST RELEASED</span><h2>新着ゲーム</h2></div></div><div class="game-grid" id="newGrid"></div></section>
    <section class="ranking-section"><div class="section-heading"><div><span class="eyebrow">POPULAR NOW</span><h2>ダウンロードランキング</h2></div></div><ol class="ranking-list" id="rankingList"></ol></section>
  </main>
  <footer class="footer">© 2026 Boar-BANANA · School Project / Demo</footer>
  <div class="toast" id="toast" role="status" aria-live="polite"></div>
</body>
</html>