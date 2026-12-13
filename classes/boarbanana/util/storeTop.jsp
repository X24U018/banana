<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="boarbanana.dto.Game" %>
<%@ page import="java.text.NumberFormat" %>
<%@ page import="java.util.Locale" %>
<%
    // リクエストスコープからデータの取得
    Game heroGame = (Game) request.getAttribute("heroGame");
    List<Game> gameList = (List<Game>) request.getAttribute("gameList");
    String contextPath = request.getContextPath();
    
    // 金額フォーマット用の準備（日本円表示）
    NumberFormat currencyFormat = NumberFormat.getCurrencyInstance(Locale.JAPAN);
%>
<!DOCTYPE html>
<html lang="ja" class="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BoarBANANA - ストアトップ</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { background: #171a21; color: #c7d5e0; font-family: system-ui, -apple-system, sans-serif; }
        .steam-btn-primary { background: linear-gradient(90deg, #47bfff 0%, #1a9fff 100%); color: #ffffff; }
        .steam-btn-primary:hover { background: linear-gradient(90deg, #66c0f4 0%, #2bafff 100%); }
    </style>
</head>
<body class="flex flex-col h-screen overflow-hidden select-none">

    <!-- webapp直下の header.jsp を読み込み -->
    <jsp:include page="/header.jsp" />

    <div class="flex flex-1 overflow-hidden relative">

        <!-- webapp直下の sidebar.jsp を読み込み -->
        <jsp:include page="/sidebar.jsp" />

        <main class="flex-1 overflow-y-auto p-4 md:p-6 bg-[#171a21]">
            <div class="space-y-6">
                
                <!-- ヒーロー特選バナー（DBから動的取得） -->
                <% if (heroGame != null) { %>
                    <div class="relative rounded-2xl overflow-hidden h-80 border border-[#2a475e]/50 shadow-2xl group">
                        <!-- 内部画像のパス調整（先頭の / の有無を安全に判定） -->
                        <%
                            String heroImgUrl = heroGame.getThumbnailUrl();
                            String heroImgSrc = "";
                            if (heroImgUrl != null && heroImgUrl.startsWith("/")) {
                                heroImgSrc = contextPath + heroImgUrl;
                            } else {
                                heroImgSrc = contextPath + "/" + heroImgUrl;
                            }
                        %>
                        <img src="<%= heroImgSrc %>" class="w-full h-full object-cover transition duration-700 group-hover:scale-105">

                        <div class="absolute inset-0 bg-gradient-to-t from-[#171a21] via-[#171a21]/40 to-transparent flex flex-col justify-end p-6">
                            <span class="bg-sky-500 text-white text-[10px] font-bold px-2 py-0.5 rounded w-fit mb-2 uppercase">注目の特選作品</span>
                            <h1 class="text-3xl font-black text-white mb-2"><%= heroGame.getTitle() %></h1>
                            <p class="text-xs text-gray-300 max-w-xl mb-4 leading-relaxed"><%= heroGame.getDescription() %></p>
                            
                            <div class="flex items-center space-x-3">
                                <a href="<%= contextPath %>/GameDetailServlet?id=<%= heroGame.getGameId() %>" class="steam-btn-primary px-5 py-2.5 rounded-xl font-bold text-xs flex items-center space-x-2">
                                    <i class="fa-solid fa-circle-info"></i><span>詳細を見る</span>
                                </a>
                                
                                <form action="<%= contextPath %>/cart/add" method="post" class="inline">
                                    <input type="hidden" name="gameId" value="<%= heroGame.getGameId() %>">
                                    <button type="submit" class="bg-[#1b2838] border border-[#2a475e] text-white px-4 py-2.5 rounded-xl font-bold text-xs hover:border-sky-400 transition">
                                        <% if (heroGame.isFree()) { %>
                                            無料 - カートに追加
                                        <% } else { %>
                                            <%= currencyFormat.format(heroGame.getEffectivePrice()) %> カートに追加
                                        <% } %>
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                <% } %>

                <!-- ゲーム一覧カードグリッド（DBから動的ループ生成） -->
                <div>
                    <h2 class="text-lg font-bold text-white flex items-center mb-4">
                        <i class="fa-solid fa-fire text-amber-400 mr-2"></i>人気タイトルのラインナップ
                    </h2>

                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                        <% if (gameList != null) { 
                            for (Game game : gameList) { %>
                            <div class="bg-[#1b2838] border border-[#2a475e]/50 rounded-2xl overflow-hidden hover:border-sky-400 transition duration-300 flex flex-col justify-between">
                                <div>
                                    <div class="relative h-40 overflow-hidden">
                                        <!-- 内部画像のパス調整（先頭の / の有無を安全に判定） -->
                                        <%
                                            String gameImgUrl = game.getThumbnailUrl();
                                            String gameImgSrc = "";
                                            if (gameImgUrl != null && gameImgUrl.startsWith("/")) {
                                                gameImgSrc = contextPath + gameImgUrl;
                                            } else {
                                                gameImgSrc = contextPath + "/" + gameImgUrl;
                                            }
                                        %>
                                        <img src="<%= gameImgSrc %>" class="w-full h-full object-cover">
                                    </div>
                                    <div class="p-4">
                                        <!-- カテゴリIDに応じた分類表示 -->
                                        <span class="text-[10px] text-sky-400 font-bold uppercase tracking-wider">
                                            <% if (game.getCategory() == 0) { %>
                                                アクション
                                            <% } else if (game.getCategory() == 1) { %>
                                                RPG
                                            <% } else { %>
                                                その他
                                            <% } %>
                                        </span>
                                        <h3 class="font-bold text-white text-base mb-1 truncate"><%= game.getTitle() %></h3>
                                        <p class="text-xs text-gray-400 line-clamp-2"><%= game.getDescription() %></p>
                                    </div>
                                </div>
                                
                                <div class="px-4 pb-4 pt-2 border-t border-[#2a475e]/30 flex items-center justify-between">
                                    <!-- 価格・セール価格判定表示 -->
                                    <div class="text-sm">
                                        <% if (game.isFree()) { %>
                                            <span class="font-bold text-white">基本プレイ無料</span>
                                        <% } else if (game.isOnSale()) { %>
                                            <span class="text-xs line-through text-gray-500 mr-1">
                                                <%= currencyFormat.format(game.getPrice()) %>
                                            </span>
                                            <span class="font-bold text-amber-400">
                                                <%= currencyFormat.format(game.getSalePrice()) %>
                                            </span>
                                        <% } else { %>
                                            <span class="font-bold text-white">
                                                <%= currencyFormat.format(game.getPrice()) %>
                                            </span>
                                        <% } %>
                                    </div>

                                    <div class="flex space-x-1.5">
                                        <a href="<%= contextPath %>/GameDetailServlet?id=<%= game.getGameId() %>" class="px-3 py-1.5 bg-[#2a475e]/50 text-gray-200 hover:text-white rounded-lg text-xs font-bold">詳細</a>
                                        <form action="<%= contextPath %>/cart/add" method="post" class="inline">
                                            <input type="hidden" name="gameId" value="<%= game.getGameId() %>">
                                            <button type="submit" class="px-3 py-1.5 steam-btn-primary rounded-lg text-xs font-bold"><i class="fa-solid fa-cart-plus"></i></button>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        <%   }
                           } %>
                    </div>
                </div>

            </div>
        </main>
    </div>

</body>
</html>