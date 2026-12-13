
"use strict";

document.addEventListener("DOMContentLoaded", function () {

    const filterButtons =
        document.querySelectorAll(".filter-btn");

    const activityCards =
        document.querySelectorAll(".activity-card");

    const activityCount =
        document.getElementById("activityCount");

    const emptyState =
        document.getElementById("emptyState");

    // =====================================
    // アクティビティの絞り込み
    // =====================================

    function applyFilter(filter) {

        let visibleCount = 0;

        activityCards.forEach(function (card) {

            const type = card.dataset.type;

            const visible =
                filter === "all" || filter === type;

            card.hidden = !visible;

            if (visible) {
                visibleCount++;
            }
        });

        if (activityCount) {
            activityCount.textContent =
                visibleCount + "件のアクティビティ";
        }

        if (emptyState) {
            emptyState.hidden = visibleCount > 0;
        }
    }

    // =====================================
    // フィルターボタン
    // =====================================

    filterButtons.forEach(function (button) {

        button.addEventListener("click", function () {

            filterButtons.forEach(function (item) {
                item.classList.remove("active");
            });

            button.classList.add("active");

            const filter = button.dataset.filter;

            applyFilter(filter);
        });
    });

    // 初期表示
    applyFilter("all");

});
