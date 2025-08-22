# Payment-VietQR

A Java web application (Jakarta EE / JSP / Servlet) that automatically generates **VietQR** bank transfer QR codes using the [vietqr.io](https://www.vietqr.io/) image API. Users can enter a payment amount and transfer description to immediately display a scannable QR code.

## ✨ Features

- Simple web form (Bootstrap 5) to enter **amount (VND)** and **transfer description**.
- Automatic **VietQR** image URL generation (`https://img.vietqr.io/image/...`).
- Displays payment summary alongside the generated QR code for scanning with any Vietnamese banking app.
- Easy to customize recipient bank account, bank BIN code, and QR image template.

## 📁 Project Structure

```text
Payment-VietQR/
└── Banking/
    ├── pom.xml                                              # Maven configuration & dependencies
    ├── nb-configuration.xml                                 # NetBeans IDE configuration
    └── src/main/
        ├── java/
        │   ├── controller/
        │   │   └── GenerateQRServlet.java                   # Servlet handling POST /generate
        │   ├── model/
        │   │   └── PaymentRequest.java                      # Payment data model
        │   └── utils/
        │       └── VietQRGenerator.java                     # VietQR URL builder utility
        ├── resources/META-INF/persistence.xml
        └── webapp/
            ├── index.jsp                                    # Payment input form
            ├── result.jsp                                   # QR code display page
            ├── qr-content.jsp
            ├── META-INF/context.xml                         # Context path: /Banking
            └── WEB-INF/
                ├── beans.xml
                └── web.xml
```

## 🛠 Prerequisites

- **JDK:** 11 or higher
- **Maven:** 3.6+
- **Servlet Container:** Apache Tomcat **10.x** (Jakarta EE 10 / `jakarta.servlet.*`)
- **IDE (optional):** Apache NetBeans / IntelliJ IDEA / Eclipse
- **Internet Connection:** Required to load QR code images from `https://img.vietqr.io`

> ⚠️ **Note:** This project uses `jakarta.servlet.*`, so it will **not** run on Tomcat 9 or older (which use `javax.servlet.*`).

## ⚙️ Payment Configuration (VietQR Setup)

Open [`Banking/src/main/java/controller/GenerateQRServlet.java`](Banking/src/main/java/controller/GenerateQRServlet.java) and update the following three values with your own bank account details:

```java
String account  = "91190720049999"; // Recipient bank account number
String bankCode = "970422";         // Bank BIN code (e.g., 970422 for MB Bank)
String template = "compact";        // QR image template
```

### 1. Common Vietnamese Bank BIN Codes

| Bank | BIN Code (`bankCode`) |
| --- | --- |
| MB Bank | `970422` |
| Vietcombank (VCB) | `970436` |
| VietinBank | `970415` |
| BIDV | `970418` |
| Agribank | `970405` |
| Techcombank | `970407` |
| ACB | `970416` |
| VPBank | `970432` |
| TPBank | `970423` |
| Sacombank | `970403` |

You can look up the full list of bank BIN codes via the VietQR API: `https://api.vietqr.io/v2/banks`.

### 2. Available QR Templates (`template`)

| Template | Description |
| --- | --- |
| `compact` | Compact layout with VietQR / bank logos (default) |
| `compact2` | Compact layout including account number, holder name, and amount |
| `qr_only` | Displays only the QR code image |
| `print` | Full layout suitable for printing |

### 3. Generated VietQR URL Format

In [`VietQRGenerator.java`](Banking/src/main/java/utils/VietQRGenerator.java):

```java
public static String generateQRUrl(String account, String bankCode, String template, String amount, String addInfo) {
    return "https://img.vietqr.io/image/" + bankCode + "-" + account + "-" + template + ".jpg"
            + "?amount=" + amount
            + "&addInfo=" + addInfo.replace(" ", "+");
}
```

Example generated URL:

```text
https://img.vietqr.io/image/970422-91190720049999-compact.jpg?amount=50000&addInfo=Order+payment+123
```

## 🚀 Build & Run

### Option 1: Maven + Apache Tomcat 10

1. **Clone the repository:**
   ```bash
   git clone https://github.com/HuynhPhucTho-Web/Payment-VietQR.git
   cd Payment-VietQR/Banking
   ```

2. **Build the WAR file:**
   ```bash
   mvn clean package
   ```
   The output archive will be created at `Banking/target/Banking-1.0-SNAPSHOT.war`.

3. **Deploy to Tomcat 10:**
   - Copy `Banking-1.0-SNAPSHOT.war` into `<TOMCAT_HOME>/webapps/` (optionally rename it to `Banking.war` for a shorter URL).
   - Start Tomcat 10 (`bin/startup.bat` on Windows or `bin/startup.sh` on macOS/Linux).

4. **Access the app:**
   - If renamed to `Banking.war`: `http://localhost:8080/Banking/`
   - If keeping the original name: `http://localhost:8080/Banking-1.0-SNAPSHOT/`

### Option 2: Apache NetBeans IDE

1. Open NetBeans → **File** → **Open Project** → select `Payment-VietQR/Banking`.
2. Make sure **Apache Tomcat 10** is configured under **Services** → **Servers**.
3. Right-click the **Banking** project → click **Run**.
4. Your browser will open `http://localhost:8080/Banking/`.

## 💳 Usage

1. Open `index.jsp`.
2. Enter the **amount (VND)** (e.g., `50000`).
3. Enter the **transfer description** (e.g., `Order payment 123`).
4. Click **Tạo mã QR** (submits `POST /generate` to `GenerateQRServlet`).
5. `result.jsp` displays the payment details and the generated QR code ready to scan with a banking app.
6. Click **Tạo mã mới** to create another payment QR code.

## 📝 Notes for Production Use

- Validate user input (`amount` should be a positive number) and URL-encode `description` (`URLEncoder.encode`) to safely handle special characters or Vietnamese diacritics.
- Move `account` and `bankCode` into environment variables or an external config file instead of hard-coding them in source code.
- This repository only handles **QR code generation** and does not include automated payment verification/webhooks (integrate with a banking webhook or third-party service such as SePay, Casso, or payOS if needed).
- To persist transaction history in SQL Server, configure a JDBC connection (the `mssql-jdbc` driver is already included in `pom.xml`).
