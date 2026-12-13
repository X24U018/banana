<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%-- 表示するメニューの種類。Servletが activeMenu を設定した場合のみ切り替わり、未設定ならストア用 --%>
<c:set var="menuType" value="${empty activeMenu ? 'store' : activeMenu}"/>
<!-- Sub Sidebar Navigation -->
<aside id="app-sidebar" class="w-60 bg-[#171a21] border-r border-[#2a475e]/30 p-4 flex flex-col justify-between shrink-0 hidden md:flex">
    <div class="space-y-6 overflow-y-auto pr-1">

        <c:choose>
            <%-- ライブラリ用メニュー --%>
            <c:when test="${menuType == 'library'}">
                <div class="space-y-1">
                    <p class="text-[10px] font-bold text-gray-400 uppercase tracking-wider px-3 mb-2">ライブラリ</p>
                    <a href="${pageContext.request.contextPath}/library" class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-yellow-400 bg-[#2a475e]/40">
                        <i class="fa-solid fa-layer-group w-4"></i><span>ライブラリホーム</span>
                    </a>
                    <!-- ダウンロード管理画面は未実装のため、リンクを設定していません -->
                    <span class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-gray-500 opacity-60 cursor-not-allowed" title="準備中" aria-disabled="true">
                        <i class="fa-solid fa-download w-4"></i><span>ダウンロード管理</span>
                    </span>
                </div>
            </c:when>

            <%-- ストア用メニュー(従来の内容そのまま) --%>
            <c:otherwise>
                <div class="space-y-1">
                    <p class="text-[10px] font-bold text-gray-400 uppercase tracking-wider px-3 mb-2">ストアメニュー</p>
                    <a href="${pageContext.request.contextPath}/store" class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-yellow-400 bg-[#2a475e]/40">
                        <i class="fa-solid fa-house w-4"></i><span>ストアトップ</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/cart" class="w-full flex items-center space-x-3 px-3 py-2 rounded-lg text-xs font-bold text-gray-400 hover:text-white hover:bg-[#2a475e]/30">
                        <i class="fa-solid fa-cart-shopping w-4"></i><span>カート確認</span>
                    </a>
                </div>
            </c:otherwise>
        </c:choose>

    </div>

    <!-- ダウンロード進行中のデータ(activeDownload)が存在する場合のみ表示(両メニュー共通) -->
    <c:if test="${not empty activeDownload}">
        <div class="bg-[#101822] border border-[#2a475e]/40 rounded-xl p-3 text-xs shadow-inner">
            <div class="flex items-center justify-between mb-1.5">
                <span class="text-gray-400 font-bold text-[10px]">DL進行中</span>
                <span class="text-amber-400 font-bold text-[10px]">${activeDownload.speed}</span>
            </div>
            <p class="font-bold text-white truncate text-[11px]">${activeDownload.gameTitle}</p>
            <div class="w-full bg-gray-800 h-1.5 rounded-full my-2 overflow-hidden">
                <div class="bg-gradient-to-r from-amber-400 to-yellow-500 h-full rounded-full" style="width: ${activeDownload.progress}%;"></div>
            </div>
            <div class="flex justify-between text-[10px] text-gray-400">
                <span>${activeDownload.progress}%</span>
                <span>残り ${activeDownload.eta}</span>
            </div>
        </div>
    </c:if>
</aside>