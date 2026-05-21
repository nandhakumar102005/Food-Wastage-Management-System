# Online Food Wastage Management System - Comprehensive Source Code Documentation

This document contains the full source code for the core components of the project, organized for inclusion in a project report or documentation.

---

## 1. Project Configuration ([pom.xml](file:///c:/Users/acer/Documents/food-wastage-management/pom.xml))
Defines project dependencies (Jakarta Servlet, JSP, MySQL Connector) and build settings.

```xml
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>com.foodwastage</groupId>
    <artifactId>online-food-wastage-management</artifactId>
    <version>1.0.0</version>
    <packaging>war</packaging>

    <name>Online Food Wastage Management System</name>

    <properties>
        <maven.compiler.source>17</maven.compiler.source>
        <maven.compiler.target>17</maven.compiler.target>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
        <failOnMissingWebXml>false</failOnMissingWebXml>
    </properties>

    <dependencies>
        <dependency>
            <groupId>jakarta.servlet</groupId>
            <artifactId>jakarta.servlet-api</artifactId>
            <version>6.1.0</version>
            <scope>provided</scope>
        </dependency>
        <dependency>
            <groupId>jakarta.servlet.jsp</groupId>
            <artifactId>jakarta.servlet.jsp-api</artifactId>
            <version>4.0.0</version>
            <scope>provided</scope>
        </dependency>
        <dependency>
            <groupId>mysql</groupId>
            <artifactId>mysql-connector-java</artifactId>
            <version>8.0.33</version>
        </dependency>
    </dependencies>
</project>
```

---

## 2. Database Schema ([db-schema.sql](file:///c:/Users/acer/Documents/food-wastage-management/db-schema.sql))
Defines the relational database structure for users, donations, requests, and notifications.

```sql
CREATE DATABASE IF NOT EXISTS food_wastage_db;
USE food_wastage_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    role ENUM('DONOR','NGO','ADMIN') NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(256) NOT NULL,
    address VARCHAR(255),
    city VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS donations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    donor_id INT NOT NULL,
    food_type VARCHAR(100) NOT NULL,
    quantity VARCHAR(50) NOT NULL,
    expiry DATETIME NOT NULL,
    status ENUM('AVAILABLE','REQUESTED','PICKED_UP','EXPIRED') DEFAULT 'AVAILABLE',
    city VARCHAR(100),
    CONSTRAINT fk_donations_donor FOREIGN KEY (donor_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS requests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    ngo_id INT NOT NULL,
    donation_id INT NOT NULL,
    status ENUM('REQUESTED','APPROVED','REJECTED','COMPLETED') DEFAULT 'REQUESTED',
    created_at DATETIME NOT NULL,
    CONSTRAINT fk_requests_ngo FOREIGN KEY (ngo_id) REFERENCES users(id),
    CONSTRAINT fk_requests_donation FOREIGN KEY (donation_id) REFERENCES donations(id)
);
```

---

## 3. Data Models (POJOs)

### User.java
```java
package com.foodwastage.model;

public class User {
    private int id;
    private String name;
    private String email;
    private String passwordHash;
    private String role; // DONOR, NGO, ADMIN
    private String address;
    private String city;
    private String phone;

    // Getters and Setters...
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
}
```

### Donation.java
```java
package com.foodwastage.model;
import java.time.LocalDateTime;

public class Donation {
    private int id;
    private int donorId;
    private String foodType;
    private String quantity;
    private LocalDateTime expiry;
    private String status;
    private String city;

    // Getters and Setters...
}
```

---

## 4. Data Access Objects (DAOs)

### UserDAO.java
```java
package com.foodwastage.dao;
import com.foodwastage.config.DBUtil;
import com.foodwastage.model.User;
import java.sql.*;

public class UserDAO {
    public void create(User user) throws SQLException {
        String sql = "INSERT INTO users (name, email, password, role, address, city, phone) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPasswordHash());
            ps.setString(4, user.getRole());
            ps.setString(5, user.getAddress());
            ps.setString(6, user.getCity());
            ps.setString(7, user.getPhone());
            ps.executeUpdate();
        }
    }

    public User findByEmailAndPassword(String email, String passwordHash) throws SQLException {
        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, passwordHash);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) { return mapRow(rs); }
            }
        }
        return null;
    }
    // mapRow and other methods...
}
```

---

## 5. Web Servlets (Controllers)

### AuthServlet.java
```java
@WebServlet(name = "AuthServlet", urlPatterns = "/auth")
public class AuthServlet extends HttpServlet {
    private final UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("register".equals(action)) {
            handleRegister(req, resp);
        } else if ("login".equals(action)) {
            handleLogin(req, resp);
        } else if ("logout".equals(action)) {
            HttpSession session = req.getSession(false);
            if (session != null) session.invalidate();
            resp.sendRedirect("index.jsp");
        }
    }
    // handleRegister and handleLogin implementations...
}
```

---

## 6. Frontend Pages (Vibrant UI)

### login.jsp (Snippet)
```jsp
<div class="auth-card">
    <div class="brand-logo"><i class="fas fa-leaf"></i></div>
    <h2 class="text-center fw-bold mb-4">Welcome Back</h2>
    <form method="post" action="auth">
        <input type="hidden" name="action" value="login">
        <div class="mb-4">
            <label class="form-label fw-bold small">EMAIL ADDRESS</label>
            <input type="email" name="email" class="form-control" placeholder="name@example.com" required>
        </div>
        <div class="mb-4">
            <label class="form-label fw-bold small">PASSWORD</label>
            <input type="password" name="password" class="form-control" placeholder="••••••••" required>
        </div>
        <button type="submit" class="btn btn-custom w-100 mb-4">Sign In</button>
    </form>
</div>
```
