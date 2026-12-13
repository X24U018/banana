
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.Set"%>
<%@ page import="boarbanana.dto.MatchingGame"%>
<%@ page import="boarbanana.dto.MatchingCandidate"%>

<%!
    private String esc(String s) {
        if (s == null) {
            return "";
        }

        return s.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    // Servletからゲーム一覧を取得
    List<MatchingGame> games =
        (List<MatchingGame>) request.getAttribute("games");

    // マッチング検索結果を取得
    List<MatchingCandidate> results =
        (List<MatchingCandidate>) request.getAttribute("results");

    // 検索条件を取得
    Integer selectedGameId =
        (Integer) request.getAttribute("selectedGameId");

    String selectedGameMode =
        (String) request.getAttribute("selectedGameMode");

    String selectedRank =
        (String) request.getAttribute("selectedRank");

    String selectedPlayStyle =
        (String) request.getAttribute("selectedPlayStyle");

    String errorMessage =
        (String) request.getAttribute("errorMessage");

    String ctx = request.getContextPath();

    // 申請済みユーザーIDを取得
    @SuppressWarnings("unchecked")
    Set<Integer> requestedUserIds =
        (Set<Integer>) request.getAttribute("requestedUserIds");

    if (requestedUserIds == null) {
        requestedUserIds = java.util.Collections.emptySet();
    }
%>

<!DOCTYPE html>
<html lang="ja">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>マッチング | Boar BANANA</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Font Awesome -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <!-- マッチング専用CSS -->
    <link rel="stylesheet"
          href="<%=ctx%>/css/Matching.css">

    <!-- マッチング専用JavaScript -->
    <script src="<%=ctx%>/js/Matching.js" defer></script>

</head>

<body class="flex flex-col h-screen overflow-hidden"
      data-context-path="<%=ctx%>">

    <!-- ======================================
         共通ヘッダー
         ====================================== -->

    <jsp:include page="/header.jsp" />


    <!-- ======================================
         メインレイアウト
         ====================================== -->

    <div class="flex flex-1 overflow-hidden relative">

        <!-- マッチング専用サイドバー -->

        <jsp:include page="/MatchingSidebar.jsp" />


        <!-- メインコンテンツ -->

        <main class="flex-1 min-w-0 overflow-y-auto p-4 md:p-6 bg-[#171a21]">

            <div class="container">


                <!-- ======================================
                     パンくずリスト
                     ====================================== -->

                <div class="breadcrumb flex items-center flex-wrap gap-2">

                    <a href="<%=ctx%>/storeTop.jsp"
                       class="hover:text-yellow-400 transition-colors">

                        <i class="fa-solid fa-house mr-1"></i>
                        ストア

                    </a>

                    <i class="fa-solid fa-chevron-right text-[10px]"></i>

                    <span>コミュニティ</span>

                    <i class="fa-solid fa-chevron-right text-[10px]"></i>

                    <span class="text-yellow-400">
                        マッチング
                    </span>

                </div>


                <!-- ======================================
                     ページ見出し
                     ====================================== -->

                <div class="heading">

                    <div>

                        <p class="eyebrow">
                            COMMUNITY / MATCHING
                        </p>

                        <h1>

                            <i class="fa-solid fa-users text-[#66c0f4] mr-2"></i>

                            チームメイトを探す

                        </h1>

                        <p class="muted">

                            自分に合ったプレイヤーを見つけて、
                            一緒にゲームを楽しもう。

                        </p>

                    </div>

                    <span class="demo-tag">

                        <i class="fa-solid fa-gamepad mr-1"></i>

                        PLAYER MATCHING

                    </span>

                </div>


                <!-- ======================================
                     マッチング検索条件
                     ====================================== -->

                <section class="panel"
                         aria-labelledby="search-title">

                    <h2 id="search-title">

                        <i class="fa-solid fa-sliders text-[#66c0f4] mr-2"></i>

                        マッチング条件

                    </h2>


                    <!-- エラーメッセージ -->

                    <%
                        if (errorMessage != null) {
                    %>

                    <p class="error mb-4" role="alert">

                        <i class="fa-solid fa-circle-exclamation mr-1"></i>

                        <%=esc(errorMessage)%>

                    </p>

                    <%
                        }
                    %>


                    <!-- 検索フォーム -->

                    <form id="matchingForm"
                          action="<%=ctx%>/matching"
                          method="post">

                        <div class="form-grid">


                            <!-- 対象ゲーム -->

                            <label class="field field-wide">

                                <span>

                                    <i class="fa-solid fa-gamepad mr-1"></i>

                                    対象ゲーム

                                </span>

                                <select name="gameId"
                                        id="gameId"
                                        required>

                                    <option value="">
                                        ゲームを選択してください
                                    </option>

                                    <%
                                        if (games != null) {
                                            for (MatchingGame game : games) {
                                    %>

                                    <option
                                        value="<%=game.getGameId()%>"
                                        <%=selectedGameId != null
                                            && selectedGameId == game.getGameId()
                                            ? "selected" : ""%>>

                                        <%=esc(game.getGameName())%>

                                    </option>

                                    <%
                                            }
                                        }
                                    %>

                                </select>

                            </label>


                            <!-- ゲームモード -->

                            <label class="field">

                                <span>

                                    <i class="fa-solid fa-crosshairs mr-1"></i>

                                    ゲームモード

                                </span>

                                <select name="gameMode">

                                    <%
                                        for (String v : new String[] {
                                            "指定なし",
                                            "カジュアル",
                                            "ランク戦"
                                        }) {
                                    %>

                                    <option value="<%=v%>"
                                        <%=v.equals(selectedGameMode)
                                            ? "selected" : ""%>>

                                        <%=v%>

                                    </option>

                                    <%
                                        }
                                    %>

                                </select>

                            </label>


                            <!-- ランク -->

                            <label class="field">

                                <span>

                                    <i class="fa-solid fa-ranking-star mr-1"></i>

                                    ランク

                                </span>

                                <select name="rank">

                                    <%
                                        for (String v : new String[] {
                                            "指定なし",
                                            "初心者",
                                            "中級者",
                                            "上級者"
                                        }) {
                                    %>

                                    <option value="<%=v%>"
                                        <%=v.equals(selectedRank)
                                            ? "selected" : ""%>>

                                        <%=v%>

                                    </option>

                                    <%
                                        }
                                    %>

                                </select>

                            </label>


                            <!-- プレイスタイル -->

                            <label class="field field-wide">

                                <span>

                                    <i class="fa-solid fa-headset mr-1"></i>

                                    プレイスタイル

                                </span>

                                <select name="playStyle">

                                    <%
                                        for (String v : new String[] {
                                            "指定なし",
                                            "エンジョイ",
                                            "ガチ"
                                        }) {
                                    %>

                                    <option value="<%=v%>"
                                        <%=v.equals(selectedPlayStyle)
                                            ? "selected" : ""%>>

                                        <%=v%>

                                    </option>

                                    <%
                                        }
                                    %>

                                </select>

                            </label>

                        </div>


                        <!-- 検索・リセットボタン -->

                        <div class="actions">

                            <button type="submit"
                                    class="btn btn-primary"
                                    id="searchButton">

                                <i class="fa-solid fa-magnifying-glass mr-1"></i>

                                マッチング開始

                                <span aria-hidden="true">→</span>

                            </button>

                            <button type="button"
                                    class="btn btn-ghost"
                                    id="resetButton">

                                <i class="fa-solid fa-rotate-left mr-1"></i>

                                条件をリセット

                            </button>

                        </div>

                    </form>

                </section>


                <!-- ======================================
                     マッチング検索結果
                     ====================================== -->

                <section class="results"
                         aria-labelledby="results-title">

                    <div class="results-header">

                        <h2 id="results-title">

                            <i class="fa-solid fa-user-group text-[#66c0f4] mr-2"></i>

                            候補ユーザー

                        </h2>

                        <span class="result-count">

                            <%=results == null
                                ? "検索前"
                                : results.size() + " 人"%>

                        </span>

                    </div>


                    <!-- 検索前 -->

                    <%
                        if (results == null) {
                    %>

                    <div class="empty-state">

                        <span class="empty-icon"
                              aria-hidden="true">

                            <i class="fa-solid fa-users-viewfinder"></i>

                        </span>

                        <h3>
                            条件を選択して検索しましょう
                        </h3>

                        <p>
                            候補ユーザーと相性度がここに表示されます。
                        </p>

                    </div>


                    <!-- 検索結果なし -->

                    <%
                        } else if (results.isEmpty()) {
                    %>

                    <div class="empty-state">

                        <span class="empty-icon"
                              aria-hidden="true">

                            <i class="fa-solid fa-user-slash"></i>

                        </span>

                        <h3>
                            候補が見つかりませんでした
                        </h3>

                        <p>
                            別のゲームを選択して再検索してください。
                        </p>

                    </div>


                    <!-- 検索結果あり -->

                    <%
                        } else {
                    %>

                    <div class="candidate-grid">

                        <%
                            for (MatchingCandidate candidate : results) {

                                String userName =
                                    candidate.getUserName();

                                String initial =
                                    userName == null || userName.isEmpty()
                                    ? "?"
                                    : userName.substring(0, 1);

                                boolean alreadyRequested =
                                    requestedUserIds.contains(
                                        candidate.getUserId()
                                    );

                                int score = Math.max(
                                    0,
                                    Math.min(
                                        100,
                                        candidate.getCompatibilityScore()
                                    )
                                );
                        %>


                        <!-- ユーザーカード -->

                        <article class="candidate-card">


                            <!-- ユーザー基本情報 -->

                            <div class="card-top">

                                <div class="avatar"
                                     aria-hidden="true">

                                    <%=esc(initial)%>

                                </div>

                                <div class="user-details">

                                    <h3>

                                        <%=esc(userName)%>

                                    </h3>

                                    <span class="muted small">

                                        ユーザーID:
                                        <%=candidate.getUserId()%>

                                    </span>

                                </div>


                                <!-- 相性度 -->

                                <div class="score">

                                    <strong>

                                        <%=score%>%

                                    </strong>

                                    <span>相性度</span>

                                </div>

                            </div>


                            <!-- 相性度プログレスバー -->

                            <div class="w-full h-1.5 bg-[#101822] rounded-full mt-4 overflow-hidden"
                                 role="progressbar"
                                 aria-label="相性度"
                                 aria-valuemin="0"
                                 aria-valuemax="100"
                                 aria-valuenow="<%=score%>">

                                <div class="h-full bg-[#70d9b2] rounded-full"
                                     style="width: <%=score%>%">

                                </div>

                            </div>


                            <!-- プレイ情報 -->

                            <div class="tags">

                                <span>

                                    <i class="fa-solid fa-gamepad mr-1"></i>

                                    <%=esc(candidate.getGameMode())%>

                                </span>

                                <span>

                                    <i class="fa-solid fa-trophy mr-1"></i>

                                    <%=esc(candidate.getRank())%>

                                </span>

                                <span>

                                    <i class="fa-solid fa-headset mr-1"></i>

                                    <%=esc(candidate.getPlayStyle())%>

                                </span>

                            </div>


                            <!-- 自己紹介 -->

                            <p class="bio">

                                <%=esc(candidate.getBio())%>

                            </p>


                            <!-- 各種操作ボタン -->

                            <div class="card-actions flex-wrap">


                                <!-- プロフィール表示 -->

                                <button type="button"
                                        class="btn btn-outline profile-button"
                                        data-name="<%=esc(userName)%>"
                                        data-bio="<%=esc(candidate.getBio())%>"
                                        data-rank="<%=esc(candidate.getRank())%>"
                                        data-mode="<%=esc(candidate.getGameMode())%>"
                                        data-style="<%=esc(candidate.getPlayStyle())%>">

                                    プロフィール

                                </button>


                                <!-- 参加申請 -->

                                <button type="button"
                                        class="btn btn-primary request-button"
                                        data-user-id="<%=candidate.getUserId()%>"
                                        data-requested="<%=alreadyRequested%>">

                                    <%=alreadyRequested
                                        ? "申請を取り消す"
                                        : "参加申請"%>

                                </button>


                                <!-- ゲーム招待 -->

                                <button type="button"
                                        class="btn btn-outline invite-button"
                                        data-user-id="<%=candidate.getUserId()%>">

                                    ゲームに招待

                                </button>

                            </div>

                        </article>

                        <%
                            }
                        %>

                    </div>

                    <%
                        }
                    %>

                </section>


                <!-- ======================================
                     注意事項
                     ====================================== -->

                <p class="footnote">

                    <i class="fa-solid fa-circle-info mr-1"></i>

                    ※ 現在、参加申請はセッションに保存されます。
                    DBへの登録・実際の通知は行いません。

                </p>


                <!-- ストアトップへ戻る -->

                <div class="mt-8 pt-5 border-t border-[#2a475e]">

                    <a href="<%=ctx%>/storeTop.jsp"
                       class="inline-flex items-center gap-2 text-sm text-gray-400 hover:text-yellow-400 transition-colors">

                        <i class="fa-solid fa-arrow-left"></i>

                        ストアトップへ戻る

                    </a>

                </div>

            </div>

        </main>

    </div>


    <!-- ======================================
         プロフィールダイアログ
         ====================================== -->

    <dialog id="profileDialog"
            class="profile-dialog"
            aria-labelledby="profileTitle">

        <div class="dialog-content">

            <div class="dialog-heading">

                <h2 id="profileTitle">

                    <i class="fa-solid fa-user mr-2"></i>

                    プロフィール

                </h2>

                <button type="button"
                        class="close-button"
                        id="closeDialog"
                        aria-label="閉じる">

                    ×

                </button>

            </div>

            <h3 id="dialogName"></h3>

            <p id="dialogBio"></p>

            <p id="dialogDetails"
               class="muted"></p>

            <button type="button"
                    class="btn btn-primary mt-4"
                    id="dialogCloseButton">

                閉じる

            </button>

        </div>

    </dialog>


    <!-- ======================================
         トースト通知
         ====================================== -->

    <div id="toast"
         class="toast"
         role="status"
         aria-live="polite">

    </div>

</body>

</html>
