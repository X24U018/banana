<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%-- 直接アクセスされて libraryItem が無い場合はライブラリ一覧へ戻す --%>
<c:if test="${empty libraryItem}">
    <c:redirect url="/library"/>
</c:if>
<fmt:setLocale value="ja_JP"/>

<%-- バナー画像URLの解決(banner_url カラムは存在しないため thumbnail_url を使用) --%>
<c:choose>
    <c:when test="${empty libraryItem.game.thumbnailUrl}">
        <c:set var="ldImgSrc" value=""/>
    </c:when>
    <c:when test="${fn:startsWith(libraryItem.game.thumbnailUrl, 'http://') or fn:startsWith(libraryItem.game.thumbnailUrl, 'https://')}">
        <c:set var="ldImgSrc" value="${libraryItem.game.thumbnailUrl}"/>
    </c:when>
    <c:when test="${fn:startsWith(libraryItem.game.thumbnailUrl, '/')}">
        <c:set var="ldImgSrc" value="${pageContext.request.contextPath}${libraryItem.game.thumbnailUrl}"/>
    </c:when>
    <c:otherwise>
        <c:set var="ldImgSrc" value="${pageContext.request.contextPath}/${libraryItem.game.thumbnailUrl}"/>
    </c:otherwise>
</c:choose>
<!DOCTYPE html>
<html lang="ja" class="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${libraryItem.game.title}"/> - ライブラリ - BoarBANANA</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #171a21; color: #c7d5e0; font-family: system-ui, -apple-system, sans-serif; }
    </style>
</head>
<body class="flex flex-col h-screen overflow-hidden">

    <!-- 既存の共通ヘッダー -->
    <jsp:include page="/header.jsp" />

    <div class="flex flex-1 overflow-hidden relative">

        <!-- 既存の共通サイドバー(activeMenu = library によりライブラリ用メニューを表示) -->
        <jsp:include page="/sidebar.jsp" />

        <main class="flex-1 overflow-y-auto p-4 md:p-6 bg-[#171a21]">
            <div class="space-y-6">

                <!-- ライブラリ一覧へ戻る -->
                <a href="${pageContext.request.contextPath}/library"
                   class="text-xs text-gray-400 hover:text-white flex items-center w-fit transition">
                    <i class="fa-solid fa-arrow-left mr-2"></i>ライブラリ一覧へ戻る
                </a>

                <!-- ゲームバナー -->
                <div class="relative rounded-2xl overflow-hidden h-64 sm:h-80 border border-[#2a475e]/50 bg-[#101822]">
                    <c:choose>
                        <c:when test="${not empty ldImgSrc}">
                            <img src="<c:out value='${ldImgSrc}'/>"
                                 alt="<c:out value='${libraryItem.game.title}'/>"
                                 class="w-full h-full object-cover">
                        </c:when>
                        <c:otherwise>
                            <div class="w-full h-full flex items-center justify-center text-gray-600">
                                <i class="fa-solid fa-image text-6xl"></i>
                            </div>
                        </c:otherwise>
                    </c:choose>

                    <div class="absolute inset-0 bg-gradient-to-t from-[#171a21] via-[#171a21]/50 to-transparent flex items-end p-4 sm:p-6">
                        <div class="flex flex-col sm:flex-row sm:items-end sm:justify-between w-full gap-4">
                            <div class="min-w-0">
                                <h1 class="text-2xl sm:text-3xl font-black text-white break-words">
                                    <c:out value="${libraryItem.game.title}"/>
                                </h1>
                                <p class="text-xs text-gray-300 mt-1">
                                    <%-- 累計プレイ時間: 分 → 時間(小数第1位まで、末尾の .0 は表示しない) --%>
                                    <i class="fa-solid fa-clock mr-1"></i>プレイ時間:
                                    <fmt:formatNumber value="${libraryItem.library.playTimeMinutes / 60}"
                                                      minFractionDigits="0" maxFractionDigits="1" groupingUsed="false"/> 時間
                                    <span class="mx-1">|</span>
                                    <%-- 最終プレイ日時: NULL の場合は「未プレイ」 --%>
                                    最終プレイ:
                                    <c:choose>
                                        <c:when test="${not empty libraryItem.library.lastPlayedAt}">
                                            <fmt:formatDate value="${libraryItem.library.lastPlayedAt}" pattern="yyyy年M月d日 HH:mm"/>
                                        </c:when>
                                        <c:otherwise>未プレイ</c:otherwise>
                                    </c:choose>
                                </p>
                            </div>

                            <%-- ゲームを起動するボタン
                                 起動処理は既存プロジェクトに存在せず、games.game_file_url は「ダウンロード対象」のため、
                                 遷移・送信は設定していません。起動方法が決まったらここに接続します。 --%>
                            <button type="button"
                                    data-game-id="<c:out value='${libraryItem.game.gameId}'/>"
                                    title="起動処理は未実装です"
                                    class="bg-green-600 hover:bg-green-500 text-white font-bold text-sm px-6 py-3 rounded-xl shadow-xl transition flex items-center justify-center space-x-2 shrink-0">
                                <i class="fa-solid fa-play"></i><span>ゲームを起動する</span>
                            </button>
                        </div>
                    </div>
                </div>

            </div>
        </main>
    </div>

</body>
</html>