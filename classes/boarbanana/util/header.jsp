
<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // 現在表示している画面を取得
    String headerPath = (String) request.getAttribute(
        "jakarta.servlet.forward.servlet_path"
    );

    if (headerPath == null) {
        headerPath = request.getServletPath();
    }

    boolean storeActive =
        "/store".equals(headerPath)
        || "/storeTop.jsp".equals(headerPath);

    boolean libraryActive =
        "/library".equals(headerPath);

    boolean friendActive =
        "/match".equals(headerPath)
        || "/friend-chat.jsp".equals(headerPath);

    boolean matchingActive =
        "/matching".equals(headerPath)
        || "/Matching.jsp".equals(headerPath)
        || headerPath.startsWith("/matching/");

    boolean devActive =
        "/dev".equals(headerPath);

    String activeClass =
        "text-yellow-400 bg-[#2a475e]/50";

    String normalClass =
        "text-gray-400 hover:text-gray-200 hover:bg-[#2a475e]/30";
%>
<% if (session.getAttribute("userId") != null) { %>

<script
    src="<%= request.getContextPath() %>/js/presence.js"
    data-context-path="<%= request.getContextPath() %>"
    defer>
</script>

<% } %>

<header class="h-16 bg-[#171a21] border-b border-[#2a475e]/40 flex items-center justify-between px-4 z-30 shrink-0">

    <div class="flex items-center space-x-6">


        <!-- ======================================
             ロゴエリア
             ====================================== -->

        <a href="${pageContext.request.contextPath}/storeTop.jsp"
           class="flex items-center space-x-2.5">

            <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-amber-400 to-yellow-500 flex items-center justify-center font-bold text-xl text-black shadow-lg shadow-amber-500/20">

                <i class="fa-solid fa-banana text-2xl"></i>

            </div>

            <span class="font-black text-2xl tracking-wider text-transparent bg-clip-text bg-gradient-to-r from-yellow-400 via-amber-200 to-amber-400">

                Boar<span class="text-yellow-400">BANANA</span>

            </span>

        </a>


        <!-- ======================================
             メインナビゲーション
             ====================================== -->

        <nav class="hidden md:flex items-center space-x-1"
             aria-label="メインナビゲーション">


            <!-- ストア -->

            <a href="${pageContext.request.contextPath}/storeTop.jsp"
               class="px-4 py-2 rounded-lg text-sm font-bold flex items-center space-x-2 <%=storeActive ? activeClass : normalClass%>">

                <i class="fa-solid fa-store"></i>

                <span>ストア</span>

            </a>


            <!-- ライブラリ -->

            <a href="${pageContext.request.contextPath}/library"
               class="px-4 py-2 rounded-lg text-sm font-bold flex items-center space-x-2 <%=libraryActive ? activeClass : normalClass%>">

                <i class="fa-solid fa-gamepad"></i>

                <span>ライブラリ</span>

            </a>


            <!-- フレンドマッチ -->

            <a href="${pageContext.request.contextPath}/match"
               class="px-4 py-2 rounded-lg text-sm font-bold flex items-center space-x-2 border border-pink-500/20 <%=friendActive ? "text-pink-300 bg-pink-500/20" : "text-pink-400 hover:text-pink-300 hover:bg-pink-500/10"%>">

                <i class="fa-solid fa-heart-pulse"></i>

                <span>フレンドマッチ</span>

            </a>


            <!-- コミュニティ・マッチング -->

            <a href="${pageContext.request.contextPath}/matching"
               class="px-4 py-2 rounded-lg text-sm font-bold flex items-center space-x-2 <%=matchingActive ? activeClass : normalClass%>">

                <i class="fa-solid fa-users"></i>

                <span>コミュニティ</span>

            </a>


            <!-- デベロッパー -->

            <a href="${pageContext.request.contextPath}/dev"
               class="px-4 py-2 rounded-lg text-sm font-bold flex items-center space-x-2 <%=devActive ? activeClass : normalClass%>">

                <i class="fa-solid fa-code"></i>

                <span>デベロッパー</span>

            </a>

        </nav>

    </div>


    <!-- ======================================
         検索・アカウントエリア
         ====================================== -->

    <div class="flex items-center space-x-3">


        <!-- モバイル用ナビゲーション -->

        <details class="relative md:hidden">

            <summary class="list-none cursor-pointer p-2.5 rounded-lg bg-[#1b2838] text-gray-300"
                     aria-label="メニュー">

                <i class="fa-solid fa-bars"></i>

            </summary>

            <nav class="absolute right-0 top-12 w-48 bg-[#1b2838] border border-[#2a475e] rounded-xl shadow-xl p-2 z-50"
                 aria-label="モバイルナビゲーション">

                <a href="${pageContext.request.contextPath}/storeTop.jsp"
                   class="block px-3 py-3 rounded-lg text-sm hover:bg-[#2a475e] <%=storeActive ? activeClass : normalClass%>">

                    <i class="fa-solid fa-store mr-2"></i>

                    ストア

                </a>

                <a href="${pageContext.request.contextPath}/library"
                   class="block px-3 py-3 rounded-lg text-sm hover:bg-[#2a475e] <%=libraryActive ? activeClass : normalClass%>">

                    <i class="fa-solid fa-gamepad mr-2"></i>

                    ライブラリ

                </a>

                <a href="${pageContext.request.contextPath}/match"
                   class="block px-3 py-3 rounded-lg text-sm text-pink-400 hover:bg-pink-500/10">

                    <i class="fa-solid fa-heart-pulse mr-2"></i>

                    フレンドマッチ

                </a>

                <a href="${pageContext.request.contextPath}/matching"
                   class="block px-3 py-3 rounded-lg text-sm hover:bg-[#2a475e] <%=matchingActive ? activeClass : normalClass%>">

                    <i class="fa-solid fa-users mr-2"></i>

                    コミュニティ

                </a>

                <a href="${pageContext.request.contextPath}/dev"
                   class="block px-3 py-3 rounded-lg text-sm hover:bg-[#2a475e] <%=devActive ? activeClass : normalClass%>">

                    <i class="fa-solid fa-code mr-2"></i>

                    デベロッパー

                </a>

            </nav>

        </details>


        <!-- 検索バー -->

        <div class="relative hidden xl:block">

            <i class="fa-solid fa-magnifying-glass absolute left-3 top-2.5 text-gray-400 text-xs"></i>

            <input type="text"
                   placeholder="BoarBANANA内を検索..."
                   aria-label="サイト内検索"
                   class="bg-[#101822] border border-[#2a475e]/50 rounded-full pl-9 pr-4 py-1.5 text-xs text-gray-200 focus:outline-none focus:border-yellow-400 w-44 focus:w-60 transition-all">

        </div>


        <!-- カートアイコン -->

        <a href="${pageContext.request.contextPath}/cart"
           aria-label="カート"
           class="relative p-2.5 rounded-xl bg-[#1b2838] border border-[#2a475e]/50 text-gray-300 hover:text-white transition">

            <i class="fa-solid fa-cart-shopping text-sm"></i>

        </a>


        <!-- ユーザープロフィールアイコン -->

        <div class="flex items-center space-x-2 p-1 rounded-xl border border-[#2a475e]/50 cursor-pointer">

            <img src="https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100&h=100&fit=crop"
                 class="w-8 h-8 rounded-lg object-cover"
                 alt="Avatar">

            <span class="text-xs font-bold text-gray-200 hidden lg:inline">

                CyberNinja

            </span>

        </div>

    </div>

</header>
