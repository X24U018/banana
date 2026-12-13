
document.addEventListener("DOMContentLoaded", function() {

    "use strict";

    var contextPath =
        document.body.dataset.contextPath || "";

    var apiUrl = contextPath + "/friend-request";

    var form =
        document.getElementById("addFriendForm");

    var input =
        document.getElementById("friendNameInput");

    var dialog =
        document.getElementById("addFriendDialog");

    if (!form || !input || !dialog) {
        return;
    }

    var submitButton =
        form.querySelector('button[type="submit"]');

    var csrfToken = "";
    var busy = false;

    // 検索結果の表示領域を作成

    var results = document.createElement("div");

    results.id = "friendSearchResults";
    results.style.marginTop = "16px";
    results.style.maxHeight = "300px";
    results.style.overflowY = "auto";

    form.insertAdjacentElement("afterend", results);


    // ======================================
    // APIレスポンス処理
    // ======================================

    function readResponse(response) {

        if (response.status === 401) {

            window.location.href =
                contextPath + "/auth";

            throw new Error("ログインが必要です。");
        }

        return response.json().then(function(data) {

            if (!response.ok || !data.success) {

                throw new Error(
                    data.message || "通信に失敗しました。"
                );
            }

            return data;
        });
    }


    // ======================================
    // メッセージ表示
    // ======================================

    function showMessage(message, isError) {

        results.textContent = "";

        var text = document.createElement("p");

        text.textContent = message;

        text.style.padding = "12px";

        text.style.color =
            isError ? "#ff9ba7" : "#c7d5e0";

        results.appendChild(text);
    }


    // ======================================
    // ユーザー検索
    // ======================================

    function searchUsers(keyword) {

        if (busy) {
            return;
        }

        busy = true;
        submitButton.disabled = true;

        showMessage("検索中...", false);

        fetch(
            apiUrl +
            "?action=search&keyword=" +
            encodeURIComponent(keyword),
            {
                method: "GET",
                credentials: "same-origin",
                cache: "no-store",
                headers: {
                    "Accept": "application/json"
                }
            }

        ).then(readResponse)

        .then(function(data) {

            csrfToken = data.csrfToken || "";

            renderUsers(data.users || []);

        }).catch(function(error) {

            showMessage(error.message, true);

        }).then(function() {

            busy = false;
            submitButton.disabled = false;
        });
    }


    // ======================================
    // 検索結果表示
    // ======================================

    function renderUsers(users) {

        results.textContent = "";

        if (users.length === 0) {

            showMessage(
                "該当するユーザーが見つかりません。",
                false
            );

            return;
        }

        users.forEach(function(user) {

            var card =
                document.createElement("div");

            card.className = "frm-user-card";
            card.style.marginBottom = "10px";

            var row =
                document.createElement("div");

            row.className = "frm-user-row";

            var avatar =
                document.createElement("div");

            avatar.className = "frm-avatar";

            var name =
                user.displayName ||
                user.userName ||
                "ユーザー";

            avatar.textContent =
                name.charAt(0).toUpperCase();

            var info =
                document.createElement("div");

            info.className = "frm-user-info";

            var title =
                document.createElement("h3");

            title.textContent = name;

            var username =
                document.createElement("p");

            username.className = "frm-username";

            username.textContent =
                "@" + (user.userName || "");

            info.appendChild(title);
            info.appendChild(username);

            row.appendChild(avatar);
            row.appendChild(info);

            card.appendChild(row);

            var actions =
                document.createElement("div");

            actions.className = "frm-actions";

            var button =
                document.createElement("button");

            button.type = "button";

            button.className =
                "frm-button frm-primary";


            // フレンド登録済み

            if (user.relationship === "FRIEND") {

                button.textContent = "フレンド登録済み";
                button.disabled = true;


            // 申請済み

            } else if (user.relationship === "SENT") {

                button.textContent = "申請済み";
                button.disabled = true;


            // 相手から申請が届いている

            } else if (
                user.relationship === "RECEIVED"
            ) {

                button.textContent = "申請受信済み";
                button.disabled = true;


            // 新規フレンド申請

            } else if (user.relationship === "NONE") {

                button.textContent = "フレンド申請";

                button.addEventListener(
                    "click",
                    function() {

                        sendRequest(
                            user.userId,
                            button
                        );
                    }
                );

            } else {

                button.textContent = "申請できません";
                button.disabled = true;
            }

            actions.appendChild(button);

            card.appendChild(actions);

            results.appendChild(card);
        });
    }


    // ======================================
    // フレンド申請送信
    // ======================================

    function sendRequest(targetUserId, button) {

        if (busy) {
            return;
        }

        if (!csrfToken) {

            showMessage(
                "もう一度検索してください。",
                true
            );

            return;
        }

        busy = true;

        button.disabled = true;
        submitButton.disabled = true;

        button.textContent = "送信中...";

        var body =
            "action=send" +

            "&targetUserId=" +
            encodeURIComponent(targetUserId) +

            "&csrfToken=" +
            encodeURIComponent(csrfToken);

        fetch(apiUrl, {

            method: "POST",

            credentials: "same-origin",

            headers: {

                "Content-Type":
                    "application/x-www-form-urlencoded;charset=UTF-8",

                "Accept":
                    "application/json"
            },

            body: body

        }).then(readResponse)

        .then(function(data) {

            button.textContent = "申請済み";

            button.className =
                "frm-button frm-secondary";

            button.disabled = true;

        }).catch(function(error) {

            button.textContent =
                "申請失敗・再検索してください";

            button.disabled = true;

            var notice =
                document.createElement("p");

            notice.textContent = error.message;
            notice.style.color = "#ff9ba7";

            results.insertBefore(
                notice,
                results.firstChild
            );

        }).then(function() {

            busy = false;
            submitButton.disabled = false;
        });
    }


    // ======================================
    // 既存の仮実装を停止
    // ======================================

    form.addEventListener(

        "submit",

        function(event) {

            event.preventDefault();

            event.stopImmediatePropagation();

            var keyword = input.value.trim();

            if (!keyword) {

                showMessage(
                    "ユーザー名を入力してください。",
                    true
                );

                return;
            }

            searchUsers(keyword);
        },

        true
    );


    // ======================================
    // ダイアログを閉じた場合
    // ======================================

    dialog.addEventListener("close", function() {

        results.textContent = "";
    });
	// ======================================
	// フレンド追加ダイアログの表示
	// ======================================

	var addFriendButton =
	    document.getElementById("addFriendButton");

	var closeFriendButton =
	    document.getElementById("closeFriendDialog");

	if (addFriendButton) {

	    addFriendButton.addEventListener(
	        "click",
	        function(event) {

	            event.preventDefault();
	            event.stopImmediatePropagation();

	            input.value = "";
	            results.textContent = "";

	            if (!dialog.open) {

	                dialog.showModal();
	            }

	            input.focus();

	        },
	        true
	    );
	}

	// ======================================
	// フレンド追加ダイアログを閉じる
	// ======================================

	if (closeFriendButton) {

	    closeFriendButton.addEventListener(
	        "click",
	        function(event) {

	            event.preventDefault();
	            event.stopImmediatePropagation();

	            if (dialog.open) {

	                dialog.close();
	            }

	        },
	        true
	    );
	}
});
