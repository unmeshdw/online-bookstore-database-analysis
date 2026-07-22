# 📚 Online Bookstore Database & Business Performance Analysis

## 📌 Project Overview

This project demonstrates the design and analysis of a **PostgreSQL relational database** for an online bookstore. Raw CSV datasets were transformed into a normalized database structure and analyzed using SQL to uncover revenue trends, customer purchasing behavior, and inventory insights.

---

## 📊 Business Performance Summary

| KPI | Value |
|------|-------|
| **Total Revenue** | **$75,628.66** |
| **Books Sold** | **2,697** |
| **Total Orders** | **500** |
| **Average Order Value (AOV)** | **$151.26** |
| **Top Revenue Genre** | **Romance ($13,086.98)** |

---

## 🗺️ Entity Relationship Diagram (ERD)

The ERD below represents the normalized database design and relationships between the core tables.

<p align="center">
  <img src="c:\Users\Unmesh\Downloads\New folder postgresql\skillcourse project\images\erd_diagram.png" alt="Online Bookstore ERD" width="750">
</p>

### Relationships

- **customers → orders** : One-to-Many  
- **books → orders** : One-to-Many  
- The **orders** table connects customer and book information through foreign keys.

---

## 🗄️ Database Design

The database consists of three normalized tables:

### 📚 books
Stores book catalog information:
- Book ID
- Title
- Author
- Genre
- Publication Year
- Price
- Stock Level

### 👥 customers
Stores customer details:
- Customer ID
- Name
- Email
- Phone
- City
- Country

### 🛒 orders
Stores transaction records:
- Order ID
- Customer ID (FK)
- Book ID (FK)
- Order Date
- Quantity
- Total Amount

---

## 🚀 Quick Start

1. Clone this repository.
2. Create a PostgreSQL database.
3. Load CSV files from the `data/` folder.
4. Run `scripts/bookstore_analysis.sql`.

---

## 📈 Key Insights

- Generated **$75.6K revenue** from **500 transactions**.
- **Romance and Mystery** genres contributed over **34% of total revenue**.
- Customer activity covered **215 countries**, showing global reach.
- Identified **5 out-of-stock titles** and **58 low-stock books** requiring inventory attention.

---

## 🛠️ SQL Skills Demonstrated

- Relational Database Design & Normalization
- Primary and Foreign Key Constraints
- JOIN Operations
- Aggregate Functions (`SUM`, `COUNT`, `AVG`)
- `GROUP BY` and `HAVING`
- Subqueries
- Window Functions (`ROW_NUMBER`)
- `COALESCE`
- Data Integrity Management

---

## 📂 Project Structure

```text
├── data/
│   ├── Books.csv
│   ├── Customers.csv
│   └── Orders.csv
├── images/
│   └── bookstore_erd.png
├── scripts/
│   └── bookstore_analysis.sql
└── README.md
```

---

## 🎯 Business Value

This project demonstrates how SQL can transform raw transactional data into actionable insights by analyzing:

- Sales and revenue performance
- Customer purchasing patterns
- Product performance
- Inventory availability

---

## 👤 Author

**Unmesh Warde**

- LinkedIn: www.linkedin.com/in/unmesh-warde-1a3306424
- GitHub: https://github.com/unmeshdw/online-bookstore-database-analysis.git

---

## 📄 License

MIT License