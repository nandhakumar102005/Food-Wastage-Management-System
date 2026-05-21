## Online Food Wastage Management System

Java web application to connect food donors (restaurants, households, events) with NGOs and food banks, reducing food wastage by logging donations, matching them by city, and tracking pickup requests.

### Tech Stack

- **Frontend**: JSP, HTML5, CSS3, Bootstrap 5, Fetch API (for notifications)
- **Backend**: Java Servlets (JSP/Servlet), JDBC
- **Database**: MySQL
- **Build/Packaging**: Maven (`war`), deployable to Tomcat or compatible servlet container

### Features

- **User Management**
  - Register/Login for Donor, NGO, and Admin roles.
  - Passwords stored as SHA‑256 hashes.
- **Food Donation Module (Donor)**
  - Log surplus food with type, quantity, expiry (date & time).
  - View list of your previous donations and their statuses.
- **Matching & Allocation (NGO)**
  - View available donations in NGO's city only.
  - Request pickup for a specific donation.
- **Notification System**
  - Database-backed notifications for:
    - New donation in city (NGO notified).
    - Pickup request created (donor + NGO notified).
  - Donor/NGO dashboards poll `/notifications?ajax=1` every 10 seconds via Fetch and display unread messages.
- **Reporting (Admin)**
  - Dashboard with total donation and request counts.
  - Recent donations and pickup requests tables.

### Project Structure (Key Paths)

- `pom.xml` – Maven config and dependencies.
- `src/main/webapp/` – JSP views (`index.jsp`, `login.jsp`, `register.jsp`, dashboards).
- `src/main/java/com/foodwastage/model/` – Entity classes (`User`, `Donation`, `Request`, `Notification`).
- `src/main/java/com/foodwastage/dao/` – JDBC DAOs.
- `src/main/java/com/foodwastage/web/` – Servlets (`AuthServlet`, `DonationServlet`, `RequestServlet`, `NotificationServlet`, `AdminDashboardServlet`).
- `src/main/java/com/foodwastage/config/DBUtil.java` – JDBC connection helper.
- `db-schema.sql` – Database schema (tables for users, donations, requests, notifications).

### Database Setup (MySQL)

1. Start MySQL locally.
2. Run the schema script:

```sql
SOURCE /absolute/path/to/food-wastage-management/db-schema.sql;
```

3. Configure DB credentials via environment variables (recommended) or update `DBUtil`:

- `DB_URL=jdbc:mysql://localhost:3306/food_wastage_db`
- `DB_USER=your_mysql_username`
- `DB_PASSWORD=your_mysql_password`

### Build & Run

From the project root (`food-wastage-management`):

```bash
mvn clean package
```

This generates `target/online-food-wastage-management.war`.

Deploy the WAR to Tomcat (or Google Anti Gravity Cloud IDE / any servlet container) and access:

- `http://localhost:8080/online-food-wastage-management/`

### Typical Workflow

1. **Register Users**
   - Create at least one Donor, one NGO (same city as donor), and one Admin account.
2. **Donor**
   - Login as Donor.
   - Log a donation with food type, quantity, expiry.
3. **NGO**
   - Login as NGO.
   - See "Available Donations Near You" and request pickup.
   - See confirmation notifications on the right panel.
4. **Donor**
   - See notifications when an NGO requests pickup for your donation.
5. **Admin**
   - Login as Admin.
   - View total counts and recent donation/request tables for reporting.

### Notes

- Security basics:
  - Passwords are hashed (SHA‑256), and DAOs use prepared statements for SQL injection protection.
- To extend the notification system to real email/SMS, plug a mail/SMS provider into `NotificationDAO` usage points in `DonationServlet` and `RequestServlet`.

