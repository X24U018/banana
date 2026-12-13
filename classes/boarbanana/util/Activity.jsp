
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">
    <title>アクティビティ | Boar BANANA</title>
    <link rel="stylesheet"
          href="<%=ctx%>/css/Activity.css">
    <script src="<%=ctx%>/js/Activity.js" defer></script>
</head>
<body>

<header class="site-header">
    <div class="header-inner">
        <a href="<%=ctx%>/matching" class="logo">
            Boar <span>BANANA</span>
        </a>
        <nav>
            <a href="<%=ctx%>/matching">マッチング</a>
            <a href="<%=ctx%>/game-invite">ゲーム招待</a>
            <a href="<%=ctx%>/activity" class="active">
                アクティビティ
            </a>
        </nav>
    </div>
</header>

<main class="container">

    <section class="page-heading">
        <p class="eyebrow">COMMUNITY ACTIVITY</p>
        <h1>アクティビティ</h1>
        <p class="description">
            フレンドのゲームプレイや実績、
            レビューなどの最新情報を確認できます。
        </p>
    </section>

    <div class="content-layout">

        <section class="main-content">

            <div class="section-header">
                <h2>タイムライン</h2>
                <span id="activityCount"></span>
            </div>

            <div class="filter-bar">
                <button class="filter-btn active"
                        data-filter="all">すべて</button>
                <button class="filter-btn"
                        data-filter="play">プレイ状況</button>
                <button class="filter-btn"
                        data-filter="achievement">実績</button>
                <button class="filter-btn"
                        data-filter="review">レビュー</button>
                <button class="filter-btn"
                        data-filter="asset">アセット</button>
            </div>

            <div class="activity-list" id="activityList">

                <!-- 仮データ：DB連携後に置き換える -->
                <article class="activity-card"
                         data-type="play">
                    <div class="avatar">P</div>
                    <div class="activity-body">
                        <div class="activity-header">
                            <strong>小林　陽人</strong>
                            <span class="type-label">プレイ状況</span>
                            <time>10分前</time>
                        </div>
                        <p>
                            <strong>VALORANT</strong>
                            をプレイしています。
                        </p>
                        <div class="game-info">
                            <span class="game-symbol">🎮</span>
                            <div>
                                <strong>VALORANT</strong>
                                <small>現在プレイ中</small>
                            </div>
                            <span class="online">● ONLINE</span>
                        </div>
                    </div>
                </article>

                <article class="activity-card"
                         data-type="achievement">
                    <div class="avatar purple">B</div>
                    <div class="activity-body">
                        <div class="activity-header">
                            <strong>太田　商用</strong>
                            <span class="type-label">実績獲得</span>
                            <time>1時間前</time>
                        </div>
                        <p>新しい実績を獲得しました！</p>
                        <div class="achievement-box">
                            <span>🏆</span>
                            <div>
                                <strong>初めての勝利</strong>
                                <small>初めて対戦に勝利する</small>
                            </div>
                        </div>
                    </div>
                </article>

                <article class="activity-card"
                         data-type="review">
                    <div class="avatar green">C</div>
                    <div class="activity-body">
                        <div class="activity-header">
                            <strong>小針　朔</strong>
                            <span class="type-label">レビュー</span>
                            <time>3時間前</time>
                        </div>
                        <p>
                            <strong>Minecraft</strong>
                            のレビューを投稿しました。
                        </p>
                        <div class="review-box">
                            <span class="recommend">👍 おすすめ</span>
                            <p>
                                フレンドと一緒に遊ぶと、
                                さらに楽しめるゲームです！
                            </p>
                        </div>
                    </div>
                </article>

                <article class="activity-card"
                         data-type="asset">
                    <div class="avatar orange">D</div>
                    <div class="activity-body">
                        <div class="activity-header">
                            <strong>Player_D</strong>
                            <span class="type-label">アセット投稿</span>
                            <time>昨日</time>
                        </div>
                        <p>新しいゲームアセットを投稿しました。</p>
                        <div class="asset-box">
                            <span>🖼️</span>
                            <div>
                                <strong>オリジナル背景素材</strong>
                                <small>コミュニティへの投稿</small>
                            </div>
                        </div>
                    </div>
                </article>

            </div>

            <div id="emptyState" class="empty-state" hidden>
                該当するアクティビティはありません。
            </div>

        </section>

        <aside class="sidebar">
            <div class="sidebar-card">
                <h2>フレンドの状況</h2>

                <div class="friend">
                    <div class="avatar">P</div>
                    <div>
                        <strong>Player_A</strong>
                        <small>VALORANTをプレイ中</small>
                    </div>
                    <span class="status-dot"></span>
                </div>

                <div class="friend">
                    <div class="avatar purple">B</div>
                    <div>
                        <strong>Player_B</strong>
                        <small>オンライン</small>
                    </div>
                    <span class="status-dot"></span>
                </div>

                <div class="friend">
                    <div class="avatar green">C</div>
                    <div>
                        <strong>Player_C</strong>
                        <small>オフライン</small>
                    </div>
                </div>
            </div>

            <div class="sidebar-card">
                <h2>コミュニティ</h2>
                <p class="sidebar-description">
                    フレンドの活動をチェックして、
                    新しいゲームの楽しみ方を見つけましょう。
                </p>
                <a class="sidebar-link"
                   href="<%=ctx%>/matching">
                    フレンドを探す
                </a>
            </div>
        </aside>
    </div>
</main>

<div id="toast" class="toast" role="status"></div>

</body>
</html>
