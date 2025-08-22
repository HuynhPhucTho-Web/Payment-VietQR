<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.PaymentRequest" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Mã QR đã tạo</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #f0f2f5;
                height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
            }
            .qr-card {
                background: white;
                padding: 40px;
                border-radius: 12px;
                box-shadow: 0 0 15px rgba(0,0,0,0.1);
                text-align: center;
                width: 100%;
                max-width: 540px;
            }
            img.qr {
                width: 100%;
                max-width: 540px;
                height: auto;
                margin-top: 20px;
            }
        </style>
    </head>
    <body>
        <div class="qr-card">
            <h2 class="mb-3">Quét mã để thanh toán</h2>
            <p><strong>Số tiền:</strong> <%= ((PaymentRequest) request.getAttribute("payment")).getAmount()%> VND</p>
            <p><strong>Nội dung:</strong> <%= ((PaymentRequest) request.getAttribute("payment")).getDescription()%></p>

            <img class="qr" src="<%= request.getAttribute("qrUrl")%>" alt="QR Code">

            <a href="index.jsp" class="btn btn-outline-primary mt-4 w-100">Tạo mã mới</a>
        </div>
    </body>
</html>