<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>購入完了 | Boar-BANANA</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/store.css">
    <style>
        body { margin: 0; }
        .complete-shell { max-width: 760px; margin: 60px auto; padding: 24px; }
        .complete-card { background: rgba(21,31,45,0.95); border: 1px solid #2c3d54; border-radius: 20px; padding: 32px; text-align: center; }
        .success-mark { font-size: 4rem; margin-bottom: 16px; }
        .primary-btn { border: none; border-radius: 10px; background: #e9e65b; color: #111827; padding: 14px 20px; font-weight: 800; cursor: pointer; }
    </style>
</head>
<body>
    <div class="complete-shell">
        <div class="complete-card">
            <div class="success-mark">✅</div>
            <h1>購入が完了しました</h1>
            <p>ご購入ありがとうございます。ライブラリに追加されました。</p>
            <p>支払い方法: <%= session.getAttribute("lastPaymentMethod") != null ? session.getAttribute("lastPaymentMethod") : "クレジットカード" %></p>
            <p>注文番号: BB-<%= System.currentTimeMillis() %></p>
            <button class="primary-btn" type="button" onclick="location.href='${pageContext.request.contextPath}/library.jsp'">ライブラリを見る</button>
        </div>
    </div>
</body>
</html>
