# Online Complaint Management System
### Built with JSP + Servlet + JDBC (MySQL)

---

## 📁 Project Structure
```
ComplaintSystem/
├── pom.xml                          ← Maven build file
├── sql/
│   └── setup.sql                    ← Run this first in MySQL!
└── src/main/
    ├── java/com/complaint/
    │   ├── model/
    │   │   ├── User.java
    │   │   └── Complaint.java
    │   ├── dao/
    │   │   ├── UserDAO.java          ← DB operations for users
    │   │   └── ComplaintDAO.java     ← DB operations for complaints
    │   ├── servlet/
    │   │   ├── LoginServlet.java
    │   │   ├── RegisterServlet.java
    │   │   ├── LogoutServlet.java
    │   │   ├── ComplaintServlet.java
    │   │   └── AdminServlet.java
    │   └── util/
    │       └── DBConnection.java     ← ⚙️ Change DB password here!
    └── webapp/
        ├── WEB-INF/web.xml
        ├── css/style.css
        ├── index.jsp
        ├── login.jsp
        ├── register.jsp
        ├── navbar.jsp
        ├── dashboard.jsp
        ├── submit-complaint.jsp
        ├── my-complaints.jsp
        ├── complaint-detail.jsp
        ├── admin.jsp
        ├── admin-complaint-detail.jsp
        └── admin-complaints.jsp
```

---

## ⚙️ Setup Steps (Step by Step)

### Step 1: MySQL Database Setup
1. Open MySQL Workbench or command line
2. Run: `sql/setup.sql`
3. This creates the `complaint_db` database with all tables

### Step 2: Configure Database Password
Open: `src/main/java/com/complaint/util/DBConnection.java`
Change this line:
```java
private static final String DB_PASSWORD = "root"; // ← Change to your MySQL password
```

### Step 3: Build the Project
Using Maven:
```bash
mvn clean package
```
This generates: `target/ComplaintSystem.war`

### Step 4: Deploy to Apache Tomcat
1. Copy `ComplaintSystem.war` to Tomcat's `webapps/` folder
2. Start Tomcat: `bin/startup.sh` (Linux) or `bin/startup.bat` (Windows)
3. Open browser: `http://localhost:8080/ComplaintSystem`

---

## 🔑 Default Login Credentials

| Role  | Username  | Password  |
|-------|-----------|-----------|
| Admin | admin     | admin123  |
| User  | testuser  | user123   |

---

## 🔗 URL Mapping

| URL                       | Description              |
|---------------------------|--------------------------|
| /ComplaintSystem/         | Home page                |
| /ComplaintSystem/login    | Login page               |
| /ComplaintSystem/register | Register page            |
| /ComplaintSystem/dashboard.jsp | User dashboard      |
| /ComplaintSystem/submit-complaint.jsp | Submit form  |
| /ComplaintSystem/complaint?action=list | My complaints|
| /ComplaintSystem/admin.jsp | Admin dashboard         |
| /ComplaintSystem/logout   | Logout                   |

---

## 📦 Required JARs (already in pom.xml)
- javax.servlet-api-4.0.1
- javax.servlet.jsp-api-2.3.3
- mysql-connector-java-8.0.33
- jstl-1.2

## 🛠️ Tech Stack
- **Frontend**: JSP, HTML5, CSS3
- **Backend**: Java Servlets
- **Database**: MySQL (via JDBC)
- **Server**: Apache Tomcat 9+
- **Build**: Maven

---

## 📝 Features
✅ User Registration & Login  
✅ Session Management  
✅ Submit Complaint with Category, Priority  
✅ Auto-generated unique Complaint Number (CMP-YYYY-XXXX)  
✅ View complaint status & admin remarks  
✅ Admin Dashboard with stats  
✅ Admin: Filter complaints by status  
✅ Admin: Update status + add remarks  
✅ Clean, responsive UI  
