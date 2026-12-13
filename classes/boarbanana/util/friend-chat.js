
document.addEventListener("DOMContentLoaded", function() {

    "use strict";

    var contextPath =
        document.body.dataset.contextPath || "";

    var apiUrl = contextPath + "/match";

    var friends = [];
    var selectedFriend = null;
    var csrfToken = "";

    var toastTimer = null;

    var sending = false;
    var loading = false;
    var polling = false;
    var loadingFriends = false;

    var historyVersion = 0;

    var unreadCounts = {};

    var lastRenderedKey = null;
    var lastFriendsKey = null;

    var POLLING_INTERVAL = 3000;
    var FRIENDS_INTERVAL = 10000;

    var lastFriendsUpdate = 0;

    var avatarColors = [
        "#396a9e",
        "#7860a4",
        "#526173",
        "#387d71",
        "#8a6042"
    ];


    // ======================================
    // HTML要素の取得
    // ======================================

    var friendList =
        document.getElementById("friendList");

    var friendSearch =
        document.getElementById("friendSearch");

    var friendCount =
        document.getElementById("friendCount");

    var messageList =
        document.getElementById("messageList");

    var messageForm =
        document.getElementById("messageForm");

    var messageInput =
        document.getElementById("messageInput");

    var sendButton =
        messageForm.querySelector(
            'button[type="submit"]'
        );

    var chatAvatar =
        document.getElementById("chatAvatar");

    var chatUserName =
        document.getElementById("chatUserName");

    var chatUserStatus =
        document.getElementById("chatUserStatus");

    var profileButton =
        document.getElementById("profileButton");

    var inviteButton =
        document.getElementById("inviteButton");

    var toast =
        document.getElementById("toast");


    // ======================================
    // APIレスポンス処理
    // ======================================

    function readResponse(response) {

        if (response.status === 401) {

            window.location.href =
                contextPath + "/auth";

            var loginError =
                new Error("ログインが必要です。");

            loginError.status = 401;

            return Promise.reject(loginError);
        }

        return response.json().then(function(data) {

            if (!response.ok || !data.success) {

                var error = new Error(
                    data.message ||
                    "通信に失敗しました。"
                );

                error.status = response.status;

                throw error;
            }

            return data;
        });
    }


    // ======================================
    // GETリクエスト
    // ======================================

    function getApi(params) {

        var controller = new AbortController();

        var timeout = setTimeout(function() {

            controller.abort();

        }, 10000);

        return fetch(

            apiUrl + "?" +
            new URLSearchParams(params).toString(),

            {
                method: "GET",

                credentials: "same-origin",

                cache: "no-store",

                signal: controller.signal,

                headers: {
                    "Accept": "application/json"
                }
            }

        ).then(function(response) {

            return readResponse(response);

        }).then(function(data) {

            clearTimeout(timeout);

            return data;

        }, function(error) {

            clearTimeout(timeout);

            throw error;
        });
    }


    // ======================================
    // POSTリクエスト
    // ======================================

    function postApi(params) {

        return fetch(apiUrl, {

            method: "POST",

            credentials: "same-origin",

            headers: {

                "Content-Type":
                    "application/x-www-form-urlencoded;charset=UTF-8",

                "Accept":
                    "application/json"
            },

            body:
                new URLSearchParams(params).toString()

        }).then(function(response) {

            return readResponse(response);
        });
    }


    // ======================================
    // フレンド一覧取得
    // ======================================

    function loadFriends(initial) {

        if (loadingFriends) {

            return Promise.resolve();
        }

        loadingFriends = true;

        lastFriendsUpdate = Date.now();

        if (initial) {

            friendList.textContent =
                "フレンド一覧を読み込み中...";
        }

        return getApi({

            action: "friends"

        }).then(function(data) {

            csrfToken =
                data.csrfToken || csrfToken;

            var newFriends =
                (data.friends || []).map(
                    function(friend) {

                        return {

                            friendId:
                                friend.friendId,

                            userId:
                                Number(friend.userId),

                            userName:
                                friend.userName || "",

                            displayName:
                                friend.displayName ||
                                friend.userName ||
                                "ユーザー",

                            profileImageUrl:
                                friend.profileImageUrl,

                            bio:
                                friend.bio || "",

                            online:
                                friend.online,

                            color:
                                avatarColors[
                                    Number(friend.userId)
                                    % avatarColors.length
                                ]
                        };
                    }
                );

            var key =
                JSON.stringify(newFriends);

            var changed =
                key !== lastFriendsKey;

            friends = newFriends;

            lastFriendsKey = key;


            // ==================================
            // 解除済みフレンドの未読情報を削除
            // ==================================

            Object.keys(unreadCounts).forEach(
                function(userId) {

                    var exists = friends.some(
                        function(friend) {

                            return friend.userId ===
                                Number(userId);
                        }
                    );

                    if (!exists) {

                        delete unreadCounts[userId];
                    }
                }
            );


            // ==================================
            // 選択中のフレンド情報を更新
            // ==================================

            if (selectedFriend) {

                var updatedFriend = null;

                for (
                    var i = 0;
                    i < friends.length;
                    i++
                ) {

                    if (
                        friends[i].userId ===
                        selectedFriend.userId
                    ) {

                        updatedFriend = friends[i];

                        break;
                    }
                }

                if (updatedFriend) {

                    var oldFriend = selectedFriend;

                    selectedFriend = updatedFriend;

                    if (
                        oldFriend.displayName !==
                            updatedFriend.displayName ||

                        oldFriend.profileImageUrl !==
                            updatedFriend.profileImageUrl ||

                        oldFriend.online !==
                            updatedFriend.online
                    ) {

                        updateChatHeader();

                        if (
                            oldFriend.displayName !==
                            updatedFriend.displayName
                        ) {

                            lastRenderedKey = null;
                        }
                    }

                } else {

                    clearSelection();

                    changed = true;
                }
            }


            // ==================================
            // 一覧に変更がある場合だけ再描画
            // ==================================

            if (changed || initial) {

                renderFriends();
            }


            // ==================================
            // 初期表示時に最初の相手を選択
            // ==================================

            if (
                initial &&
                !selectedFriend &&
                friends.length > 0
            ) {

                return selectFriend(friends[0]);
            }

        }).catch(function(error) {

            console.error(
                "フレンド一覧取得エラー:",
                error
            );

            if (initial) {

                friendList.textContent =
                    "フレンド一覧を取得できませんでした。";

                showToast(error.message);
            }

        }).then(function() {

            loadingFriends = false;

            updateInputState();

        }, function(error) {

            loadingFriends = false;

            updateInputState();

            throw error;
        });
    }


    // ======================================
    // オンライン状態の取得
    // ======================================

    function getStatusText(friend) {

        if (friend.online === true) {

            return "オンライン";
        }

        if (friend.online === false) {

            return "オフライン";
        }

        return "状態未取得";
    }


    function getStatusClass(friend) {

        if (friend.online === true) {

            return "online";
        }

        if (friend.online === false) {

            return "offline";
        }

        return "unknown";
    }


    // ======================================
    // プロフィール画像
    // ======================================

    function setAvatar(element, friend) {

        var initial =
            friend.displayName
                .charAt(0)
                .toUpperCase();

        element.textContent = initial;

        element.style.background =
            friend.color;

        if (!friend.profileImageUrl) {

            return;
        }

        try {

            var path = friend.profileImageUrl;

            var url;

            if (/^https?:\/\//i.test(path)) {

                url = new URL(path);

            } else {

                url = new URL(

                    contextPath + "/" +
                    path.replace(/^\/+/, ""),

                    window.location.origin
                );
            }

            if (
                url.protocol !== "http:" &&
                url.protocol !== "https:"
            ) {

                return;
            }

            var image =
                document.createElement("img");

            image.src = url.href;

            image.alt = "";

            image.style.width = "100%";

            image.style.height = "100%";

            image.style.objectFit = "cover";

            image.style.borderRadius = "9px";

            image.addEventListener(
                "error",
                function() {

                    if (
                        image.parentNode === element
                    ) {

                        element.textContent =
                            initial;
                    }
                }
            );

            element.textContent = "";

            element.appendChild(image);

        } catch (error) {

            element.textContent = initial;
        }
    }


    // ======================================
    // フレンド一覧表示
    // ======================================

    function renderFriends() {

        var previousScroll =
            friendList.scrollTop;

        var keyword =
            friendSearch.value
                .trim()
                .toLowerCase();

        var filtered = friends.filter(
            function(friend) {

                return (

                    friend.displayName
                        .toLowerCase()
                        .indexOf(keyword) !== -1

                    ||

                    friend.userName
                        .toLowerCase()
                        .indexOf(keyword) !== -1
                );
            }
        );

        friendCount.textContent =
            filtered.length + "人";

        friendList.textContent = "";

        if (filtered.length === 0) {

            var empty =
                document.createElement("p");

            empty.className = "fc-muted";

            empty.textContent = keyword

                ? "該当するフレンドがいません。"

                : "フレンドが登録されていません。";

            friendList.appendChild(empty);

            return;
        }

        renderFriendGroup(

            "オンライン",

            filtered.filter(function(friend) {

                return friend.online === true;
            })
        );

        renderFriendGroup(

            "オフライン",

            filtered.filter(function(friend) {

                return friend.online === false;
            })
        );

        renderFriendGroup(

            "状態未取得",

            filtered.filter(function(friend) {

                return friend.online !== true
                    && friend.online !== false;
            })
        );

        friendList.scrollTop = previousScroll;
    }


    // ======================================
    // フレンドグループ表示
    // ======================================

    function renderFriendGroup(title, users) {

        if (users.length === 0) {

            return;
        }

        var heading =
            document.createElement("div");

        heading.className =
            "fc-group-title";

        heading.textContent =
            title + " (" + users.length + ")";

        friendList.appendChild(heading);

        users.forEach(function(friend) {

            var button =
                document.createElement("button");

            button.type = "button";

            button.className =
                "fc-friend-item";

            if (
                selectedFriend &&
                selectedFriend.userId ===
                    friend.userId
            ) {

                button.classList.add("active");
            }

            var avatar =
                document.createElement("div");

            avatar.className = "fc-avatar";

            setAvatar(avatar, friend);

            var info =
                document.createElement("div");

            info.className =
                "fc-friend-info";

            var name =
                document.createElement("div");

            name.className =
                "fc-friend-name";

            name.textContent =
                friend.displayName;

            var status =
                document.createElement("div");

            status.className =
                "fc-status " +
                getStatusClass(friend);

            status.textContent =
                getStatusText(friend);

            info.appendChild(name);

            info.appendChild(status);

            button.appendChild(avatar);

            button.appendChild(info);


            // ==================================
            // 未読バッジ
            // ==================================

            var unread =
                unreadCounts[friend.userId] || 0;

            if (unread > 0) {

                var badge =
                    document.createElement("span");

                badge.className =
                    "fc-unread-badge";

                badge.textContent =

                    unread > 99

                        ? "99+"

                        : String(unread);

                badge.setAttribute(

                    "aria-label",

                    "未読メッセージ " +
                    unread + "件"
                );

                button.appendChild(badge);
            }


            // ==================================
            // フレンド選択
            // ==================================

            button.addEventListener(
                "click",
                function() {

                    if (!sending) {

                        selectFriend(friend);
                    }
                }
            );

            friendList.appendChild(button);
        });
    }


    // ======================================
    // チャットヘッダー更新
    // ======================================

    function updateChatHeader() {

        if (!selectedFriend) {

            return;
        }

        chatUserName.textContent =
            selectedFriend.displayName;

        setAvatar(
            chatAvatar,
            selectedFriend
        );

        chatUserStatus.textContent =
            getStatusText(selectedFriend);

        chatUserStatus.className =
            "fc-status " +
            getStatusClass(selectedFriend);

        profileButton.disabled = false;

        inviteButton.disabled = false;
    }


    // ======================================
    // チャット相手選択
    // ======================================

    function selectFriend(friend) {

        if (sending) {

            return Promise.resolve();
        }

        if (
            selectedFriend &&
            selectedFriend.userId === friend.userId
        ) {

            if (!loading) {

                return loadMessages(false);
            }

            return Promise.resolve();
        }

        lastRenderedKey = null;

        selectedFriend = friend;

        updateChatHeader();

        messageInput.value = "";

        renderFriends();

        showEmptyMessage(

            "読み込み中...",

            "チャット履歴を取得しています。"
        );

        return loadMessages(true);
    }


    // ======================================
    // 選択解除
    // ======================================

    function clearSelection() {

        lastRenderedKey = null;

        historyVersion++;

        selectedFriend = null;

        loading = false;

        chatAvatar.textContent = "?";

        chatAvatar.style.background = "";

        chatUserName.textContent =
            "フレンドを選択";

        chatUserStatus.textContent = "";

        chatUserStatus.className = "fc-muted";

        profileButton.disabled = true;

        inviteButton.disabled = true;

        messageInput.value = "";

        updateInputState();

        showEmptyMessage(

            "チャットを始めましょう",

            "フレンドを選択してください。"
        );
    }


    // ======================================
    // 入力欄の制御
    // ======================================

    function updateInputState() {

        var disabled =
            !selectedFriend || sending;

        messageInput.disabled = disabled;

        sendButton.disabled =
            disabled || !csrfToken;
    }


    // ======================================
    // 空のチャット画面
    // ======================================

    function showEmptyMessage(title, description) {

        messageList.textContent = "";

        var box =
            document.createElement("div");

        box.className = "fc-empty";

        var icon =
            document.createElement("i");

        icon.className =
            "fa-solid fa-comments";

        var heading =
            document.createElement("h3");

        heading.textContent = title;

        var text =
            document.createElement("p");

        text.textContent = description;

        box.appendChild(icon);

        box.appendChild(heading);

        box.appendChild(text);

        messageList.appendChild(box);
    }


    // ======================================
    // チャット履歴取得
    // ======================================

    function loadMessages(forceScroll) {

        if (!selectedFriend) {

            return Promise.resolve();
        }

        var targetUserId =
            selectedFriend.userId;

        var version = ++historyVersion;

        loading = true;

        updateInputState();

        return getApi({

            action: "messages",

            targetUserId:
                String(targetUserId)

        }).then(function(data) {

            if (
                version !== historyVersion ||
                !selectedFriend ||
                selectedFriend.userId !==
                    targetUserId
            ) {

                return;
            }

            csrfToken =
                data.csrfToken || csrfToken;

            var messages =
                data.messages || [];

            var key =
                targetUserId + ":" +
                JSON.stringify(messages);

            if (key !== lastRenderedKey) {

                var firstRender =
                    lastRenderedKey === null;

                renderMessages(

                    messages,

                    firstRender || forceScroll
                );

                lastRenderedKey = key;
            }

            return markMessagesAsRead(

                targetUserId,

                messages,

                version
            );

        }).catch(function(error) {

            if (version !== historyVersion) {

                return;
            }

            if (error.status === 403) {

                clearSelection();

                renderFriends();

                showToast(error.message);

                return loadFriends(false);
            }

            console.error(

                "チャット履歴取得エラー:",

                error
            );

            if (lastRenderedKey === null) {

                showEmptyMessage(

                    "取得に失敗しました",

                    error.message
                );
            }

        }).then(function() {

            if (version === historyVersion) {

                loading = false;

                updateInputState();
            }

        }, function(error) {

            if (version === historyVersion) {

                loading = false;

                updateInputState();
            }

            throw error;
        });
    }


    // ======================================
    // 既読処理
    // ======================================

    function markMessagesAsRead(
        targetUserId,
        messages,
        version
    ) {

        if (
            version !== historyVersion ||
            document.hidden ||
            !document.hasFocus() ||
            !selectedFriend ||
            selectedFriend.userId !==
                targetUserId ||
            document.querySelector("dialog[open]")
        ) {

            return Promise.resolve();
        }


        // 最新メッセージ付近を表示している場合

        var nearBottom =

            messageList.scrollHeight -

            messageList.scrollTop -

            messageList.clientHeight < 80;

        if (!nearBottom) {

            return Promise.resolve();
        }

        var lastMessageId = 0;

        messages.forEach(function(message) {

            if (!message.mine && !message.read) {

                lastMessageId = Math.max(

                    lastMessageId,

                    Number(message.messageId)
                );
            }
        });

        if (!lastMessageId || !csrfToken) {

            return Promise.resolve();
        }

        return postApi({

            action: "read",

            targetUserId:
                String(targetUserId),

            lastMessageId:
                String(lastMessageId),

            csrfToken:
                csrfToken

        }).catch(function(error) {

            console.error(

                "既読更新エラー:",

                error
            );
        });
    }


    // ======================================
    // 未読件数取得
    // ======================================

    function loadUnreadCounts() {

        var targets = friends.slice();

        var requests = targets.map(
            function(friend) {

                return getApi({

                    action: "unread",

                    targetUserId:
                        String(friend.userId)

                }).then(function(data) {

                    return {

                        userId: friend.userId,

                        count:
                            Number(data.unreadCount)
                            || 0
                    };

                }).catch(function(error) {

                    console.error(

                        "未読件数取得エラー:",

                        error
                    );

                    return null;
                });
            }
        );

        return Promise.all(requests).then(
            function(results) {

                var changed = false;

                results.forEach(function(result) {

                    if (!result) {

                        return;
                    }

                    var exists = friends.some(
                        function(friend) {

                            return friend.userId ===
                                result.userId;
                        }
                    );

                    if (!exists) {

                        return;
                    }

                    if (
                        unreadCounts[result.userId]
                        !== result.count
                    ) {

                        unreadCounts[result.userId] =
                            result.count;

                        changed = true;
                    }
                });

                if (changed) {

                    renderFriends();
                }
            }
        );
    }


    // ======================================
    // チャット履歴表示
    // ======================================

    function renderMessages(
        messages,
        forceScroll
    ) {

        var previousScroll =
            messageList.scrollTop;

        var nearBottom =

            messageList.scrollHeight -

            messageList.scrollTop -

            messageList.clientHeight < 80;

        messageList.textContent = "";

        if (messages.length === 0) {

            showEmptyMessage(

                "最初のメッセージを送信しよう",

                "フレンドとのチャットを始めましょう。"
            );

            return;
        }

        var previousDate = "";

        messages.forEach(function(message) {

            var sentAt =
                message.sentAt || "";

            var date =
                sentAt.substring(0, 10);

            var time =
                sentAt.substring(11, 16);


            // ==================================
            // 日付区切り
            // ==================================

            if (date !== previousDate) {

                var dateLabel =
                    document.createElement("div");

                dateLabel.className =
                    "fc-date-label";

                dateLabel.textContent = date;

                messageList.appendChild(
                    dateLabel
                );

                previousDate = date;
            }


            // ==================================
            // メッセージ本体
            // ==================================

            var row =
                document.createElement("div");

            row.className = "fc-message";

            if (message.mine) {

                row.classList.add("mine");
            }


            // ==================================
            // 送信者と送信時刻
            // ==================================

            var meta =
                document.createElement("div");

            meta.className =
                "fc-message-meta";

            meta.textContent =

                (
                    message.mine

                        ? "自分"

                        : selectedFriend.displayName
                )

                + "　" + time;


            // ==================================
            // 吹き出し
            // ==================================

            var bubble =
                document.createElement("div");

            bubble.className =
                "fc-message-bubble";

            bubble.textContent =
                message.messageText || "";

            row.appendChild(meta);

            row.appendChild(bubble);


            // ==================================
            // 既読状態
            // ==================================

            if (message.mine) {

                var readStatus =
                    document.createElement("span");

                readStatus.className =
                    "fc-muted";

                readStatus.style.fontSize =
                    "11px";

                if (message.read) {

                    readStatus.textContent =
                        "既読";

                    readStatus.style.color =
                        "#66c0f4";

                } else {

                    readStatus.textContent =
                        "送信済み";
                }

                row.appendChild(readStatus);
            }

            messageList.appendChild(row);
        });


        // ==================================
        // スクロール位置維持
        // ==================================

        if (forceScroll || nearBottom) {

            messageList.scrollTop =
                messageList.scrollHeight;

        } else {

            messageList.scrollTop =
                previousScroll;
        }
    }


    // ======================================
    // メッセージ送信
    // ======================================

    messageForm.addEventListener(

        "submit",

        function(event) {

            event.preventDefault();

            if (!selectedFriend || sending) {

                return;
            }

            var text =
                messageInput.value.trim();

            if (!text) {

                return;
            }

            if (text.length > 1000) {

                showToast(

                    "1000文字以内で入力してください。"
                );

                return;
            }

            if (!csrfToken) {

                showToast(

                    "画面を再読み込みしてください。"
                );

                return;
            }

            var targetUserId =
                selectedFriend.userId;

            sending = true;


            // 古い履歴取得処理を無効化

            historyVersion++;

            loading = false;

            updateInputState();

            postApi({

                action: "send",

                targetUserId:
                    String(targetUserId),

                messageText:
                    text,

                csrfToken:
                    csrfToken

            }).then(function() {

                if (
                    selectedFriend &&
                    selectedFriend.userId ===
                        targetUserId
                ) {

                    messageInput.value = "";

                    return loadMessages(true);
                }

            }).catch(function(error) {

                showToast(error.message);

            }).then(function() {

                finishSending();

            }, function(error) {

                finishSending();

                console.error(
                    "送信処理エラー:",
                    error
                );
            });
        }
    );


    // ======================================
    // メッセージ送信終了
    // ======================================

    function finishSending() {

        sending = false;

        updateInputState();

        if (!messageInput.disabled) {

            messageInput.focus();
        }
    }


    // ======================================
    // フレンド検索
    // ======================================

    friendSearch.addEventListener(

        "input",

        renderFriends
    );


    // ======================================
    // プロフィール表示
    // ======================================

    profileButton.addEventListener(

        "click",

        function() {

            if (!selectedFriend) {

                return;
            }

            showToast(

                selectedFriend.displayName +

                " のプロフィール画面は今後接続します。"
            );
        }
    );


    // ======================================
    // ゲーム招待
    // ======================================

    inviteButton.addEventListener(

        "click",

        function() {

            if (!selectedFriend) {

                return;
            }

            showToast(

                "ゲーム招待機能は今後実装します。"
            );
        }
    );


    // ======================================
    // トースト通知
    // ======================================

    function showToast(message) {

        if (!toast) {

            return;
        }

        toast.textContent = message;

        toast.classList.add("show");

        clearTimeout(toastTimer);

        toastTimer = setTimeout(

            function() {

                toast.classList.remove("show");
            },

            3000
        );
    }


    // ======================================
    // 自動更新
    // ======================================

    function pollChat() {

        if (
            polling ||
            sending ||
            loading ||
            loadingFriends ||
            document.hidden
        ) {

            return;
        }

        polling = true;

        var task = Promise.resolve();


        // ==================================
        // フレンド一覧の自動更新
        // ==================================

        if (
            Date.now() - lastFriendsUpdate
            >= FRIENDS_INTERVAL
        ) {

            task = loadFriends(false);
        }

        return task.then(function() {


            // ==============================
            // チャット履歴取得
            // ==============================

            if (
                selectedFriend &&
                !sending &&
                !loading
            ) {

                return loadMessages(false);
            }

        }).then(function() {


            // ==============================
            // 未読件数取得
            // ==============================

            return loadUnreadCounts();

        }).catch(function(error) {

            console.error(

                "自動更新エラー:",

                error
            );

        }).then(function() {

            polling = false;

        }, function(error) {

            polling = false;

            console.error(

                "自動更新終了エラー:",

                error
            );
        });
    }


    // ======================================
    // 初期表示
    // ======================================

    clearSelection();

    loadFriends(true).then(function() {

        pollChat();

    }).catch(function(error) {

        console.error(

            "初期表示エラー:",

            error
        );
    });


    // ======================================
    // 3秒間隔の自動更新
    // ======================================

    setInterval(

        pollChat,

        POLLING_INTERVAL
    );


    // ======================================
    // ウィンドウ復帰時
    // ======================================

    window.addEventListener(

        "focus",

        function() {

            lastFriendsUpdate = 0;

            pollChat();
        }
    );


    // ======================================
    // タブ切り替え時
    // ======================================

    document.addEventListener(

        "visibilitychange",

        function() {

            if (!document.hidden) {

                lastFriendsUpdate = 0;

                pollChat();
            }
        }
    );


    // ======================================
    // ネットワーク再接続時
    // ======================================

    window.addEventListener(

        "online",

        function() {

            lastFriendsUpdate = 0;

            pollChat();
        }
    );

});
