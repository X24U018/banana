
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String ctx = request.getContextPath();

// ログイン状態の確認
if (session.getAttribute("userId") == null) {
	response.sendRedirect(ctx + "/auth");
	return;
}
%>

<!DOCTYPE html>
<html lang="ja">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>フレンドマッチ | Boar BANANA</title>

<script src="https://cdn.tailwindcss.com"></script>

<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<link rel="stylesheet" href="<%=ctx%>/css/friend-chat.css">

<link rel="stylesheet" href="<%=ctx%>/css/friend-request-manager.css">

<script src="<%=ctx%>/js/friend-request-manager.js" defer></script>

<script src="<%=ctx%>/js/friend-chat.js" defer></script>

<script src="<%=ctx%>/js/friend-request.js" defer></script>

</head>

<body class="fc-body" data-context-path="<%=ctx%>">

	<!-- ======================================
         共通ヘッダー
         ====================================== -->

	<jsp:include page="/header.jsp" />


	<!-- ======================================
         メイン画面
         ====================================== -->

	<main class="fc-page">

		<!-- ページタイトル -->

		<div class="fc-page-heading">

			<div class="fc-page-title">

				<i class="fa-solid fa-user-group"></i>

				<h1>フレンド＆チャット</h1>

			</div>

			<a href="<%=ctx%>/matching" class="fc-matching-link"> <i
				class="fa-solid fa-users"></i> プレイヤーを探す <i
				class="fa-solid fa-chevron-right"></i>

			</a>

		</div>


		<!-- ======================================
             フレンド＆チャット全体
             ====================================== -->

		<div class="fc-layout">


			<!-- ======================================
                 左側：フレンド一覧
                 ====================================== -->

			<aside class="fc-sidebar">


				<!-- フレンド一覧ヘッダー -->

				<div class="fc-sidebar-heading">

					<h2>

						<i class="fa-solid fa-address-book"></i> フレンド一覧

					</h2>

					<div class="fc-sidebar-actions">

						<span id="friendCount" class="fc-friend-count"> 0 人 </span>

						<button type="button" id="addFriendButton" class="fc-add-button"
							title="フレンドを追加" aria-label="フレンドを追加">

							<i class="fa-solid fa-user-plus"></i>

						</button>

					</div>

				</div>


				<!-- フレンド検索 -->

				<div class="fc-search">

					<i class="fa-solid fa-magnifying-glass"></i> <input type="search"
						id="friendSearch" placeholder="フレンドを検索" aria-label="フレンドを検索"
						autocomplete="off">

				</div>


				<!-- フレンド一覧 -->

				<div id="friendList" class="fc-friend-list">

					<p class="fc-muted">フレンド一覧を読み込み中...</p>

				</div>


				<!-- ======================================
                     サイドバー下部
                     ====================================== -->

				<div class="fc-sidebar-footer">

					<button type="button" id="friendRequestButton"
						class="fc-request-menu">

						<i class="fa-solid fa-user-clock"></i> <span>フレンド申請</span> <i
							class="fa-solid fa-chevron-right
                                  fc-menu-arrow"></i>

					</button>

					<div class="fc-sidebar-note">

						<i class="fa-solid fa-circle-info"></i> <span>
							フレンドとつながってゲームを楽しもう </span>

					</div>

				</div>

			</aside>


			<!-- ======================================
                 右側：チャット画面
                 ====================================== -->

			<section class="fc-chat">


				<!-- チャットヘッダー -->

				<div class="fc-chat-header">


					<!-- プロフィール画像 -->

					<div id="chatAvatar" class="fc-avatar">?</div>


					<!-- チャット相手 -->

					<div class="fc-chat-user">

						<h2 id="chatUserName">フレンドを選択</h2>

						<p id="chatUserStatus" class="fc-muted"></p>

					</div>


					<!-- チャット操作ボタン -->

					<div class="fc-chat-actions">

						<button type="button" id="profileButton" class="fc-icon-button"
							aria-label="プロフィール" title="プロフィール" disabled>

							<i class="fa-solid fa-user"></i>

						</button>

						<button type="button" id="inviteButton" class="fc-icon-button"
							aria-label="ゲームに招待" title="ゲームに招待" disabled>

							<i class="fa-solid fa-gamepad"></i>

						</button>

					</div>

				</div>


				<!-- ======================================
                     メッセージ表示領域
                     ====================================== -->

				<div id="messageList" class="fc-messages" role="log"
					aria-live="polite">

					<div class="fc-empty">

						<i class="fa-regular fa-comments"></i>

						<h3>チャットを始めましょう</h3>

						<p>フレンドを選択してください。</p>

					</div>

				</div>


				<!-- ======================================
                     メッセージ入力フォーム
                     ====================================== -->

				<form id="messageForm" class="fc-message-form">

					<input type="text" id="messageInput" placeholder="メッセージを入力..."
						aria-label="メッセージ" maxlength="1000" autocomplete="off" required
						disabled>

					<button type="submit" class="fc-primary fc-send-button" disabled>

						<i class="fa-solid fa-paper-plane"></i> <span>送信</span>

					</button>

				</form>

			</section>

		</div>


		<!-- 注意事項 -->

		<p class="fc-footnote">

			<i class="fa-solid fa-circle-info"></i> フレンド一覧・申請はDBと連携しています。
			チャットは現在仮送信のみ可能です。

		</p>

	</main>


	<!-- ======================================
         フレンド追加ダイアログ
         ====================================== -->

	<dialog id="addFriendDialog" class="fc-dialog"
		aria-labelledby="addFriendTitle">

	<div class="fc-dialog-content">


		<!-- ダイアログヘッダー -->

		<div class="fc-dialog-heading">

			<div class="fc-dialog-title">

				<div class="fc-dialog-icon">

					<i class="fa-solid fa-user-plus"></i>

				</div>

				<div>

					<h2 id="addFriendTitle">フレンドを追加</h2>

					<p>新しいフレンドを見つけよう</p>

				</div>

			</div>

			<button type="button" id="closeFriendDialog" class="fc-icon-button"
				aria-label="閉じる">

				<i class="fa-solid fa-xmark"></i>

			</button>

		</div>


		<!-- 検索説明 -->

		<p class="fc-dialog-description">ユーザー名または表示名を入力して、
			追加したいフレンドを検索してください。</p>


		<!-- ユーザー検索フォーム -->

		<form id="addFriendForm" class="fc-add-form">

			<div class="fc-dialog-search">

				<i class="fa-solid fa-magnifying-glass"></i> <input type="text"
					id="friendNameInput" placeholder="ユーザー名または表示名" aria-label="ユーザー検索"
					maxlength="100" autocomplete="off" required>

			</div>

			<button type="submit" class="fc-primary">

				<i class="fa-solid fa-magnifying-glass"></i> 検索

			</button>

		</form>


		<!-- 検索結果件数・処理状態 -->

		<p id="friendSearchStatus" class="fc-search-status" role="status"
			aria-live="polite"></p>


		<!-- 検索結果 -->

		<div id="friendSearchResults" class="fc-request-results"></div>

	</div>

	</dialog>


	<!-- ======================================
         トースト通知
         ====================================== -->

	<div id="toast" class="fc-toast" role="status" aria-live="polite">

	</div>

</body>

</html>
