/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
// 2. utils/VietQRGenerator.java
package utils;

public class VietQRGenerator {

    public static String generateQRUrl(String account, String bankCode, String template, String amount, String addInfo) {
        return "https://img.vietqr.io/image/" + bankCode + "-" + account + "-" + template + ".jpg"
                + "?amount=" + amount
                + "&addInfo=" + addInfo.replace(" ", "+");
    }
}
