# Pharmacy Relational Database Management System

Relational database project for managing the core operations of a pharmacy chain, developed with **SQL Server / T-SQL**.

The solution models branches, employees, customers, physicians, medication categories, medications, prescriptions, inventory and sales, applying relational database design principles and database programming objects.

## Project Overview

The objective of this academic project was to design and implement a structured relational database capable of organizing pharmacy information and supporting inventory, prescription and sales operations.

The project includes:

- Relational database design
- Entity-Relationship modeling
- Relational model definition
- Third Normal Form (3NF)
- Primary and foreign key constraints
- DDL database and table creation
- Sample data insertion
- Stored procedures
- User-defined functions
- Views
- Triggers
- Validation and testing queries

## Main Entities

The database includes the following core entities:

- Branches
- Employees
- Customers
- Physicians
- Medication categories
- Medications
- Prescriptions
- Prescription details
- Inventory
- Sales
- Sales details

## Database Programming

The SQL implementation contains:

- **10 stored procedures** for inserting, updating and querying information
- **5 user-defined functions** for business and reporting logic
- **5 views** for commonly used queries and reporting
- **5 triggers** for inventory, subtotal, sales-total and validation logic

Examples of implemented logic include:

- Stock validation before completing a sale
- Automatic inventory updates after sales
- Automatic subtotal calculation
- Automatic sales total updates
- Medication expiration validation
- Medication stock lookup
- Discount calculation
- Prescription validation
- Best-selling product lookup

## Technologies & Concepts

| Technology / Concept | Application |
|---|---|
| SQL Server / T-SQL | Database implementation |
| DDL | Database and table creation |
| DML | Sample data and transactional operations |
| 3NF | Relational normalization |
| PK / FK | Referential integrity |
| Stored Procedures | Reusable database operations |
| Functions | Business and calculation logic |
| Views | Query abstraction and reporting |
| Triggers | Automated validation and updates |
| Joins | Relational data retrieval |

## Repository Structure

```text
.
├── sql/
│   └── pharmacy_management_database.sql
├── .gitignore
└── README.md
```

## How to Use

1. Open **SQL Server Management Studio (SSMS)** or another compatible SQL Server environment.
2. Open `sql/pharmacy_management_database.sql`.
3. Execute the script in sections or as required by your environment.
4. Review the generated tables, relationships, stored procedures, functions, views and triggers.
5. Run the included testing queries to validate the database behavior.

## Academic Context

Collaborative academic project developed for the course **Fundamentos de Bases de Datos Relacionales (SC-404)** at **Universidad Fidélitas**.

This repository is maintained by **Náraly Monge Contreras** as part of her portfolio in data science, software development and database technologies.

## Skills Applied

- Relational database design
- SQL / T-SQL
- Database normalization
- Entity-Relationship modeling
- Data integrity
- Stored procedures
- Functions
- Views
- Triggers
- Business-rule automation
- Query design
- Collaborative development

---

**Náraly Monge Contreras**  
Data Science | Software Development | Databases | Artificial Intelligence
