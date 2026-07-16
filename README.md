# 📊 Sales Performance Dashboard

## 📝 Project Overview

An end-to-end sales analytics solution designed to analyze and evaluate sales performance across products, customers, countries, and time. Utilizing **MySQL** for relational data exploration and **Power BI** for interactive business intelligence, this project translates raw transactional data into strategic insights for decision-making.

The project models historical sales data (2003–2005) to track key performance indicators (KPIs), analyze monthly and quarterly revenue trends, evaluate product line performance, and analyze geographic sales distribution and customer revenue contribution. A custom **Premium Executive Dark Theme (Emerald & Gold)** was developed and applied to the dashboard.

---

## 💼 Business Problem

To drive growth and streamline operations, leadership requires answers to several key business questions:

- What is the overall sales performance and revenue trajectory over time?
- Which product lines and individual products generate the highest revenue?
- Who are the top-value customers, and where are the primary geographic markets located?
- How does deal size (Small, Medium, Large) affect total sales volume?

---

## 🎯 Objectives

- **Establish Key Metrics**: Define and visualize primary KPIs, including Total Revenue, Total Orders, Average Order Value, and Top Country.
- **Analyze Trends**: Identify seasonal sales patterns and year-over-year revenue growth.
- **Segment Markets & Products**: Pinpoint high-performing regions and product categories.
- **Deliver Interactive Dashboard**: Build a dashboard using a professional dark theme layout.

---

## 🔄 Project Workflow

```text
CSV Dataset
      ↓
    MySQL
      ↓
SQL Analysis
      ↓
   Power BI
      ↓
  Dashboard
```

---

## 🖼️ Dashboard Preview

![Dashboard Preview](dashboard/dashboard_preview.png)

---

## ⚙️ Dashboard Features

- **Dynamic KPI Summary**: High-level visual cards showcasing Total Revenue, Total Orders, Average Order Value, and Top Country.
- **Revenue Trend Analysis**: A line chart showing monthly sales trends across years to observe seasonality.
- **Revenue by Product Line**: A horizontal bar chart illustrating revenue share across product lines.
- **Revenue by Country (Top 5)**: A horizontal bar chart showing top-performing markets.
- **Revenue by Deal Size**: A donut chart displaying revenue contribution by deal size (Small, Medium, Large).

---

## 📁 Dataset Description

The dataset is sourced from Kaggle (Sample Sales Data) and contains **2,823 records** spanning the years 2003 to 2005. It records sales transaction details, including order details (order number, line item, quantity, unit price, date, status), product info (category, code, MSRP), customer demographics (name, contact, address), and geographic attributes (city, state, country, territory).

---

## 🧰 Tools & Technologies

- **Database Engine**: MySQL (Database creation, data exploration, and KPI query validation)
- **BI & Analytics Platform**: Power BI Desktop
- **Theme Configuration**: JSON (Custom Theme Styling)
- **Version Control**: Git & GitHub

---

## 🔑 Key SQL Concepts Used

- Aggregate Functions (`SUM`, `COUNT`, `AVG`, `ROUND`)
- `GROUP BY` and `ORDER BY`
- `CASE` Statements
- Date Functions (`STR_TO_DATE`, `DATEDIFF`, `YEAR`, `MONTH`)
- Subqueries
- RFM (Recency, Frequency, Monetary) Customer Analysis

---

## 📈 KPIs Explained

The dashboard tracks four primary KPIs to measure sales health:

- **Total Revenue**: The sum of all sales values from completed (Shipped) orders, showing overall business volume.
- **Total Orders**: The count of distinct order numbers, indicating transaction volume.
- **Avg Order Value (AOV)**: Calculated as the average sales value per transaction line item, highlighting average transaction line size.
- **Top Country**: The country contributing the highest revenue share.

---

## 📊 Visualizations Used

- **KPI Cards**: Positioned at the top to provide an instant, high-level summary of core business metrics.
- **Line Chart (Revenue Trend)**: Plots monthly revenue across multiple years. Uses a 3px line width and size 6 markers to highlight seasonal peaks (such as the November sales spikes).
- **Bar Chart (Revenue by Country (Top 5))**: Horizontal bar chart showing the top 5 countries ordered by total revenue. Axis titles are hidden to maximize the data-ink ratio.
- **Bar Chart (Revenue by Product Line)**: Horizontal bar chart displaying the revenue contribution of each product category to total sales.
- **Donut Chart (Revenue by Deal Size)**: Visualizes the division of sales between Small, Medium, and Large deals. The legend is positioned at the bottom.

---

## 🧹 Data Cleaning & Transformation

To prepare the dataset for analysis, the following transformations were performed:

1. **Date Parsing & Standardization**: Transformed the raw order date string into a structured date format for proper time-series rendering.
2. **Transaction Filtering**: Filtered records to isolate 'Shipped' orders, aligning KPIs with realized revenue.

---

## 🔢 DAX Measures Used

The following DAX measures were created to drive the interactive elements of the dashboard:

- Total Revenue
- Total Orders
- Average Order Value
- Shipped Revenue

---

## 🎨 Design System & Theme

The dashboard utilizes a custom **Premium Executive Dark Theme (Emerald & Gold)**:

- **Background Canvas**: Deep slate-charcoal (`#0E1317`) paired with structured visual containers (`#1A222A`).
- **Typography**: Consistent hierarchy using _Segoe UI_ and _Segoe UI Semibold_ for visual headers.
- **Color Accents**: Vibrant Emerald Green (`#10B981`) for KPIs and positive indicators; Champagne Gold (`#E2C792`) for header details, selections, and totals.
- **Axis Colors**: Custom text styling utilizing `#C7D2E0` for axis labels to ensure clear readability on dark backgrounds.

The theme settings are stored in the `dashboard/executive_theme.json` file.

---

## 💡 Business Insights

Based on the SQL query results and dashboard analysis, the following insights were uncovered:

1.  **Total Sales Performance**: The business generated approximately **$9.29M** in total shipped revenue across **286** distinct customer orders.
2.  **Product Line Strength**: Classic Cars generated the highest revenue among all product lines.
3.  **Geographic Concentration**: The **USA** generated the highest revenue among all countries.
4.  **Deal Size Distribution**: Transactions classified as **Medium** deal sizes contributed the largest share of overall revenue.
5.  **Top Customer Account**: Euro Shopping Channel generated the highest revenue among all customers.
6.  **Seasonality Patterns**: Revenue peaked in **November** across multiple years, indicating strong end-of-year seasonal sales spikes.

---

## 📂 Repository Structure

```text
Sales_Performance_Dashboard/
│
├── dashboard/
│   ├── sales_dashboard.pbix         # Interactive Power BI report file
│   ├── executive_theme.json        # Custom Emerald & Gold theme JSON
│   └── dashboard_preview.png       # Dashboard screenshot preview
│
├── data/
│   └── sales_data.csv              # Raw Kaggle sales dataset
│
├── sql/
│   └── analysis_queries.sql        # Database queries & RFM analysis
│
└── README.md                       # Documentation & Portfolio Guide
```

---

## 🚀 How to Run the Project

To explore the SQL queries and interactive dashboard locally:

### 1. Database Setup

1.  Import [sales_data.csv](data/sales_data.csv) into your local MySQL database.
2.  Open and run [analysis_queries.sql](sql/analysis_queries.sql) in MySQL Workbench or command-line client to view dataset checks and RFM segmentation.

### 2. Power BI Dashboard Setup

1.  Install the latest version of [Power BI Desktop](https://powerbi.microsoft.com/desktop/).
2.  Open the [sales_dashboard.pbix](dashboard/sales_dashboard.pbix) file.
3.  Ensure the custom theme is loaded:
    - Go to **View** tab $\rightarrow$ click the **Themes** dropdown.
    - Select **Browse for themes** and select [executive_theme.json](dashboard/executive_theme.json).
4.  Refresh the data source if prompted after opening the report.

---

## 🔮 Future Improvements

- Customer Segmentation (RFM Dashboard)
- Profit Analysis
- Sales Forecasting
- Interactive Drill-through Pages

---

## 👤 Author

**Ayushi Dhimmar**

- **GitHub**: [AyushiDhimmar](https://github.com/AyushiDhimmar)
- **LinkedIn**: [ayushi-dhimmar](https://www.linkedin.com/in/ayushi-dhimmar)
