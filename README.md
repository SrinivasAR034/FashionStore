# 👗 Trendora Fashion Store — Complete Premium Overhaul

A full-stack, state-of-the-art e-commerce web application designed with a robust **Java MVC backend** (Servlets, JSP, JDBC) and a premium, responsive **Tailwind CSS** frontend, fully integrated with a permanent **MySQL production database**.

---

## 🌟 Key Features

*   **Premium Visual Experience:** Handcrafted custom HSL-tailored color schemes, glassmorphic navigations, smooth micro-animations, and fluid transitions using **Tailwind CSS v3 via CDN**.
*   **Zero-Overhead Responsive Layouts:** Optimized for all viewports (Mobile, Tablet, Desktop) using custom container grids and interactive mobile drawers.
*   **Live Shopping Cart System:** Dynamic item management, live price calculations (original vs. discount), and automatic quantity updates.
*   **Streamlined Checkout Flow:** Interactive multi-step order placement, pre-filled profile addresses, Cash on Delivery support, and success verification screens.
*   **Personal Profile Settings:** Interactive profile management panel supporting name, phone, address updates, and secure password changes.
*   **Fully MVC-Compliant Java Backend:** Separated Controller (Servlets), Model (Java Beans), and Data Access Object (DAOs) architectures using JDBC.
*   **Secure Session Management:** Native Java HTTPSession storage handles secure login, register, and shopping cart persistence.

---

## 🛠️ Technology Stack

*   **Frontend Core:** HTML5, Vanilla JavaScript, Tailwind CSS v3 (via Google CDN)
*   **Backend Core:** Java Servlets, JSTL (JavaServer Pages Standard Tag Library), JSP
*   **Database Engine:** MySQL Server 8.x
*   **Build & Server Lifecycle:** Apache Maven 3.9.x, Jetty Server Plugin (11.0.18)
*   **Java SE Version:** OpenJDK 21 or OpenJDK 17

---

## 📁 Directory Architecture

```
FashionStore/
├── .gemini/                       # Workspace state
├── apache-maven-3.9.6/             # Bundled Maven build tool
├── jdk-17.0.2/                    # Bundled JDK installation runtime
├── src/
│   └── main/
│       ├── java/                  # Java MVC Source Classes
│       │   ├── controller/        # Servlets (Login, Cart, Product, Orders, Checkout)
│       │   ├── dao/               # Data Access Objects (JDBC queries)
│       │   ├── model/             # Models (beans representing SQL tables)
│       │   └── utility/           # DB Connection manager
│       └── webapp/                # Web Application Resources
│           ├── WEB-INF/           # Deployment descriptor (web.xml) and JSTL libraries
│           ├── components/        # Reusable fragments (navbar.jsp, footer.jsp)
│           ├── js/                # Client-side scripts (script.js)
│           └── [page].jsp         # Tailwind JSP pages (index, products, cart, details)
├── mysql_setup.sql                # Complete database schema and seed script
└── pom.xml                        # Maven dependencies & plugins config
```

---

## 🚀 Setup & Execution Guide

Follow these exact steps to run the application on your Windows machine:

### 1️⃣ Prepare your MySQL Database

Make sure your local MySQL instance is running. (If you encounter access problems starting it via PowerShell, run PowerShell as **Administrator** and run `Start-Service -Name MySQL80`).

1.  Open your MySQL Command Line Client or MySQL Workbench.
2.  Create the database:
    ```sql
    CREATE DATABASE fashion_store CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
    ```
3.  Import the database schema and sample data:
    ```powershell
    # Execute this from the root of the project folder
    Get-Content mysql_setup.sql -Raw | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pBalu034@hsd fashion_store
    ```
    *Replace `Balu034@hsd` with your local MySQL password if different.*

---

### 2️⃣ Align DB Connection Credentials

Open the database connector configuration file:
`src/main/java/utility/DBConnection.java`

Update lines 10 to 12 with your local server port, username, and password:
```java
private static final String URL      = "jdbc:mysql://localhost:3306/fashion_store?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
private static final String USER     = "root";
private static final String PASSWORD = "YOUR_MYSQL_PASSWORD_HERE"; 
```

---

### 3️⃣ Build & Launch the Application

1.  Open a PowerShell terminal and navigate to the project directory:
    ```powershell
    cd "C:\Users\srini\.gemini\antigravity\scratch\FashionStore"
    ```
2.  Set the `JAVA_HOME` environment variable to point to your JDK installation:
    ```powershell
    $env:JAVA_HOME = "C:\Program Files\Java\jdk-21.0.10"
    ```
3.  Compile the source code:
    ```powershell
    .\apache-maven-3.9.6\bin\mvn.cmd clean compile
    ```
4.  Run the Jetty web server:
    ```powershell
    .\apache-maven-3.9.6\bin\mvn.cmd jetty:run
    ```

Once the console logs `[INFO] Started ServerConnector@18ffca6c{HTTP/1.1, (http/1.1)}{0.0.0.0:8080}`, open your browser and navigate to:
👉 **[http://localhost:8080/](http://localhost:8080/)**

---

## ⚡ Solved Issues & Optimizations

*   **Welcome File Servlet Bypass (Fixed):** Directly accessing `/` redirected browsers to `index.jsp` without data binding, leading to blank screens. Added a servlet-redirection filter to redirect root accesses safely to `/home`.
*   **Null-Connection Protection (Fixed):** Added connection assertions in DAOs to cleanly intercept driver handshake timeouts and output standard diagnostics instead of throwing generic JSP `500 NullPointerExceptions`.
*   **Double-Trigger Mobile Drawer (Fixed):** Resolved an event redundancy in `navbar.jsp` where inline actions combined with programmatic event listeners in `script.js` caused mobile drawer toggle animations to cancel out.
*   **Wildcard Vanishing Bug (Fixed):** Solved an issue where high-contrast system badges, sale banners, and warning texts containing substrings like `bg-red-500` or `bg-green-500` were matches by `[class*='bg-red-50']` selector, causing elements to unexpectedly fade out and disappear after 5 seconds. Replaced with precise class selectors (`.bg-red-50`, `.bg-green-50`, `.bg-amber-50`).
