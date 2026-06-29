# FineDine - Table Reservation System

A Java Full Stack web application designed for fine-dining table reservations, user management, and automated receipt generation.

## 🌟 Features

- **User Authentication**: Secure Registration and Login system.
- **Table Reservation**: Dynamic booking system allowing guests to pick date, time slot, menu preference, food type, and specify allergy notes.
- **Reservation Preview & Confirmation**: Instant confirmation and details review before final booking.
- **PDF Receipt Generation**: Integrated `iTextPDF` library for downloadable booking receipts.
- **Responsive UI**: Modern JSP templates styled with custom CSS and interactive JavaScript.

## 🛠️ Tech Stack

- **Backend**: Java Servlets, JSP (JavaServer Pages), JDBC
- **Frontend**: HTML5, CSS3, JavaScript, JSP Standard Tag Library
- **Database**: MySQL (`finedine` database)
- **Libraries**:
  - `mysql-connector-j` (MySQL JDBC Driver)
  - `itextpdf` (PDF Export Engine)

## 📁 Project Structure

```text
FineDineReservation3/
├── database.sql                 # MySQL schema setup script
├── src/
│   └── main/
│       ├── java/
│       │   ├── controller/      # Servlets (Login, Register, Reservation, Receipt)
│       │   ├── dao/             # Data Access Objects (UserDAO, ReservationDAO)
│       │   ├── model/           # Data Models (User, Reservation)
│       │   └── util/            # Utilities (DBConnection)
│       └── webapp/              # JSP views and frontend assets (CSS, JS)
│           ├── assets/          # Stylesheets and JavaScript files
│           └── WEB-INF/lib/     # Dependencies (JAR files)
└── README.md
```

## 🚀 Getting Started

### 1. Database Setup
1. Open your MySQL client (e.g., MySQL Workbench or Command Line).
2. Run the provided script:
   ```sql
   source database.sql;
   ```
   *Note: Ensure the database username and password in `util.DBConnection` match your local MySQL configuration (Default: `root` / `root`).*

### 2. Deployment
1. Import the project into your preferred Java EE IDE (Eclipse Enterprise / IntelliJ IDEA / NetBeans).
2. Configure Apache Tomcat Server (v9.0 or later recommended).
3. Build and deploy the project onto Tomcat.
4. Access the application in your browser at `http://localhost:8080/FineDineReservation3/home.jsp`.

---
*Created as a Java Full Stack Web Application.*
