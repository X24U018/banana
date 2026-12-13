<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="ja" class="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BoarBANANA - ライブラリ</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #171a21; color: #c7d5e0; font-family: system-ui, -apple-system, sans-serif; }
        .steam-btn-primary { background: linear-gradient(90deg, #47bfff 0%, #1a9fff 100%); color: #ffffff; }
        .steam-btn-primary:hover { background: linear-gradient(90deg, #66c0f4 0%, #2bafff 100%); }
    </style>
</head>
<body class="flex flex-col h-screen overflow-hidden select-none">

    <!-- webapp直下の header.jsp を読み込み(実際のファイル名の大文字小文字に合わせてください) -->
    <jsp:include page="/header.jsp" />

    <div class="flex flex-1 overflow-hidden relative">

        <!-- webapp直下の sidebar.jsp を読み込み -->
        <jsp:include page="/sidebar.jsp" />

        <main class="flex-1 overflow-y-auto p-4 md:p-6 bg-[#171a21]">
            <div class="space-y-6">

                <!-- タイトル・所有ゲーム数 -->
                <div class="flex items-end justify-between border-b border-[#2a475e]/40 pb-4">
                    <h1 class="text-2xl font-black text-white flex items-center">
                        <i class="fa-solid fa-gamepad text-sky-400 mr-3"></i>ゲームライブラリ
                    </h1>
                    <p class="text-xs text-gray-400">
                        所有ゲーム
                        <span class="text-lg font-black text-amber-400 mx-1"><c:out value="${libraryCount}"/></span>
                        本
                    </p>
                </div>

                <c:choose>
                    <%-- 所有ゲームなし --%>
                    <c:when test="${empty libraryList}">
                        <div class="bg-[#1b2838] border border-[#2a475e]/50 rounded-2xl p-10 text-center space-y-4">
                            <i class="fa-solid fa-box-open text-4xl text-gray-600"></i>
                            <p class="text-sm text-gray-400">ライブラリにゲームがありません。</p>
                            <a href="${pageContext.request.contextPath}/store"
                               class="steam-btn-primary inline-block px-5 py-2.5 rounded-xl font-bold text-xs">
                                ストアを見る
                            </a>
                        </div>
                    </c:when>

                    <%-- ゲーム一覧カードグリッド(DBから動的ループ生成) --%>
                    <c:otherwise>
                        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                            <c:forEach var="item" items="${libraryList}">

                                <%-- 画像パス調整(storeTop.jsp と同じ: 先頭 / の有無を判定。http(s) の完全URLはそのまま) --%>
                                <c:choose>
                                    <c:when test="${empty item.game.thumbnailUrl}">
                                        <c:set var="libImgSrc" value=""/>
                                    </c:when>
                                    <c:when test="${fn:startsWith(item.game.thumbnailUrl, 'http://') or fn:startsWith(item.game.thumbnailUrl, 'https://')}">
                                        <c:set var="libImgSrc" value="${item.game.thumbnailUrl}"/>
                                    </c:when>
                                    <c:when test="${fn:startsWith(item.game.thumbnailUrl, '/')}">
                                        <c:set var="libImgSrc" value="${pageContext.request.contextPath}${item.game.thumbnailUrl}"/>
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="libImgSrc" value="${pageContext.request.contextPath}/${item.game.thumbnailUrl}"/>
                                    </c:otherwise>
                                </c:choose>

                                <div class="bg-[#1b2838] border border-[#2a475e]/50 rounded-2xl overflow-hidden hover:border-sky-400 transition duration-300 flex flex-col justify-between">
                                    <div>
                                        <div class="relative h-40 overflow-hidden bg-[#101822]">
                                            <c:choose>
                                                <c:when test="${not empty libImgSrc}">
                                                    <img src="<c:out value='${libImgSrc}'/>"
                                                         alt="<c:out value='${item.game.title}'/>"
                                                         class="w-full h-full object-cover">
                                                </c:when>
                                                <c:otherwise>
                                                    <div class="w-full h-full flex items-center justify-center text-gray-600">
                                                        <i class="fa-solid fa-image text-4xl"></i>
                                                    </div>
                                                </c:otherwise>
                                            </c:choose>

                                            <!-- ダウンロード状態バッジ(library.downloaded を参照) -->
                                            <div class="absolute top-2 right-2">
                                                <c:choose>
                                                    <c:when test="${item.library.downloaded}">
                                                        <span class="bg-emerald-500/90 text-white text-[10px] font-bold px-2 py-0.5 rounded flex items-center space-x-1">
                                                            <i class="fa-solid fa-circle-check"></i><span>ダウンロード済み</span>
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="bg-gray-700/90 text-gray-200 text-[10px] font-bold px-2 py-0.5 rounded flex items-center space-x-1">
                                                            <i class="fa-solid fa-cloud-arrow-down"></i><span>未ダウンロード</span>
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>

                                        <div class="p-4">
                                            <!-- カテゴリIDに応じた分類表示(storeTop.jsp と同じ) -->
                                            <span class="text-[10px] text-sky-400 font-bold uppercase tracking-wider">
                                                <c:choose>
                                                    <c:when test="${item.game.category == 0}">アクション</c:when>
                                                    <c:when test="${item.game.category == 1}">RPG</c:when>
                                                    <c:otherwise>その他</c:otherwise>
                                                </c:choose>
                                            </span>
                                            <h3 class="font-bold text-white text-base mb-1 truncate">
                                                <c:out value="${item.game.title}"/>
                                            </h3>
                                        </div>
                                    </div>

                                    <div class="px-4 pb-4 pt-2 border-t border-[#2a475e]/30 flex items-center justify-between">
                                        <!-- 作品詳細: ライブラリ専用の詳細画面へ遷移 -->
                                        <a href="${pageContext.request.contextPath}/library/detail?id=<c:out value='${item.game.gameId}'/>"
                                           class="px-3 py-1.5 bg-[#2a475e]/50 text-gray-200 hover:text-white rounded-lg text-xs font-bold">
                                            作品詳細
                                        </a>

                                        <c:choose>
                                            <c:when test="${item.library.downloaded}">
                                                <!-- 起動ボタン(起動処理は未定義のため、遷移・送信は設定していません) -->
                                                <button type="button" data-game-id="<c:out value='${item.game.gameId}'/>"
                                                        class="px-4 py-1.5 steam-btn-primary rounded-lg text-xs font-bold flex items-center space-x-1.5">
                                                    <i class="fa-solid fa-play"></i><span>起動</span>
                                                </button>
                                            </c:when>
                                            <c:otherwise>
                                                <!-- DL開始ボタン(ダウンロード処理は未定義のため、遷移・送信は設定していません) -->
                                                <button type="button" data-game-id="<c:out value='${item.game.gameId}'/>"
                                                        class="px-4 py-1.5 bg-[#1b2838] border border-[#2a475e] text-white hover:border-sky-400 transition rounded-lg text-xs font-bold flex items-center space-x-1.5">
                                                    <i class="fa-solid fa-download"></i><span>DL開始</span>
                                                </button>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>

                            </c:forEach>
                        </div>
                    </c:otherwise>
                </c:choose>

            </div>
        </main>
    </div>

</body>
</html>