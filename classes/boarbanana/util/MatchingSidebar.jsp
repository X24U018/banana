
<%@ page contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<aside class="w-60 bg-[#171a21] border-r border-[#2a475e]/30 p-4 flex flex-col shrink-0 hidden md:flex">

    <div class="space-y-6">

        <!-- コミュニティメニュー -->

        <div class="space-y-1">

            <p class="text-[10px] font-bold text-gray-400 uppercase tracking-wider px-3 mb-2">

                コミュニティ

            </p>

            <!-- マッチング検索 -->

            <a href="${pageContext.request.contextPath}/matching"
               class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-yellow-400 bg-[#2a475e]/40"
               aria-current="page">

                <i class="fa-solid fa-users w-4"></i>

                <span>マッチング検索</span>

            </a>


            <!-- 条件登録・編集：今後実装 -->

            <span class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-gray-500 cursor-not-allowed"
                  aria-disabled="true">

                <i class="fa-solid fa-user-gear w-4"></i>

                <span>条件登録・編集</span>

            </span>


            <!-- ゲーム招待：今後実装 -->

            <span class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-gray-500 cursor-not-allowed"
                  aria-disabled="true">

                <i class="fa-solid fa-envelope w-4"></i>

                <span>ゲーム招待</span>

            </span>

        </div>


        <!-- ナビゲーション -->

        <div class="border-t border-[#2a475e]/40 pt-4 space-y-1">

            <p class="text-[10px] font-bold text-gray-400 px-3 mb-2">

                ナビゲーション

            </p>


            <!-- ストアトップ -->

            <a href="${pageContext.request.contextPath}/storeTop.jsp"
               class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-gray-400 hover:text-white hover:bg-[#2a475e]/30">

                <i class="fa-solid fa-store w-4"></i>

                <span>ストアトップ</span>

            </a>


            <!-- ライブラリ -->

            <a href="${pageContext.request.contextPath}/library"
               class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-gray-400 hover:text-white hover:bg-[#2a475e]/30">

                <i class="fa-solid fa-gamepad w-4"></i>

                <span>ライブラリ</span>

            </a>


            <!-- フレンドマッチ -->

            <a href="${pageContext.request.contextPath}/match"
               class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-gray-400 hover:text-pink-300 hover:bg-pink-500/10">

                <i class="fa-solid fa-heart-pulse w-4"></i>

                <span>フレンドマッチ</span>

            </a>

        </div>

    </div>

</aside>
