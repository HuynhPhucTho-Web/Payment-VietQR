// 3. controller/GenerateQRServlet.java
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import model.PaymentRequest;
import utils.VietQRGenerator;

@WebServlet("/generate")
public class GenerateQRServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String amount = request.getParameter("amount");
        String description = request.getParameter("description");

        String account = "91190720049999"; // Your MB account
        String bankCode = "970422";
        String template = "compact";

        PaymentRequest paymentRequest = new PaymentRequest(amount, description);
        String qrUrl = VietQRGenerator.generateQRUrl(account, bankCode, template, amount, description);

        request.setAttribute("qrUrl", qrUrl);
        request.setAttribute("payment", paymentRequest);
        request.getRequestDispatcher("result.jsp").forward(request, response);

        System.out.println("QR URL: " + qrUrl);

    }
}
