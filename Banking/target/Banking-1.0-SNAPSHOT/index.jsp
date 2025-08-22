<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Tạo mã QR VietQR</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            body {
                background-color: #f2f4f8;
                height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
            }
            .qr-form {
                background: white;
                padding: 40px;
                border-radius: 12px;
                box-shadow: 0 0 20px rgba(0,0,0,0.1);
                width: 100%;
                max-width: 500px;
            }
        </style>
    </head>
    <body>
        <div class="qr-form">
            <h3 class="text-center mb-4">Tạo mã QR chuyển khoản VietQR</h3>
            <form action="generate" method="POST">
                <div class="mb-3">
                    <label for="amount" class="form-label">Số tiền (VND):</label>
                    <input type="text" class="form-control" id="amount" name="amount" required>
                </div>
                <div class="mb-3">
                    <label for="description" class="form-label">Nội dung chuyển khoản:</label>
                    <input type="text" class="form-control" id="description" name="description" required>
                </div>
                <button type="submit" class="btn btn-primary w-100">Tạo mã QR</button>
            </form>
        </div>
    </body>
</html>