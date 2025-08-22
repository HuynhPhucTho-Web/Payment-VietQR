/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
// 1. model/PaymentRequest.java
package model;

public class PaymentRequest {

    private String amount;
    private String description;

    public PaymentRequest(String amount, String description) {
        this.amount = amount;
        this.description = description;
    }

    public String getAmount() {
        return amount;
    }

    public String getDescription() {
        return description;
    }
}
