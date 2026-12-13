
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Collections" %>
<%@ page import="boarbanana.dto.GameInvitation" %>

<%!
    // HTML表示時のエスケープ
    private String esc(String value) {
        if (value == null) {
            return "";
        }

        return value
                .replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    List<GameInvitation> invitations =
            (List<GameInvitation>) request.getAttribute("invitations");

    if (invitations == null) {
        invitations = Collections.emptyList();
    }

    Integer pendingCount =
            (Integer) request.getAttribute("pendingCount");

    if (pendingCount == null) {
        pendingCount = 0;
    }

    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="ja">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>ゲーム本編招待参加 | Boar BANANA</title>

    <link rel="stylesheet"
          href="<%=ctx%>/css/GameInvite.css">

    <!-- STEP 5で作成するJavaScript -->
    <script src="<%=ctx%>/js/GameInvite.js" defer></script>
</head>

<body>

<header class="site-header">
    <div class="header-inner">
        <a class="site-logo" href="<%=ctx%>/matching">
            Boar <span>BANANA</span>
        </a>

        <nav class="header-nav">
            <a href="<%=ctx%>/matching">マッチング</a>
            <a href="<%=ctx%>/game-invite" class="active">
                ゲーム招待
            </a>
        </nav>
    </div>
</header>

<main class="page-container">

    <section class="page-heading">
        <div>
            <p class="page-label">GAME INVITATIONS</p>
            <h1>ゲームへの招待</h1>
            <p class="page-description">
                フレンドから届いた招待を確認し、
                ゲームに参加できます。
            </p>
        </div>

        <div class="pending-summary">
            <span>未対応の招待</span>
            <strong id="pendingCount"><%=pendingCount%></strong>
            <span>件</span>
        </div>
    </section>

    <section class="invitation-section">

        <div class="section-heading">
            <h2>受信した招待</h2>
            <span class="total-count">
                全 <%=invitations.size()%> 件
            </span>
        </div>

        <div class="filter-bar">
            <button type="button"
                    class="filter-button active"
                    data-filter="ALL">
                すべて
            </button>

            <button type="button"
                    class="filter-button"
                    data-filter="PENDING">
                未対応
            </button>

            <button type="button"
                    class="filter-button"
                    data-filter="ACCEPTED">
                参加済み
            </button>

            <button type="button"
                    class="filter-button"
                    data-filter="DECLINED">
                辞退済み
            </button>
        </div>

        <div id="invitationList" class="invitation-list">

        <% if (invitations.isEmpty()) { %>

            <div class="empty-state">
                <div class="empty-icon">✉</div>
                <h3>現在、招待はありません</h3>
                <p>
                    フレンドから招待が届くと、
                    ここに表示されます。
                </p>
            </div>

        <% } else { %>

            <% for (GameInvitation invitation : invitations) { %>

                <%
                    String status = invitation.getStatus();

                    String statusText;
                    String statusClass;

                    if ("ACCEPTED".equals(status)) {
                        statusText = "参加済み";
                        statusClass = "accepted";

                    } else if ("DECLINED".equals(status)) {
                        statusText = "辞退済み";
                        statusClass = "declined";

                    } else {
                        statusText = "招待受付中";
                        statusClass = "pending";
                    }

                    boolean isPending =
                            "PENDING".equals(status);
                %>

                <article class="invitation-card"
                         data-status="<%=esc(status)%>"
                         data-invitation-id="<%=invitation.getInvitationId()%>">

                    <div class="game-thumbnail">
                        <span class="game-icon">🎮</span>
                    </div>

                    <div class="invitation-content">

                        <div class="invitation-top">
                            <div>
                                <h3 class="game-name">
                                    <%=esc(invitation.getGameName())%>
                                </h3>

                                <p class="sender-name">
                                    <strong>
                                        <%=esc(invitation.getSenderUserName())%>
                                    </strong>
                                    からの招待
                                </p>
                            </div>

                            <span class="status-badge <%=statusClass%>">
                                <%=statusText%>
                            </span>
                        </div>

                        <p class="invitation-message">
                            <%=esc(invitation.getMessage())%>
                        </p>

                        <div class="invitation-details">
                            <span>
                                ロビーID：
                                <%=esc(invitation.getLobbyId())%>
                            </span>

                            <span>
                                招待日時：
                                <%=esc(invitation.getInvitedAt())%>
                            </span>
                        </div>

                        <div class="invitation-actions">

                            <% if (isPending) { %>

                                <button type="button"
                                        class="action-button accept-button"
                                        data-action="accept"
                                        data-invitation-id="<%=invitation.getInvitationId()%>">
                                    参加する
                                </button>

                                <button type="button"
                                        class="action-button decline-button"
                                        data-action="decline"
                                        data-invitation-id="<%=invitation.getInvitationId()%>">
                                    辞退する
                                </button>

                            <% } else { %>

                                <span class="completed-message">
                                    <%= "ACCEPTED".equals(status)
                                            ? "この招待には参加済みです。"
                                            : "この招待は辞退しました。" %>
                                </span>

                            <% } %>

                        </div>
                    </div>
                </article>

            <% } %>

        <% } %>

        </div>

        <div id="filterEmpty" class="empty-state" hidden>
            <div class="empty-icon">✉</div>
            <h3>該当する招待はありません</h3>
            <p>別のステータスを選択してください。</p>
        </div>

    </section>

    <div class="back-navigation">
        <a href="<%=ctx%>/matching">
            ← マッチング画面に戻る
        </a>
    </div>

</main>

<div id="toast" class="toast" role="status"
     aria-live="polite"></div>

</body>
</html>
