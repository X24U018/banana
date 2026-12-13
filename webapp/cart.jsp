<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>カート | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .cart-shell {
            max-width: 960px;
            margin: 48px auto;
            padding: 24px;
        }
        .cart-panel {
            background: rgba(21,31,45,0.95);
            border: 1px solid #2c3d54;
            border-radius: 20px;
            padding: 28px;
        }
        .cart-list {
            display: grid;
            gap: 16px;
            margin-top: 20px;
        }
        .cart-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 18px;
            padding: 16px 18px;
            background: rgba(11,17,27,0.9);
            border: 1px solid #2d3d52;
            border-radius: 12px;
        }
        .item-meta {
            display: flex;
            align-items: center;
            gap: 16px;
        }
        .item-badge {
            width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 14px;
            background: linear-gradient(135deg, #f4d35e, #66c5f4);
            color: #111827;
            font-weight: 800;
        }
        .summary {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 24px;
            padding-top: 22px;
            border-top: 1px solid #2c3d54;
        }
        .primary-btn {
            border: none;
            border-radius: 10px;
            background: #e9e65b;
            color: #111827;
            padding: 14px 20px;
            font-weight: 800;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <a class="brand" href="${pageContext.request.contextPath}/store.jsp"><span class="brand-icon">🍌</span> Boar<span>BANANA</span></a>
            <nav class="main-nav" aria-label="メインナビゲーション">
                <a class="active" href="${pageContext.request.contextPath}/store.jsp">ストア</a>
                <a href="${pageContext.request.contextPath}/profile.jsp">プロフィール</a>
                <a href="${pageContext.request.contextPath}/cart.jsp">カート</a>
                <a href="${pageContext.request.contextPath}/logout">ログアウト</a>
            </nav>
            <div class="header-actions">
                <span class="account-icon">●</span>
                <span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span>
            </div>
        </div>
    </header>

    <div class="cart-shell">
        <div class="cart-panel">
            <h1>カート</h1>
            <div id="cartItems" class="cart-list"></div>

            <div class="summary">
                <div>
                    <strong id="totalPrice">合計: 0円</strong>
                </div>
                <button class="primary-btn" type="button" onclick="proceedToCheckout()">購入手続きへ</button>
            </div>
        </div>
    </div>

    <script>
        function renderCart() {
            const items = JSON.parse(localStorage.getItem('boarbanana_cart') || '[]');
            const container = document.getElementById('cartItems');
            if (!container) return;

            if (!items.length) {
                container.innerHTML = '<div class="cart-item"><div>カートに商品はありません。</div></div>';
                document.getElementById('totalPrice').textContent = '合計: 0円';
                return;
            }

            let total = 0;
            container.innerHTML = items.map(item => {
                total += item.price * item.quantity;
                return `
                    <div class="cart-item">
                        <div class="item-meta">
                            <div class="item-badge">🎮</div>
                            <div>
                                <div><strong>${item.name}</strong></div>
                                <div>数量: ${item.quantity}</div>
                            </div>
                        </div>
                        <div>¥${(item.price * item.quantity).toLocaleString('ja-JP')}</div>
                    </div>
                `;
            }).join('');

            document.getElementById('totalPrice').textContent = '合計: ' + total.toLocaleString('ja-JP') + '円';
            localStorage.setItem('boarbanana_cart', JSON.stringify(items));
        }

        function proceedToCheckout() {
            const items = JSON.parse(localStorage.getItem('boarbanana_cart') || '[]');
            if (!items.length) {
                alert('カートに商品がありません。');
                return;
            }
            localStorage.setItem('boarbanana_cart', JSON.stringify(items));
            window.location.href = '${pageContext.request.contextPath}/checkout.jsp';
        }

        renderCart();
    </script>
</body>
</html>
