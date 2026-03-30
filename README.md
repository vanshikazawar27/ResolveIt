# Complaint Management System

A Java Servlet/JSP based web application for managing user complaints and issues. This project provides a platform where users can submit complaints, and administrators can track, update, and manage them.

## Features

- **User Authentication**: Secure user registration and login utilizing `jBCrypt` for password hashing.
- **Role-Based Access**: 
  - **Users**: Can submit new complaints and potentially view their status.
  - **Admins**: Can view all complaints, update their statuses, and manage the system.
- **Complaint Tracking**: Submit comprehensive issues with subjects and detailed descriptions.
- **Email Notifications**: Built-in support for SMTP notifications using the JavaMail API.

## Tech Stack

- **Backend**: Java 17, Servlets, JSP, JSTL
- **Security**: jBCrypt
- **Email**: JavaMail API
- **Build Tool**: Maven
- **Database**: MySQL 8+
- **Server**: Apache Tomcat (or any Servlet 4.0 compliant container)

## Prerequisites

Before you begin, ensure you have met the following requirements:
* Java Development Kit (JDK) 17 or higher
* Apache Maven
* MySQL Server (running on localhost)
* Apache Tomcat (for deployment)

## Setup & Installation

### 1. Database Configuration

1. Open your MySQL client or command line.
2. Execute the provided `schema.sql` script to create the database, tables, and insert initial seed data.

```bash
mysql -u root -p < schema.sql
```

The script will:
- Create the `complaintdb` database.
- Create `users` and `complaints` tables.
- Insert a default admin user and some sample complaints.

### 2. Build the Project

Navigate to the project directory and build the application using Maven:

```bash
mvn clean install
```
This will compile the project and generate a WAR file in the `target/` directory (e.g., `target/project-1.0-SNAPSHOT.war`).

### 3. Deployment

1. Copy the generated `.war` file to the `webapps` directory of your Tomcat installation.
2. Alternatively, you can run Tomcat from your IDE and deploy the artifact.
3. Start the Tomcat server.

## Usage

Once deployed, access the application via your browser (e.g., `http://localhost:8080/project-1.0-SNAPSHOT/` or depending on your Tomcat setup).

### Default Admin Credentials
You can log in to the admin panel using the predefined seed data:
**Username:** `admin`
**Password:** `admin123`

## Database Schema Highlights

- **`users`**: Stores user authentication data and roles (`User`, `Admin`).
- **`complaints`**: Stores issue details including the reporter's name, email, subject, description, and the current resolution status (`Open`, `In Progress`, etc.), linked to a specific user.
