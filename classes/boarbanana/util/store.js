
"use strict";

// Boar-BANANA FJB012 ストアトップ画面
// 現在は仮データを使用。後からServlet・DAO・MySQLに変更予定。

const games = [
    {
        id: 1,
        title: "NEON FRONTIER",
        genre: "アクション",
        price: 2980,
        originalPrice: 4980,
        downloads: 12500,
        releaseDate: "2026-09-20",
        image: "",
        featured: true
    },
    {
        id: 2,
        title: "FOREST STORY",
        genre: "アドベンチャー",
        price: 1980,
        originalPrice: 1980,
        downloads: 8300,
        releaseDate: "2026-09-15",
        image: "",
        featured: true
    },
    {
        id: 3,
        title: "CYBER RACER",
        genre: "レース",
        price: 1500,
        originalPrice: 3000,
        downloads: 15200,
        releaseDate: "2026-08-25",
        image: "",
        featured: false
    },
    {
        id: 4,
        title: "DUNGEON QUEST",
        genre: "RPG",
        price: 3980,
        originalPrice: 3980,
        downloads: 9700,
        releaseDate: "2026-10-01",
        image: "",
        featured: true
    },
    {
        id: 5,
        title: "STAR DEFENDER",
        genre: "シューティング",
        price: 980,
        originalPrice: 1980,
        downloads: 6100,
        releaseDate: "2026-10-05",
        image: "",
        featured: false
    },
    {
        id: 6,
        title: "CITY BUILDER",
        genre: "シミュレーション",
        price: 2480,
        originalPrice: 2480,
        downloads: 11200,
        releaseDate: "2026-09-10",
        image: "",
        featured: false
    }
];

let currentCategory = "すべて";
let currentKeyword = "";
let currentSort = "recommended";

// HTMLの特殊文字を無害化する
function escapeHTML(value) {
    return String(value).replace(/[&<>"']/g, function (char) {
        const replacements = {
            "&": "&amp;",
            "<": "&lt;",
            ">": "&gt;",
            '"': "&quot;",
            "'": "&#39;"
        };
        return replacements[char];
    });
}

// 金額を円表示に変換する
function formatPrice(price) {
    return Number(price).toLocaleString("ja-JP") + "円";
}

// 割引率を計算する
function getDiscountRate(game) {
    if (!game.originalPrice || game.originalPrice <= game.price) {
        return 0;
    }

    return Math.round(
        (1 - game.price / game.originalPrice) * 100
    );
}

// ゲームカードを生成する
function createGameCard(game) {
    const discount = getDiscountRate(game);

    const discountHTML = discount > 0
        ? `<span class="discount-badge">-${discount}%</span>`
        : "";

    const originalPriceHTML = discount > 0
        ? `<span class="original-price">${formatPrice(game.originalPrice)}</span>`
        : "";

    const imageHTML = game.image
        ? `<img src="${escapeHTML(game.image)}"
                 alt="${escapeHTML(game.title)}">`
        : `<div class="game-placeholder">🎮</div>`;

    return `
        <article class="game-card" data-game-id="${game.id}">
            <div class="game-image">
                ${imageHTML}
                ${discountHTML}
            </div>

            <div class="game-info">
                <span class="game-genre">
                    ${escapeHTML(game.genre)}
                </span>

                <h3 class="game-title">
                    ${escapeHTML(game.title)}
                </h3>

                <div class="game-price">
                    ${originalPriceHTML}
                    <strong>${formatPrice(game.price)}</strong>
                </div>

                <button type="button"
                        class="detail-button"
                        data-game-id="${game.id}">
                    詳細を見る
                </button>
            </div>
        </article>
    `;
}

// 対象要素へゲームカードを表示する
function renderCards(elementId, gameList) {
    const container = document.getElementById(elementId);

    if (!container) {
        return;
    }

    if (gameList.length === 0) {
        container.innerHTML =
            '<p class="empty-message">該当するゲームがありません。</p>';
        return;
    }

    container.innerHTML = gameList.map(createGameCard).join("");
}

// 検索・カテゴリ・並び替え
function filterGames() {
    let result = games.filter(function (game) {
        const matchesCategory =
            currentCategory === "すべて" ||
            game.genre === currentCategory;

        const keyword = currentKeyword.toLowerCase();

        const matchesKeyword =
            game.title.toLowerCase().includes(keyword) ||
            game.genre.toLowerCase().includes(keyword);

        return matchesCategory && matchesKeyword;
    });

    switch (currentSort) {
        case "price-low":
            result.sort((a, b) => a.price - b.price);
            break;

        case "price-high":
            result.sort((a, b) => b.price - a.price);
            break;

        case "newest":
            result.sort((a, b) =>
                b.releaseDate.localeCompare(a.releaseDate)
            );
            break;

        case "popular":
            result.sort((a, b) => b.downloads - a.downloads);
            break;

        default:
            result.sort((a, b) =>
                Number(b.featured) - Number(a.featured)
            );
    }

    renderCards("gameGrid", result);
}

// おすすめゲーム
function renderRecommended() {
    renderCards(
        "recommendedGames",
        games.filter(game => game.featured)
    );
}

// セール中のゲーム
function renderSaleGames() {
    renderCards(
        "saleGames",
        games.filter(game => getDiscountRate(game) > 0)
    );
}

// 新着ゲーム
function renderNewGames() {
    const newest = [...games]
        .sort((a, b) =>
            b.releaseDate.localeCompare(a.releaseDate)
        )
        .slice(0, 4);

    renderCards("newGames", newest);
}

// ダウンロードランキング
function renderRanking() {
    const ranking = [...games]
        .sort((a, b) => b.downloads - a.downloads)
        .slice(0, 5);

    const container = document.getElementById("rankingList");

    if (!container) {
        return;
    }

    container.innerHTML = ranking.map((game, index) => `
        <div class="ranking-item">
            <span class="ranking-number">${index + 1}</span>
            <span class="ranking-title">${escapeHTML(game.title)}</span>
            <span class="ranking-downloads">
                ${game.downloads.toLocaleString("ja-JP")} DL
            </span>
        </div>
    `).join("");
}

// 画面上部の注目ゲーム
function renderFeatured() {
    const game = games.find(item => item.featured);

    if (!game) {
        return;
    }

    const title = document.getElementById("featuredTitle");
    const genre = document.getElementById("featuredGenre");
    const price = document.getElementById("featuredPrice");

    if (title) {
        title.textContent = game.title;
    }

    if (genre) {
        genre.textContent = game.genre;
    }

    if (price) {
        price.textContent = formatPrice(game.price);
    }
}

// 検索欄を設定
function setupSearch() {
    const searchInput = document.getElementById("searchInput");

    if (!searchInput) {
        return;
    }

    searchInput.addEventListener("input", function () {
        currentKeyword = this.value.trim();
        filterGames();
    });
}

// カテゴリボタンを設定
function setupCategories() {
    const buttons = document.querySelectorAll("[data-category]");

    buttons.forEach(function (button) {
        button.addEventListener("click", function () {
            currentCategory = this.dataset.category;

            buttons.forEach(btn => btn.classList.remove("active"));
            this.classList.add("active");

            filterGames();
        });
    });
}

// 並び替えを設定
function setupSort() {
    const sortSelect = document.getElementById("sortSelect");

    if (!sortSelect) {
        return;
    }

    sortSelect.addEventListener("change", function () {
        currentSort = this.value;
        filterGames();
    });
}

// 詳細画面は今後実装
function setupGameDetails() {
    document.addEventListener("click", function (event) {
        const button = event.target.closest(".detail-button");

        if (!button) {
            return;
        }

        const gameId = Number(button.dataset.gameId);
        const game = games.find(item => item.id === gameId);

        if (game) {
            alert(
                game.title +
                " の商品詳細画面は今後実装予定です。"
            );
        }
    });
}

// ゲーム投稿ボタン
function setupPostButton() {
    const button = document.getElementById("postGameButton");

    if (!button) {
        return;
    }

    button.addEventListener("click", function () {
        alert("ゲーム投稿画面は今後実装予定です。");
    });
}

// 初期処理
document.addEventListener("DOMContentLoaded", function () {
    renderFeatured();
    renderRecommended();
    renderSaleGames();
    renderNewGames();
    renderRanking();
    filterGames();

    setupSearch();
    setupCategories();
    setupSort();
    setupGameDetails();
    setupPostButton();
});
