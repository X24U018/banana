
"use strict";

// 検索処理はServletが担当する。
// JavaScriptは画面操作・参加申請・ゲーム招待を担当する。

document.addEventListener("DOMContentLoaded", function () {

    var form = document.getElementById("matchingForm");
    var searchButton = document.getElementById("searchButton");
    var resetButton = document.getElementById("resetButton");
    var dialog = document.getElementById("profileDialog");
    var toast = document.getElementById("toast");
    var toastTimer = null;

    var contextPath =
        document.body.getAttribute("data-context-path") || "";

    // ==========================================
    // 通知メッセージ表示
    // ==========================================

    function notify(message) {

        if (!toast) {
            console.log(message);
            return;
        }

        toast.textContent = message;
        toast.classList.add("show");

        clearTimeout(toastTimer);

        toastTimer = setTimeout(function () {
            toast.classList.remove("show");
        }, 3200);
    }

    // ==========================================
    // マッチング検索
    // ==========================================

    if (form) {

        form.addEventListener("submit", function (event) {

            if (!form.checkValidity()) {
                event.preventDefault();
                form.reportValidity();
                return;
            }

            if (searchButton) {
                searchButton.disabled = true;
                searchButton.textContent = "検索中...";
            }
        });
    }

    // ==========================================
    // 条件リセット
    // ==========================================

    if (resetButton && form) {

        resetButton.addEventListener("click", function () {

            form.reset();
            window.location.href = form.action;
        });
    }

    // ==========================================
    // プロフィール表示
    // ==========================================

    var profileButtons =
        document.querySelectorAll(".profile-button");

    for (var i = 0; i < profileButtons.length; i++) {

        profileButtons[i].addEventListener("click", function () {

            var name =
                this.getAttribute("data-name") || "";

            var bio =
                this.getAttribute("data-bio") ||
                "自己紹介はありません。";

            var mode =
                this.getAttribute("data-mode") || "-";

            var rank =
                this.getAttribute("data-rank") || "-";

            var style =
                this.getAttribute("data-style") || "-";

            var dialogName =
                document.getElementById("dialogName");

            var dialogBio =
                document.getElementById("dialogBio");

            var dialogDetails =
                document.getElementById("dialogDetails");

            if (dialogName) {
                dialogName.textContent = name;
            }

            if (dialogBio) {
                dialogBio.textContent = bio;
            }

            if (dialogDetails) {
                dialogDetails.textContent =
                    "モード: " + mode +
                    " / ランク: " + rank +
                    " / プレイスタイル: " + style;
            }

            if (dialog &&
                typeof dialog.showModal === "function") {
                dialog.showModal();
            }
        });
    }

    // ==========================================
    // プロフィールを閉じる
    // ==========================================

    function closeProfileDialog() {

        if (dialog &&
            typeof dialog.close === "function") {
            dialog.close();
        }
    }

    var closeDialog =
        document.getElementById("closeDialog");

    var dialogCloseButton =
        document.getElementById("dialogCloseButton");

    if (closeDialog) {
        closeDialog.addEventListener(
            "click", closeProfileDialog);
    }

    if (dialogCloseButton) {
        dialogCloseButton.addEventListener(
            "click", closeProfileDialog);
    }

    if (dialog) {

        dialog.addEventListener("click", function (event) {

            if (event.target === dialog) {
                closeProfileDialog();
            }
        });
    }

    // ==========================================
    // 参加申請・キャンセル
    // ==========================================

    var requestButtons =
        document.querySelectorAll(".request-button");

    for (var j = 0; j < requestButtons.length; j++) {

        requestButtons[j].addEventListener("click", function () {

            var button = this;

            var targetUserId =
                button.getAttribute("data-user-id");

            var requested =
                button.getAttribute("data-requested") === "true";

            var operation =
                requested ? "cancel" : "request";

            if (!form) {
                notify("検索フォームが見つかりません。");
                return;
            }

            if (!targetUserId) {
                notify("ユーザーIDを取得できませんでした。");
                return;
            }

            button.disabled = true;

            var url = form.action;

            var body =
                "action=matchRequest" +
                "&targetUserId=" +
                encodeURIComponent(targetUserId) +
                "&operation=" +
                encodeURIComponent(operation);

            fetch(url, {
                method: "POST",
                headers: {
                    "Content-Type":
                        "application/x-www-form-urlencoded; charset=UTF-8"
                },
                body: body,
                credentials: "same-origin"
            })
            .then(function (response) {

                if (!response.ok) {
                    throw new Error(
                        "通信エラー: " + response.status);
                }

                return response.json();
            })
            .then(function (data) {

                if (!data.success) {
                    throw new Error(
                        data.message ||
                        "申請処理に失敗しました。");
                }

                button.setAttribute(
                    "data-requested",
                    String(data.requested));

                button.textContent =
                    data.requested
                        ? "申請を取り消す"
                        : "参加申請";

                notify(
                    data.requested
                        ? "参加申請が完了しました。"
                        : "参加申請を取り消しました。"
                );
            })
            .catch(function (error) {

                console.error("参加申請エラー:", error);
                notify(error.message);
            })
            .finally(function () {

                button.disabled = false;
            });
        });
    }

    // ==========================================
    // ゲーム招待送信
    // ==========================================

    var inviteButtons =
        document.querySelectorAll(".invite-button");

    console.log(
        "ゲーム招待ボタン数:", inviteButtons.length
    );

    for (var k = 0; k < inviteButtons.length; k++) {

        inviteButtons[k].addEventListener("click", function () {

            var button = this;

            var receiverUserId =
                button.getAttribute("data-user-id");

            var gameSelect =
                document.getElementById("gameId");

            var gameId =
                gameSelect ? gameSelect.value : "";

            if (!receiverUserId) {
                notify("招待先ユーザーを取得できませんでした。");
                return;
            }

            if (!gameId) {
                notify("招待するゲームを選択してください。");
                return;
            }

            // 仮のロビーID
            // 後で実際のロビー機能と連携する
            var lobbyId = "LOBBY-" + Date.now();

            var body = new URLSearchParams();

            body.append("receiverUserId", receiverUserId);
            body.append("gameId", gameId);
            body.append("lobbyId", lobbyId);
            body.append(
                "message",
                "一緒にゲームをしませんか？"
            );

            var url =
                contextPath + "/game-invite/send";

            console.log("========== 招待送信 ==========");
            console.log("送信先:", url);
            console.log("送信データ:", body.toString());

            button.disabled = true;
            button.textContent = "送信中...";

            fetch(url, {
                method: "POST",
                headers: {
                    "Content-Type":
                        "application/x-www-form-urlencoded; charset=UTF-8"
                },
                credentials: "same-origin",
                body: body.toString()
            })
            .then(function (response) {

                console.log(
                    "HTTPステータス:", response.status
                );

                return response.json().then(function (data) {

                    console.log(
                        "Servletからの応答:", data
                    );

                    if (!response.ok || !data.success) {
                        throw new Error(
                            data.message ||
                            "招待の送信に失敗しました。"
                        );
                    }

                    return data;
                });
            })
            .then(function (data) {

                console.log(
                    "招待送信成功:", data
                );

                notify("ゲーム招待を送信しました！");

                button.textContent = "招待送信済み";
            })
            .catch(function (error) {

                console.error(
                    "ゲーム招待エラー:", error
                );

                notify(
                    "招待送信エラー: " + error.message
                );

                button.textContent = "ゲームに招待";
            })
            .finally(function () {

                console.log(
                    "ゲーム招待の通信処理が終了しました"
                );

                button.disabled = false;
            });
        });
    }

});
