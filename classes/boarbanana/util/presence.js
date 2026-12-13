
(function() {

    "use strict";

    if (window.boarBananaPresenceStarted) {
        return;
    }

    var script = document.currentScript;

    if (!script) {
        return;
    }

    var contextPath =
        script.dataset.contextPath || "";

    var apiUrl = contextPath + "/presence";

    var HEARTBEAT_INTERVAL = 30000;

    var sending = false;
    var stopped = false;
    var timer = null;
    var lastAttempt = 0;

    window.boarBananaPresenceStarted = true;


    // ======================================
    // ハートビート送信
    // ======================================

    function sendHeartbeat() {

        if (sending || stopped) {
            return;
        }

        if (Date.now() - lastAttempt < 5000) {
            return;
        }

        sending = true;

        lastAttempt = Date.now();

        var controller = new AbortController();

        var timeout = setTimeout(function() {

            controller.abort();

        }, 10000);

        fetch(apiUrl, {

            method: "POST",

            credentials: "same-origin",

            cache: "no-store",

            signal: controller.signal,

            headers: {

                "Accept": "application/json",

                "X-Presence-Heartbeat": "1"
            }

        }).then(function(response) {

            if (response.status === 401) {

                stopHeartbeat();

                return null;
            }

            if (!response.ok) {

                throw new Error(
                    "HTTP " + response.status
                );
            }

            return response.json();

        }).then(function(data) {

            if (data === null) {
                return;
            }

            if (!data.success) {

                throw new Error(

                    data.message ||
                    "ハートビート送信失敗"
                );
            }

        }).catch(function(error) {

            console.warn(

                "オンライン状態更新エラー:",

                error
            );

        }).then(function() {

            clearTimeout(timeout);

            sending = false;
        });
    }


    // ======================================
    // ハートビート停止
    // ======================================

    function stopHeartbeat() {

        stopped = true;

        if (timer !== null) {

            clearInterval(timer);

            timer = null;
        }
    }


    // ======================================
    // 初期送信
    // ======================================

    sendHeartbeat();


    // ======================================
    // 30秒ごとの自動送信
    // ======================================

    timer = setInterval(

        sendHeartbeat,

        HEARTBEAT_INTERVAL
    );


    // ======================================
    // ウィンドウ復帰時
    // ======================================

    window.addEventListener(

        "focus",

        sendHeartbeat
    );


    // ======================================
    // タブ切り替え時
    // ======================================

    document.addEventListener(

        "visibilitychange",

        function() {

            if (!document.hidden) {

                sendHeartbeat();
            }
        }
    );


    // ======================================
    // ネットワーク再接続時
    // ======================================

    window.addEventListener(

        "online",

        function() {

            lastAttempt = 0;

            sendHeartbeat();
        }
    );

})();
