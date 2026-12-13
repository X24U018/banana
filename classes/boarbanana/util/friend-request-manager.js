
document.addEventListener("DOMContentLoaded", function() {

    "use strict";

    var contextPath =
        document.body.dataset.contextPath || "";

    var apiUrl =
        contextPath + "/friend-request";

    var friendsApiUrl =
        contextPath + "/match?action=friends";

    var requestButton =
        document.getElementById("friendRequestButton");

    if (!requestButton) {
        return;
    }

    var csrfToken = "";
    var requests = [];
    var friends = [];

    var receivedCount = 0;
    var sentCount = 0;

    var currentTab = "RECEIVED";
    var busy = false;
    var changed = false;
    var loadVersion = 0;


    // ======================================
    // 申請件数バッジ
    // ======================================

    var badge = document.createElement("span");

    badge.className = "frm-badge";
    badge.hidden = true;

    requestButton.appendChild(badge);


    // ======================================
    // ダイアログ生成
    // ======================================

    var dialog = document.createElement("dialog");

    dialog.id = "friendRequestManagerDialog";

    dialog.className = "frm-dialog";

    dialog.setAttribute(
        "aria-labelledby",
        "frmTitle"
    );

    dialog.innerHTML =
        '<div class="frm-header">' +

            '<div class="frm-heading">' +

                '<div class="frm-heading-icon">' +
                    '<i class="fa-solid fa-user-group"></i>' +
                '</div>' +

                '<div>' +
                    '<h2 id="frmTitle">フレンド管理</h2>' +
                    '<p>フレンド申請と登録済みユーザーを管理</p>' +
                '</div>' +

            '</div>' +

            '<button type="button" ' +
                'class="frm-close" ' +
                'id="frmClose" ' +
                'aria-label="閉じる">' +

                '<i class="fa-solid fa-xmark"></i>' +

            '</button>' +

        '</div>' +

        '<div class="frm-tabs">' +

            '<button type="button" ' +
                'class="frm-tab active" ' +
                'data-tab="RECEIVED">' +

                '受信 <span id="frmReceivedCount">0</span>' +

            '</button>' +

            '<button type="button" ' +
                'class="frm-tab" ' +
                'data-tab="SENT">' +

                '送信 <span id="frmSentCount">0</span>' +

            '</button>' +

            '<button type="button" ' +
                'class="frm-tab" ' +
                'data-tab="FRIENDS">' +

                'フレンド <span id="frmFriendCount">0</span>' +

            '</button>' +

        '</div>' +

        '<div id="frmNotice" ' +
            'class="frm-notice" ' +
            'role="status" hidden></div>' +

        '<div id="frmList" class="frm-list"></div>' +

        '<div class="frm-footer">' +

            '<span>BOAR BANANA COMMUNITY</span>' +

            '<button type="button" ' +
                'class="frm-button frm-secondary" ' +
                'id="frmRefresh">' +

                '<i class="fa-solid fa-rotate-right"></i> ' +
                '更新' +

            '</button>' +

        '</div>';

    document.body.appendChild(dialog);


    // ======================================
    // HTML要素取得
    // ======================================

    var closeButton =
        document.getElementById("frmClose");

    var refreshButton =
        document.getElementById("frmRefresh");

    var listElement =
        document.getElementById("frmList");

    var noticeElement =
        document.getElementById("frmNotice");

    var receivedCountElement =
        document.getElementById("frmReceivedCount");

    var sentCountElement =
        document.getElementById("frmSentCount");

    var friendCountElement =
        document.getElementById("frmFriendCount");

    var tabs =
        dialog.querySelectorAll(".frm-tab");


    // ======================================
    // API共通処理
    // ======================================

    function readResponse(response) {

        if (response.status === 401) {

            window.location.href =
                contextPath + "/auth";

            throw new Error(
                "ログインが必要です。"
            );
        }

        return response.json().then(function(data) {

            if (!response.ok || !data.success) {

                throw new Error(
                    data.message ||
                    "通信に失敗しました。"
                );
            }

            return data;

        });
    }


    // ======================================
    // 申請一覧取得
    // ======================================

    function loadRequests() {

        return fetch(
            apiUrl + "?action=list",
            {
                method: "GET",
                credentials: "same-origin",
                cache: "no-store",
                headers: {
                    "Accept": "application/json"
                }
            }
        ).then(readResponse);
    }


    // ======================================
    // 登録済みフレンド取得
    // ======================================

    function loadFriends() {

        return fetch(
            friendsApiUrl,
            {
                method: "GET",
                credentials: "same-origin",
                cache: "no-store",
                headers: {
                    "Accept": "application/json"
                }
            }
        ).then(readResponse);
    }


    // ======================================
    // 一覧更新
    // ======================================

    function refreshAll() {

        var version = ++loadVersion;

        return Promise.all([
            loadRequests(),
            loadFriends()
        ]).then(function(results) {

            if (version !== loadVersion) {
                return;
            }

            var requestData = results[0];
            var friendData = results[1];

            csrfToken =
                requestData.csrfToken || "";

            requests =
                requestData.requests || [];

            friends =
                friendData.friends || [];

            receivedCount =
                Number(requestData.receivedCount) || 0;

            sentCount =
                Number(requestData.sentCount) || 0;

            updateCounts();

            renderList();

        });
    }


    // ======================================
    // 件数表示
    // ======================================

    function updateCounts() {

        receivedCountElement.textContent =
            receivedCount;

        sentCountElement.textContent =
            sentCount;

        friendCountElement.textContent =
            friends.length;

        badge.textContent =
            receivedCount > 99
                ? "99+"
                : String(receivedCount);

        badge.hidden =
            receivedCount === 0;
    }


    // ======================================
    // 通知表示
    // ======================================

    function showNotice(message, type) {

        noticeElement.textContent = message;

        noticeElement.className =
            "frm-notice " + type;

        noticeElement.hidden = false;
    }


    function clearNotice() {

        noticeElement.textContent = "";

        noticeElement.hidden = true;
    }


    // ======================================
    // 空の一覧
    // ======================================

    function showEmpty(title, description) {

        listElement.textContent = "";

        var empty =
            document.createElement("div");

        empty.className = "frm-empty";

        var icon =
            document.createElement("i");

        icon.className =
            "fa-solid fa-user-group";

        var heading =
            document.createElement("h3");

        heading.textContent = title;

        var text =
            document.createElement("p");

        text.textContent = description;

        empty.appendChild(icon);
        empty.appendChild(heading);
        empty.appendChild(text);

        listElement.appendChild(empty);
    }


    // ======================================
    // タブ切り替え
    // ======================================

    function selectTab(tabName) {

        currentTab = tabName;

        for (var i = 0; i < tabs.length; i++) {

            var active =
                tabs[i].getAttribute("data-tab")
                === tabName;

            tabs[i].classList.toggle(
                "active",
                active
            );

            tabs[i].setAttribute(
                "aria-pressed",
                String(active)
            );
        }

        renderList();
    }


    // ======================================
    // 一覧描画
    // ======================================

    function renderList() {

        listElement.textContent = "";

        var items;

        if (currentTab === "FRIENDS") {

            items = friends;

        } else {

            items = requests.filter(
                function(item) {

                    return item.direction
                        === currentTab;
                }
            );
        }

        if (items.length === 0) {

            if (currentTab === "RECEIVED") {

                showEmpty(
                    "受信した申請はありません",
                    "新しいフレンド申請はここに表示されます。"
                );

            } else if (currentTab === "SENT") {

                showEmpty(
                    "送信した申請はありません",
                    "送信したフレンド申請はここに表示されます。"
                );

            } else {

                showEmpty(
                    "フレンドがいません",
                    "フレンドを追加して交流を始めましょう。"
                );
            }

            return;
        }

        items.forEach(function(item) {

            listElement.appendChild(
                createUserCard(item)
            );
        });
    }


    // ======================================
    // ユーザー情報カード生成
    // ======================================

    function createUserCard(item) {

        var card =
            document.createElement("div");

        card.className = "frm-user-card";

        var userRow =
            document.createElement("div");

        userRow.className = "frm-user-row";

        var avatar =
            document.createElement("div");

        avatar.className = "frm-avatar";

        var name =
            item.displayName ||
            item.userName ||
            "ユーザー";

        setAvatar(
            avatar,
            name,
            item.profileImageUrl
        );

        var info =
            document.createElement("div");

        info.className = "frm-user-info";

        var displayName =
            document.createElement("h3");

        displayName.textContent = name;

        var userName =
            document.createElement("p");

        userName.className = "frm-username";

        userName.textContent =
            "@" + (item.userName || "");

        info.appendChild(displayName);
        info.appendChild(userName);

        var status =
            document.createElement("p");

        status.className = "frm-user-status";

        if (currentTab === "RECEIVED") {

            status.textContent =
                "フレンド申請が届いています";

        } else if (currentTab === "SENT") {

            status.textContent =
                "相手の承認を待っています";

        } else {

            status.textContent =
                "フレンド登録済み";
        }

        info.appendChild(status);

        if (item.requestedAt) {

            var date =
                document.createElement("p");

            date.className = "frm-date";

            date.textContent =
                "申請日時：" + item.requestedAt;

            info.appendChild(date);
        }

        userRow.appendChild(avatar);
        userRow.appendChild(info);

        card.appendChild(userRow);

        var actions =
            document.createElement("div");

        actions.className = "frm-actions";


        // 受信した申請

        if (currentTab === "RECEIVED") {

            actions.appendChild(
                createActionButton(
                    "承認",
                    "frm-primary",
                    "fa-check",
                    function() {

                        executeAction(
                            "accept",
                            item.friendId
                        );
                    }
                )
            );

            actions.appendChild(
                createActionButton(
                    "拒否",
                    "frm-danger",
                    "fa-xmark",
                    function() {

                        if (window.confirm(
                            name + " の申請を拒否しますか？"
                        )) {

                            executeAction(
                                "reject",
                                item.friendId
                            );
                        }
                    }
                )
            );


        // 送信した申請

        } else if (currentTab === "SENT") {

            actions.appendChild(
                createActionButton(
                    "申請を取り消す",
                    "frm-secondary",
                    "fa-ban",
                    function() {

                        if (window.confirm(
                            "申請を取り消しますか？"
                        )) {

                            executeAction(
                                "cancel",
                                item.friendId
                            );
                        }
                    }
                )
            );


        // 登録済みフレンド

        } else {

            actions.appendChild(
                createActionButton(
                    "フレンド解除",
                    "frm-danger",
                    "fa-user-minus",
                    function() {

                        if (window.confirm(
                            name +
                            " とのフレンド関係を解除しますか？"
                        )) {

                            executeAction(
                                "remove",
                                item.friendId
                            );
                        }
                    }
                )
            );
        }

        card.appendChild(actions);

        return card;
    }


    // ======================================
    // プロフィール画像
    // ======================================

    function setAvatar(element, name, imageUrl) {

        element.textContent =
            name.charAt(0).toUpperCase();

        if (!imageUrl) {
            return;
        }

        var url;

        try {

            if (
                imageUrl.indexOf("http://") === 0 ||
                imageUrl.indexOf("https://") === 0
            ) {

                url = new URL(imageUrl);

            } else {

                url = new URL(
                    contextPath + "/" +
                    imageUrl.replace(/^\/+/, ""),
                    window.location.origin
                );
            }

            if (
                url.protocol !== "http:" &&
                url.protocol !== "https:"
            ) {
                return;
            }

        } catch (error) {
            return;
        }

        var image =
            document.createElement("img");

        image.alt = "";

        image.addEventListener(
            "error",
            function() {

                element.textContent =
                    name.charAt(0).toUpperCase();
            }
        );

        element.textContent = "";

        element.appendChild(image);

        image.src = url.href;
    }


    // ======================================
    // 操作ボタン生成
    // ======================================

    function createActionButton(
        label,
        style,
        iconClass,
        callback
    ) {

        var button =
            document.createElement("button");

        button.type = "button";

        button.className =
            "frm-button " + style;

        button.disabled = busy;

        var icon =
            document.createElement("i");

        icon.className =
            "fa-solid " + iconClass;

        button.appendChild(icon);

        button.appendChild(
            document.createTextNode(
                " " + label
            )
        );

        button.addEventListener(
            "click",
            callback
        );

        return button;
    }


    // ======================================
    // 二重操作防止
    // ======================================

    function setBusy(value) {

        busy = value;

        var buttons =
            dialog.querySelectorAll("button");

        for (var i = 0; i < buttons.length; i++) {

            buttons[i].disabled = value;
        }
    }


    // ======================================
    // 承認・拒否・取消・解除
    // ======================================

    function executeAction(action, friendId) {

        if (busy) {
            return;
        }

        if (!csrfToken) {

            showNotice(
                "一覧を更新してから操作してください。",
                "error"
            );

            return;
        }

        if (!friendId || Number(friendId) <= 0) {

            showNotice(
                "フレンド関係IDが不正です。",
                "error"
            );

            return;
        }

        clearNotice();

        setBusy(true);

        var body =
            "action=" +
            encodeURIComponent(action) +

            "&friendId=" +
            encodeURIComponent(friendId) +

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

            if (
                action === "accept" ||
                action === "remove"
            ) {

                changed = true;
            }

            showNotice(
                data.message || "操作が完了しました。",
                "success"
            );

            return refreshAll();

        }).catch(function(error) {

            showNotice(
                error.message ||
                "処理に失敗しました。",
                "error"
            );

            return refreshAll().catch(function() {

                // 更新失敗時は通知を維持する
            });

        }).then(function() {

            setBusy(false);

            renderList();
        });
    }


    // ======================================
    // ダイアログ表示
    // ======================================

    function openDialog() {

        if (dialog.open) {
            return;
        }

        clearNotice();

        currentTab = "RECEIVED";

        selectTab("RECEIVED");

        dialog.showModal();

        showEmpty(
            "読み込み中",
            "フレンド情報を取得しています。"
        );

        setBusy(true);

        refreshAll().catch(function(error) {

            showNotice(
                error.message,
                "error"
            );

            showEmpty(
                "取得に失敗しました",
                "更新ボタンを押してください。"
            );

        }).then(function() {

            setBusy(false);
        });
    }


    // ======================================
    // ダイアログを閉じる
    // ======================================

    function closeDialog() {

        if (busy) {
            return;
        }

        dialog.close();
    }


    // ======================================
    // 既存の仮実装イベントを停止
    // ======================================

    requestButton.addEventListener(
        "click",
        function(event) {

            event.preventDefault();

            event.stopImmediatePropagation();

            openDialog();

        },
        true
    );


    // ======================================
    // 閉じるボタン
    // ======================================

    closeButton.addEventListener(
        "click",
        closeDialog
    );


    // ======================================
    // 更新ボタン
    // ======================================

    refreshButton.addEventListener(
        "click",
        function() {

            if (busy) {
                return;
            }

            clearNotice();

            setBusy(true);

            refreshAll().catch(function(error) {

                showNotice(
                    error.message,
                    "error"
                );

            }).then(function() {

                setBusy(false);
            });
        }
    );


    // ======================================
    // タブイベント
    // ======================================

    for (var i = 0; i < tabs.length; i++) {

        tabs[i].addEventListener(
            "click",
            function() {

                if (busy) {
                    return;
                }

                selectTab(
                    this.getAttribute("data-tab")
                );
            }
        );
    }


    // ======================================
    // ESCキー
    // ======================================

    dialog.addEventListener(
        "cancel",
        function(event) {

            if (busy) {
                event.preventDefault();
            }
        }
    );


    // ======================================
    // フレンド一覧への反映
    // ======================================

    dialog.addEventListener(
        "close",
        function() {

            if (changed) {

                window.location.reload();
            }
        }
    );


    // ======================================
    // 初期件数取得
    // ======================================

    function refreshBadge() {

        if (dialog.open || busy) {
            return;
        }

        var version = ++loadVersion;

        loadRequests().then(function(data) {

            if (version !== loadVersion) {
                return;
            }

            csrfToken =
                data.csrfToken || "";

            receivedCount =
                Number(data.receivedCount) || 0;

            sentCount =
                Number(data.sentCount) || 0;

            updateCounts();

        }).catch(function(error) {

            console.error(
                "フレンド申請件数取得エラー:",
                error
            );
        });
    }

    refreshBadge();


    // ======================================
    // 30秒ごとに申請件数を確認
    // ======================================

    window.setInterval(
        refreshBadge,
        30000
    );


    // ======================================
    // タブに戻った場合も件数更新
    // ======================================

    window.addEventListener(
        "focus",
        refreshBadge
    );

});
