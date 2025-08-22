<%@ page import="model.PaymentRequest" %>
<%
    PaymentRequest payment = (PaymentRequest) request.getAttribute("payment");
    String qrUrl = (String) request.getAttribute("qrUrl");

    if (payment == null) {
        payment = new PaymentRequest("150000", "Thanh toán ??n hàng #1234");
        qrUrl = "https://api.vietqr.io/image/MB/91190720049999-compact.png?amount=150000&addInfo=Thanh%20toan%20don%20hang";
    }
%>
<p><strong>S? ti?n:</strong> <%= payment.getAmount() %> VND</p>
<p><strong>N?i dung:</strong> <%= payment.getDescription() %></p>
<img class="qr" src="<%= qrUrl %>" alt="QR Code">
