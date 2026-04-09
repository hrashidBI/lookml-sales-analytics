# 📊 Sales Analytics — LookML Data Model
### Built with Looker & Google BigQuery

![Looker](https://img.shields.io/badge/Looker-4285F4?style=flat&logo=looker&logoColor=white)
![BigQuery](https://img.shields.io/badge/BigQuery-4285F4?style=flat&logo=google-cloud&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-336791?style=flat&logo=postgresql&logoColor=white)

---

## 📌 Project Overview

This LookML project provides a complete **Sales Analytics data model** for FMCG and distribution environments. It powers real-time dashboards and KPI reporting for Sales, Finance, and Supply Chain leadership.

Inspired by real-world implementation from **BrightFlow** — a nationwide mobile sales platform deployed across:
- 🏢 **250+ distributors** nationwide
- 🏪 **300+ field offices**
- 👥 **50+ TSM/RSM/DSM** users

---

## 🏗️ Architecture

```
Mobile App (Flutter)
        ↓
REST API Layer
        ↓
Google BigQuery (Data Warehouse)
        ↓
LookML Data Models (This Project)
        ↓
Looker Dashboards
        ↓
Executive & Operational Reporting
```

---

## 📁 Project Structure

```
lookml-sales-analytics/
│
├── sales_analytics.model.lkml          # Main model & explores
│
├── views/
│   ├── orders.view.lkml                # Core orders & transactions
│   ├── distributors.view.lkml          # 250+ distributor management
│   ├── field_officers.view.lkml        # TSM/RSM/DSM tracking
│   ├── products.view.lkml              # Product catalog
│   ├── trade_promotions.view.lkml      # Trade promotion tracking
│   ├── kpi_dashboard.view.lkml         # Executive KPI derived table
│   └── distributor_performance.view.lkml # Distributor performance PDT
│
└── README.md
```

---

## 🔑 Key Features

### 1. 📦 Sales Performance Analytics
- Real-time order tracking and revenue analysis
- Order fulfillment rate monitoring
- Month-over-month growth calculations
- Regional and channel performance breakdown
- Replacement order tracking

### 2. 🏢 Distributor Management
- 250+ distributor performance tracking
- Credit limit utilization monitoring
- Active vs inactive distributor analysis
- Zone and region breakdown

### 3. 👥 Field Officer Tracking
- TSM/RSM/DSM performance monitoring
- Territory coverage analysis
- Sales hierarchy reporting

### 4. 🎯 Trade Promotion Analytics
- Real-time promotion tracking
- Revenue impact measurement
- Channel-specific promotion analysis
- Discount utilization monitoring

### 5. 📊 Executive KPI Dashboard (PDT)
- Persistent Derived Tables for optimized performance
- Monthly, quarterly, yearly trends
- C-suite ready insights
- Multi-dimensional analysis

---

## 🛠️ Tech Stack

| Tool | Purpose |
|------|---------|
| **Looker** | BI Platform & Dashboard Development |
| **LookML** | Semantic Data Modeling |
| **Google BigQuery** | Cloud Data Warehouse |
| **SQL** | Query Optimization & PDTs |
| **Flutter** | Mobile App (Data Source) |
| **REST APIs** | Data Pipeline Integration |

---

## 📊 Explores Available

| Explore | Description |
|---------|-------------|
| `Sales Analytics` | End-to-end sales performance |
| `Executive KPI Dashboard` | C-suite KPI monitoring |
| `Distributor Performance` | Distributor-level analytics |

---

## 📈 Business Impact

This data model architecture has been used to:
- ✅ Reduce reporting time from **days to real-time**
- ✅ Save **BDT 100,000/month** in operational costs
- ✅ Enable **C-suite decision making** with live dashboards
- ✅ Support **250+ distributors** and **300+ field offices**
- ✅ Enable **100% real-time reconciliation** with SAP SD

---

## 🚀 Getting Started

### Prerequisites
- Looker instance with BigQuery connection
- Google BigQuery dataset: `sales`
- Tables required: `orders`, `distributors`, `field_officers`, `products`, `trade_promotions`

### Setup
1. Clone this repository to your Looker project
2. Update `connection` name in `sales_analytics.model.lkml`
3. Update `sql_table_name` in each view to match your BigQuery dataset
4. Deploy and explore!

---

## 👤 Author

**Md. Humayun Rashid**
Deputy Manager – MIS & IT | BI & Data Analytics Lead

🔗 [LinkedIn](https://linkedin.com/in/mdhumayunrashid)
💻 [GitHub](https://github.com/hrashidBI)
📧 mdhumayunrashid@yahoo.com

---

## 📚 Skills Demonstrated

`LookML` `Looker` `Google BigQuery` `SQL` `Derived Tables (PDT)`
`Data Modeling` `Business Intelligence` `FMCG Analytics`
`SAP SD` `REST API Integration` `Python` `Flutter`
