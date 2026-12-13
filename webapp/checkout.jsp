<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>チェックアウト | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .checkout-shell { max-width: 980px; margin: 48px auto; padding: 24px; }
        .checkout-panel { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 28px; }
        .checkout-grid { display: grid; grid-template-columns: 1.2fr 0.8fr; gap: 24px; }
        .panel { background: rgba(11,17,27,0.9); border: 1px solid #2c3d54; border-radius: 14px; padding: 20px; }
        .field { display: grid; gap: 8px; margin-top: 16px; }
        .field label { color: #dce7f7; font-weight: 700; }
        .field select, .field input { width: 100%; background: rgba(255,255,255,0.02); border: 1px solid #3a526d; border-radius: 10px; color: #edf3fc; padding: 12px; }
        .summary-line { display:flex; justify-content:space-between; margin: 12px 0; color:#dfeaf8; }
        .primary-btn { border: none; border-radius: 10px; background: #e9e65b; color: #111827; padding: 14px 18px; font-weight: 800; cursor:pointer; }
        @media (max-width: 760px) { .checkout-grid { grid-template-columns:1fr; } }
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
            </nav>
            <div class="header-actions"><span class="account-icon">●</span><span><%= session.getAttribute("loginUserName") != null ? session.getAttribute("loginUserName") : "ゲスト" %></span></div>
        </div>
    </header>

    <div class="checkout-shell">
        <div class="checkout-panel">
            <h1>チェックアウト</h1>
            <div class="checkout-grid">
                <div class="panel">
                    <h2>お支払い方法</h2>
                    <form action="${pageContext.request.contextPath}/checkout" method="post">
                        <div class="field">
                            <label for="paymentMethod">決済方法</label>
                            <select id="paymentMethod" name="paymentMethod">
                                <option value="クレジットカード">クレジットカード</option>
                                <option value="PayPal">PayPal</option>
                                <option value="銀行振込">銀行振込</option>
                            </select>
                        </div>
                        <div class="field">
                            <label for="cardNumber">カード番号</label>
                            <input id="cardNumber" name="cardNumber" type="text" value="4242 4242 4242 4242" />
                        </div>
                        <div class="field">
                            <button class="primary-btn" type="submit">購入を確定する</button>
                        </div>
                    </form>
                </div>

                <div class="panel">
                    <h2>注文内容</h2>
                    <div class="summary-line"><span>商品小計</span><span id="subtotal">0円</span></div>
                    <div class="summary-line"><span>手数料</span><span>0円</span></div>
                    <div class="summary-line"><span>合計</span><strong id="total">0円</strong></div>
                </div>
            </div>
        </div>
    </div>

    <script>
        const items = JSON.parse(localStorage.getItem('boarbanana_cart') || '[]');
        let total = 0;
        items.forEach(item => {
            total += item.price * item.quantity;
        });
        document.getElementById('subtotal').textContent = total.toLocaleString('ja-JP') + '円';
        document.getElementById('total').textContent = total.toLocaleString('ja-JP') + '円';
    </script>
</body>
</html>
