<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%-- 直接アクセスされて game が無い場合はストアトップへ戻す --%>
<c:if test="${empty game}">
    <c:redirect url="/store"/>
</c:if>
<fmt:setLocale value="ja_JP"/>

<%-- サムネイルURLの解決(外部URLはそのまま、内部パスはコンテキストパスを付与) --%>
<c:choose>
    <c:when test="${empty game.thumbnailUrl}">
        <c:set var="gdThumb" value=""/>
    </c:when>
    <c:when test="${fn:startsWith(game.thumbnailUrl, 'http://') or fn:startsWith(game.thumbnailUrl, 'https://')}">
        <c:set var="gdThumb" value="${game.thumbnailUrl}"/>
    </c:when>
    <c:when test="${fn:startsWith(game.thumbnailUrl, '/')}">
        <c:set var="gdThumb" value="${pageContext.request.contextPath}${game.thumbnailUrl}"/>
    </c:when>
    <c:otherwise>
        <c:set var="gdThumb" value="${pageContext.request.contextPath}/${game.thumbnailUrl}"/>
    </c:otherwise>
</c:choose>

<%-- トレーラーURLの解決(同じルール) --%>
<c:choose>
    <c:when test="${empty game.trailerUrl}">
        <c:set var="gdTrailer" value=""/>
    </c:when>
    <c:when test="${fn:startsWith(game.trailerUrl, 'http://') or fn:startsWith(game.trailerUrl, 'https://')}">
        <c:set var="gdTrailer" value="${game.trailerUrl}"/>
    </c:when>
    <c:when test="${fn:startsWith(game.trailerUrl, '/')}">
        <c:set var="gdTrailer" value="${pageContext.request.contextPath}${game.trailerUrl}"/>
    </c:when>
    <c:otherwise>
        <c:set var="gdTrailer" value="${pageContext.request.contextPath}/${game.trailerUrl}"/>
    </c:otherwise>
</c:choose>

<%-- カテゴリ名(ストアトップと同じ判定) --%>
<c:choose>
    <c:when test="${game.category == 0}"><c:set var="gdCategory" value="アクション"/></c:when>
    <c:when test="${game.category == 1}"><c:set var="gdCategory" value="RPG"/></c:when>
    <c:otherwise><c:set var="gdCategory" value="その他"/></c:otherwise>
</c:choose>
<!DOCTYPE html>
<html lang="ja" class="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${game.title}"/> - BoarBANANA</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* 商品詳細画面専用(gd- プレフィックスで共通部品との競合を回避) */
        body { background: #171a21; color: #c7d5e0; font-family: system-ui, -apple-system, sans-serif; }
        .gd-btn-primary { background: linear-gradient(90deg, #47bfff 0%, #1a9fff 100%); color: #ffffff; }
        .gd-btn-primary:hover { background: linear-gradient(90deg, #66c0f4 0%, #2bafff 100%); }
        .gd-description { white-space: pre-line; word-break: break-word; }
    </style>
</head>
<body class="flex flex-col h-screen overflow-hidden">

    <!-- 既存の共通ヘッダー -->
    <jsp:include page="/header.jsp" />

    <div class="flex flex-1 overflow-hidden relative">

        <!-- 既存の共通サイドバー -->
        <jsp:include page="/sidebar.jsp" />

        <main class="flex-1 overflow-y-auto p-4 md:p-6 bg-[#171a21]">
            <div class="max-w-6xl mx-auto space-y-6">

                <!-- パンくず -->
                <nav class="text-xs text-gray-400 flex items-center space-x-2">
                    <a href="${pageContext.request.contextPath}/store" class="hover:text-white transition">
                        <i class="fa-solid fa-arrow-left mr-1"></i>ストアトップ
                    </a>
                    <span>/</span>
                    <span class="text-gray-200 truncate"><c:out value="${game.title}"/></span>
                </nav>

                <!-- ビジュアル(バナー) -->
                <div class="relative rounded-2xl overflow-hidden h-56 sm:h-72 md:h-96 border border-[#2a475e]/50 shadow-2xl bg-[#101822]">
                    <c:choose>
                        <c:when test="${not empty gdThumb}">
                            <img src="<c:out value='${gdThumb}'/>" alt="<c:out value='${game.title}'/>"
                                 class="w-full h-full object-cover">
                        </c:when>
                        <c:otherwise>
                            <div class="w-full h-full flex items-center justify-center text-gray-600">
                                <i class="fa-solid fa-image text-6xl"></i>
                            </div>
                        </c:otherwise>
                    </c:choose>

                    <div class="absolute inset-0 bg-gradient-to-t from-[#171a21] via-[#171a21]/30 to-transparent flex flex-col justify-end p-4 sm:p-6">
                        <span class="bg-sky-500 text-white text-[10px] font-bold px-2 py-0.5 rounded w-fit mb-2 uppercase tracking-wider">
                            <c:out value="${gdCategory}"/>
                        </span>
                        <h1 class="text-2xl sm:text-4xl font-black text-white drop-shadow">
                            <c:out value="${game.title}"/>
                        </h1>
                    </div>
                </div>

                <!-- 本文 + 購入パネル -->
                <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

                    <!-- 左: 説明・情報 -->
                    <div class="lg:col-span-2 space-y-6">

                        <section class="bg-[#1b2838] border border-[#2a475e]/50 rounded-2xl p-5">
                            <h2 class="text-sm font-bold text-white flex items-center mb-3">
                                <i class="fa-solid fa-circle-info text-sky-400 mr-2"></i>このゲームについて
                            </h2>
                            <c:choose>
                                <c:when test="${not empty game.description}">
                                    <p class="gd-description text-sm text-gray-300 leading-relaxed"><c:out value="${game.description}"/></p>
                                </c:when>
                                <c:otherwise>
                                    <p class="text-sm text-gray-500">商品説明は登録されていません。</p>
                                </c:otherwise>
                            </c:choose>
                        </section>

                        <section class="bg-[#1b2838] border border-[#2a475e]/50 rounded-2xl p-5">
                            <h2 class="text-sm font-bold text-white flex items-center mb-3">
                                <i class="fa-solid fa-list text-sky-400 mr-2"></i>商品情報
                            </h2>
                            <dl class="grid grid-cols-3 gap-y-3 text-xs">
                                <dt class="text-gray-400">カテゴリ</dt>
                                <dd class="col-span-2 text-gray-200"><c:out value="${gdCategory}"/></dd>

                                <c:if test="${not empty game.version}">
                                    <dt class="text-gray-400">バージョン</dt>
                                    <dd class="col-span-2 text-gray-200"><c:out value="${game.version}"/></dd>
                                </c:if>

                                <c:if test="${not empty game.createdAt}">
                                    <dt class="text-gray-400">登録日</dt>
                                    <dd class="col-span-2 text-gray-200">
                                        <fmt:formatDate value="${game.createdAt}" pattern="yyyy年M月d日"/>
                                    </dd>
                                </c:if>
                            </dl>
                        </section>
                    </div>

                    <!-- 右: 価格・購入 -->
                    <aside class="lg:col-span-1">
                        <div class="bg-[#1b2838] border border-[#2a475e]/50 rounded-2xl p-5 space-y-4 lg:sticky lg:top-0">

                            <div class="flex items-center justify-between">
                                <span class="text-xs text-gray-400">価格</span>
                                <c:if test="${game.onSale}">
                                    <span class="bg-amber-400 text-black text-[11px] font-black px-2 py-0.5 rounded">
                                        -<c:out value="${discountPercent}"/>%
                                    </span>
                                </c:if>
                            </div>

                            <div>
                                <c:choose>
                                    <c:when test="${game.free}">
                                        <p class="text-2xl font-black text-white">無料</p>
                                    </c:when>
                                    <c:when test="${game.onSale}">
                                        <p class="text-xs line-through text-gray-500">
                                            <fmt:formatNumber value="${game.price}" type="currency" currencySymbol="¥" maxFractionDigits="0"/>
                                        </p>
                                        <p class="text-2xl font-black text-amber-400">
                                            <fmt:formatNumber value="${game.salePrice}" type="currency" currencySymbol="¥" maxFractionDigits="0"/>
                                        </p>
                                    </c:when>
                                    <c:otherwise>
                                        <p class="text-2xl font-black text-white">
                                            <fmt:formatNumber value="${game.price}" type="currency" currencySymbol="¥" maxFractionDigits="0"/>
                                        </p>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <!-- カート追加(ストアトップと同じ POST /cart/add, gameId) -->
                            <form action="${pageContext.request.contextPath}/cart/add" method="post">
                                <input type="hidden" name="gameId" value="<c:out value='${game.gameId}'/>">
                                <button type="submit"
                                        class="gd-btn-primary w-full py-3 rounded-xl font-bold text-sm flex items-center justify-center space-x-2 transition">
                                    <i class="fa-solid fa-cart-plus"></i>
                                    <span><c:out value="${game.free ? '無料でカートに追加' : 'カートに追加'}"/></span>
                                </button>
                            </form>

                            <c:if test="${not empty gdTrailer}">
                                <a href="<c:out value='${gdTrailer}'/>" target="_blank" rel="noopener noreferrer"
                                   class="w-full py-2.5 rounded-xl font-bold text-xs flex items-center justify-center space-x-2 bg-[#2a475e]/50 text-gray-200 hover:text-white transition">
                                    <i class="fa-solid fa-circle-play"></i><span>トレーラーを見る</span>
                                </a>
                            </c:if>

                            <a href="${pageContext.request.contextPath}/store"
                               class="block text-center text-xs text-gray-400 hover:text-white transition">
                                ストアトップに戻る
                            </a>
                        </div>
                    </aside>
                </div>

            </div>
        </main>
    </div>

</body>
</html>