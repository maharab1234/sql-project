# Hospital Management System

A MySQL-based relational database project for managing a hospital's outpatient appointment workflow—from doctor availability and appointment booking to consultation, diagnosis, lab-test ordering, and patient feedback.

## Course Information

- **University:** Southeast University
- **Department:** Department of CSE
- **Course Code:** CSE384.3
- **Semester:** Summer 2026
- **Section:** 03
- **Supervisor:** S. I. M. Adnan

## Project Overview

This project designs and implements a normalized relational database for a hospital management system. The database contains **13 tables** and maintains relationships between patients, doctors, nurses, staff, rooms, appointments, medical records, laboratory tests, and feedback.

The project includes ER modeling, relational schema design, normalization up to **3NF**, physical database design, sample data insertion, and SQL queries.

## Main Features

- Manage doctor categories and doctor information
- Publish and manage doctor availability slots
- Register patients, nurses, staff, and rooms
- Request, approve, reject, cancel, and complete appointments
- Allocate consultation rooms
- Assign nurses and their duty roles to appointments
- Record diagnoses and medical notes
- Order diagnostic laboratory tests
- Store patient feedback and ratings

## Database Design

- ER diagram created using **draw.io**
- Relational schema and normalization using **1NF, 2NF, and 3NF**
- Physical database schema documented using **dbdiagram.io**
- Primary keys, foreign keys, unique constraints, default values, and check constraints
- Relationships between appointment, nurse assignment, medical record, laboratory test, and feedback data

## SQL Implementation

- **Database name:** `364_Project_Summer26`
- **Database system:** MySQL
- Complete `CREATE DATABASE` and `CREATE TABLE` scripts
- Sample `INSERT` statements for realistic data
- **30 SQL queries** covering:
  - Selection and filtering
  - `ORDER BY` and `LIMIT`
  - String and date functions
  - Aggregate functions
  - `GROUP BY` and `HAVING`
  - `INNER JOIN` and `LEFT JOIN`
  - Scalar, `NOT IN`, and derived-table subqueries

## Tools Used

- MySQL
- draw.io (diagrams.net)
- dbdiagram.io
- Git and GitHub

## Project Structure

```text
sql-project/
├── README.md
├── project-report.pdf
├── schema.sql
├── insert_data.sql
└── queries.sql
```

## How to Run

Make sure MySQL is installed and running. Execute the SQL scripts in the following order because the tables and data have foreign-key relationships.

```bash
mysql -u root -p < schema.sql
mysql -u root -p 364_Project_Summer26 < insert_data.sql
mysql -u root -p 364_Project_Summer26 < queries.sql
```

`schema.sql` should contain the `CREATE DATABASE` and `USE` statements.

## Documentation

**[Download the Full Project Report (PDF)](./project-report.pdf)**

The report contains the ER diagram, relational schema, normalization explanation, physical database schema, SQL implementation, query results, conclusion, and team contributions.

## Team Members

| Member | Contribution |
|---|---|
| Irfanul Amin Maruf | ER Diagram and Database Schema |
| Maharab Hossain Touhid | Relational Schema and Normalization |
| Abdul Nafii Prosun | SQL Implementation and Queries |

## Future Enhancements

- Medicine and inventory management
- Billing and payment management
- In-patient admission management
- Backend server integration
- Web or mobile application using an ORM
