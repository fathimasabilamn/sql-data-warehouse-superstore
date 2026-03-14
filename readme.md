# 📊 Superstore Data Warehouse Project

## 📌 Project Overview
This project demonstrates the design and implementation of a **Data Warehouse using the Superstore dataset**.  
The objective is to transform raw transactional data into a structured format suitable for reporting and future analytics.

The project follows a **Medallion Architecture (Bronze, Silver, Gold)** approach to organize data processing stages and improve data quality.

---

## 🎯 Project Objectives
- Design a **data warehouse architecture**
- Implement **ETL processes using SQL**
- Transform raw data into structured tables
- Apply **data modeling techniques**
- Prepare data for future analytics and reporting

---


## 📂 Dataset
The dataset used in this project is the **Superstore dataset**, which contains retail sales information including:

- Order details
- Customer information
- Product categories and sub-categories
- Sales and profit values
- Geographic regions

The `dataset` is provided as a **CSV file**

---
## 🏗 Data Architecture

This project follows the Medallion Architecture approach.

![Data Architecture](docs/architecture.png)

### Bronze Layer
- Raw data ingestion
- Stores original dataset without modifications

### Silver Layer
- Data cleaning and standardization
- Handling data types and formatting
- Splitting dataset into structured tables

### Gold Layer
- Creation of analytical star schema
- Fact and dimension tables

---

## ⭐ Data Model

The Gold layer uses a Star Schema.


Fact Table
- fact_sales

Dimension Tables
- dim_customer
- dim_product
- dim_date
- dim_region

---

## 📁 Repository Structure

```
superstore-data-warehouse/
│
├── datasets/               # Superstore sales dataset
│   └── superstore.csv
│
├── sql_scripts/            # SQL scripts
│   ├── bronze_layer.sql    # loading raw data
│   ├── silver_layer.sql    # cleaning and transforming data
│   └── gold_layer.sql      # creating analytical models
│
├── docs/                   # Project documentation
│   ├── data_architecture   # shows the project architecture
│   ├── data_flow           # shows the data flow diagram
│   ├── data_models         # data models (star schema)
│   └── data_catalog.md     # includes field descriptions
│
└── README.md               # Project overview and documentation
```

## 🔄 ETL Workflow

1. Extract raw data from the dataset
2. Load raw data into Bronze tables
3. Clean and transform data in Silver tables
4. Create analytical tables in Gold layer

---

## 🛠 Tools Used
- SQL
- Data Warehouse Concepts
- Draw.io
- Git
- GitHub
- Visual Studio Code
- MySQL

---

## 📬 Conclusion
This project demonstrates how raw sales data can be transformed into a structured data warehouse architecture that supports reporting and future analytics.


