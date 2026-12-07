# Course Registration System (Advance Java)

A web-based **Course Registration System** developed using **Advance Java** technologies (**Servlets**, **JSP**, **JDBC**, and **JSTL**) backed by a relational database (**MySQL**). The application enables students to browse available courses, enroll or drop subjects, and view their registered schedule, while allowing administrators to manage course catalogs and enrollments.

---

## Features

- **User Authentication & Role Access:** Login and session management using `HttpSession` and Java Servlet filters for **Student** and **Admin** roles.
- **Course Catalog & Search:** View available courses with course codes, instructor names, credit hours, schedules, and seat availability.
- **Course Enrollment & Drop:** Students can register for eligible courses and drop enrolled courses with seat-count updates and duplicate-enrollment checks.
- **Registered Schedule View:** Displays a student's active courses and total credits for the current term.
- **Admin Management (Optional / Extendable):** Add new courses, update course capacity/details, and view enrolled student lists.
- **Database Persistence:** Full CRUD operations via **JDBC** (`PreparedStatement`, connection handling, and transaction safety).

---

## Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Backend** | Java (JDK 11+ / 17+), Java Servlets, JDBC |
| **Frontend** | JSP (JavaServer Pages), JSTL, HTML5, CSS3, Bootstrap (optional) |
| **Web / Servlet Container** | Apache Tomcat (e.g., Tomcat 9 / 10) |
| **Database** | MySQL 8.x |
| **Build / Dependencies** | Maven / WAR deployment (or IDE Dynamic Web Project) |

---

## Project Structure

```text
CourseRegistrationSystem/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/crs/
│       │       ├── config/          # DBConnection utility (JDBC)
│       │       ├── model/           # User, Course, Enrollment POJOs
│       │       ├── dao/             # UserDAO, CourseDAO, EnrollmentDAO
│       │       ├── servlet/         # LoginServlet, CourseListServlet, RegisterCourseServlet, DropCourseServlet, LogoutServlet
│       │       └── filter/          # AuthFilter (session & role protection)
│       └── webapp/
│           ├── WEB-INF/
│           │   └── web.xml          # Servlet & filter mappings / welcome file
│           ├── css/                 # Stylesheets
│           ├── login.jsp
│           ├── dashboard.jsp
│           ├── courses.jsp
│           └── my-courses.jsp
├── database/
│   └── schema.sql                   # Tables and sample seed data
├── pom.xml                          # Maven config (if using Maven)
└── README.md
