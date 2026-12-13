
"use strict";

document.addEventListener("DOMContentLoaded", function () {

    // ========================================
    // 初期設定
    // ========================================

    var invitationList =
        document.getElementById("invitationList");

    var pendingCount =
        document.getElementById("pendingCount");

    var toast =
        document.getElementById("toast");

    var filterEmpty =
        document.getElementById("filterEmpty");

    var filterButtons =
        document.querySelectorAll(".filter-button");

    var toastTimer = null;

    // 現在選択しているフィルター
    var currentFilter = "ALL";

    // ServletのURL
    var contextPath = "";

    var path = window.location.pathname;

    if (path.endsWith("/game-invite")) {
        contextPath = path.substring(
            0,
            path.length - "/game-invite".length
        );
    }

    var servletUrl = contextPath + "/game-invite";


    // ========================================
    // 通知メッセージ表示
    // ========================================

    function showToast(message) {

        if (!toast) {
            return;
        }

        toast.textContent = message;

        toast.classList.add("show");

        if (toastTimer !== null) {
            clearTimeout(toastTimer);
        }

        toastTimer = setTimeout(function () {

            toast.classList.remove("show");

        }, 3200);
    }


    // ========================================
    // 未対応の招待件数を更新
    // ========================================

    function updatePendingCount() {

        if (!pendingCount) {
            return;
        }

        var pendingCards =
            document.querySelectorAll(
                '.invitation-card[data-status="PENDING"]'
            );

        pendingCount.textContent =
            String(pendingCards.length);
    }


    // ========================================
    // フィルター処理
    // ========================================

    function applyFilter() {

        var cards =
            document.querySelectorAll(".invitation-card");

        var visibleCount = 0;

        for (var i = 0; i < cards.length; i++) {

            var card = cards[i];

            var status =
                card.getAttribute("data-status");

            var visible =
                currentFilter === "ALL"
                || currentFilter === status;

            card.hidden = !visible;

            if (visible) {
                visibleCount++;
            }
        }

        // 選択した状態の招待が存在しない場合
        if (filterEmpty) {

            filterEmpty.hidden =
                visibleCount !== 0;
        }
    }


    // ========================================
    // フィルターボタン
    // ========================================

    for (var i = 0; i < filterButtons.length; i++) {

        filterButtons[i].addEventListener(
            "click",
            function () {

                currentFilter =
                    this.getAttribute("data-filter")
                    || "ALL";

                // activeを切り替える
                for (
                    var j = 0;
                    j < filterButtons.length;
                    j++
                ) {

                    filterButtons[j].classList.remove(
                        "active"
                    );

                }

                this.classList.add("active");

                applyFilter();
            }
        );
    }


    // ========================================
    // 参加・辞退成功後の画面更新
    // ========================================

    function updateInvitationCard(
        card,
        action
    ) {

        var statusBadge =
            card.querySelector(".status-badge");

        var actions =
            card.querySelector(".invitation-actions");

        if (action === "accept") {

            card.setAttribute(
                "data-status",
                "ACCEPTED"
            );

            if (statusBadge) {

                statusBadge.className =
                    "status-badge accepted";

                statusBadge.textContent =
                    "参加済み";
            }

            if (actions) {

                actions.innerHTML =
                    '<span class="completed-message">'
                    + 'この招待には参加済みです。'
                    + '</span>';
            }

        } else if (action === "decline") {

            card.setAttribute(
                "data-status",
                "DECLINED"
            );

            if (statusBadge) {

                statusBadge.className =
                    "status-badge declined";

                statusBadge.textContent =
                    "辞退済み";
            }

            if (actions) {

                actions.innerHTML =
                    '<span class="completed-message">'
                    + 'この招待は辞退しました。'
                    + '</span>';
            }
        }

        updatePendingCount();

        applyFilter();
    }


    // ========================================
    // 参加・辞退の通信処理
    // ========================================

    function sendInvitationAction(
        invitationId,
        action,
        card
    ) {

        // 同じカード内のボタンを取得
        var buttons =
            card.querySelectorAll(".action-button");

        // 二重送信を防止
        for (var i = 0; i < buttons.length; i++) {
            buttons[i].disabled = true;
        }

        // Servletに送信するデータ
        var body =
            "action=" + encodeURIComponent(action)
            + "&invitationId="
            + encodeURIComponent(invitationId);

        fetch(servletUrl, {

            method: "POST",

            headers: {
                "Content-Type":
                    "application/x-www-form-urlencoded; charset=UTF-8"
            },

            credentials: "same-origin",

            body: body

        })
        .then(function (response) {

            if (!response.ok) {

                throw new Error(
                    "通信エラー：" + response.status
                );
            }

            return response.json();

        })
        .then(function (data) {

            if (!data.success) {

                throw new Error(
                    data.message || "処理に失敗しました。"
                );
            }

            // サーバー側の処理が成功した場合だけ更新
            updateInvitationCard(
                card,
                action
            );

            showToast(
                data.message || "処理が完了しました。"
            );

        })
        .catch(function (error) {

            showToast(
                error.message || "通信に失敗しました。"
            );

            // 失敗時はボタンを再度有効化
            for (
                var i = 0;
                i < buttons.length;
                i++
            ) {

                buttons[i].disabled = false;
            }
        });
    }


    // ========================================
    // 参加・辞退ボタンのクリック処理
    // ========================================

    if (invitationList) {

        invitationList.addEventListener(
            "click",
            function (event) {

                var button =
                    event.target.closest(".action-button");

                if (!button || button.disabled) {
                    return;
                }

                var card =
                    button.closest(".invitation-card");

                if (!card) {
                    return;
                }

                var invitationId =
                    button.getAttribute(
                        "data-invitation-id"
                    );

                var action =
                    button.getAttribute("data-action");

                if (!invitationId) {

                    showToast(
                        "招待IDを取得できませんでした。"
                    );

                    return;
                }

                if (
                    action !== "accept"
                    && action !== "decline"
                ) {

                    showToast(
                        "不明な操作です。"
                    );

                    return;
                }

                sendInvitationAction(
                    invitationId,
                    action,
                    card
                );
            }
        );
    }


    // ========================================
    // 初期表示
    // ========================================

    updatePendingCount();

    applyFilter();

});
