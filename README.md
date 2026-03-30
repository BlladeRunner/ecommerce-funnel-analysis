# 🛒 E-commerce Funnel Analysis

## 📊 Project Overview
This project analyzes user behavior across an e-commerce funnel using event-level data.

The goal is to understand how users move through key stages:
- viewing products,
- adding items to cart,
- completing purchases.

The analysis focuses on identifying **conversion rates, drop-offs, and bottlenecks** in the user journey.

---

## 🎯 Business Problem
E-commerce companies often struggle with low conversion rates.

This project answers key questions:
- How many users reach each stage of the funnel?
- Where do most users drop off?
- What is the overall conversion rate?
- How does conversion change over time?

---

## 📈 Key Metrics
- Total Users  
- Viewed Users  
- Cart Users  
- Buyers  
- View → Cart Conversion Rate  
- Cart → Purchase Conversion Rate  
- Overall Conversion Rate  
- Drop-offs at each stage  

---

## 🧠 Methodology

### 1. Event-Based Tracking
Users are tracked using `visitorid`, and actions are defined by events:
- `view`
- `addtocart`
- `transaction`

---

### 2. Funnel Construction
Each user is mapped into funnel stages using SQL:

```sql
MAX(CASE WHEN event = 'view' THEN 1 ELSE 0 END) AS viewed,
MAX(CASE WHEN event = 'addtocart' THEN 1 ELSE 0 END) AS added_to_cart,
MAX(CASE WHEN event = 'transaction' THEN 1 ELSE 0 END) AS purchased
```

### 3. Conversion Calculation
```
view_to_cart_rate = cart_users / viewed_users  
cart_to_purchase_rate = buyers / cart_users  
overall_conversion_rate = buyers / viewed_users
```

## 📊 Key Findings
- 🔻 Major drop-off occurs between View → Add to Cart
- 📉 Only ~2.7% of users add items to cart
- 📉 Overall conversion rate is ~0.8%
- ⚠️ Most users leave before engaging with the product

👉 Insight:
The biggest bottleneck is early-stage engagement, indicating potential UX, pricing, or product relevance issues.

## 📊 Dashboard Overview
The project includes a Power BI dashboard with:
- KPI cards (Users, Buyers, Conversion Rates)
- Funnel visualization (View → Cart → Purchase)
- Monthly conversion trends
- Drop-off analysis

## 🛠 Tools Used
- SQL (data transformation & funnel logic)
- Python (data loading into SQLite)
- SQLite (data storage & querying)
- Power BI (dashboard & visualization)

## 📂 Project Structure
```
ecommerce-funnel-analysis/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── sql/
│   ├── 01_funnel_analysis.sql
│   ├── 02_funnel_by_month.sql
│   ├── 03_drop_off_analysis.sql
│   └── 04_funnel_stage_counts.sql
│
├── scripts/
│   └── load_events_to_sqlite.py
│
├── powerbi/
│   └── funnel_dashboard.pbix
│
├── images/
│   ├── funnel_overview.png
│   └── funnel_trend.png
│
├── README.md
└── .gitignore
```

## 📸 Dashboard Preview
Funnel Overview
Conversion Trends

## 📦 Dataset
The dataset is not included in the repository due to size limitations.

### Source:
https://www.kaggle.com/datasets/retailrocket/ecommerce-dataset

### Main file used:
- events.csv

### To reproduce the project:
- Download the dataset from Kaggle
- Place it into data/raw/
- Run the loading script

## 🎯 Business Recommendations
- Improve product page experience (UX/UI)
- Optimize product discovery and relevance
- Introduce incentives (discounts, reminders)
- Analyze user behavior before cart stage

## 📚 What I Learned
- How to build funnel analysis from raw event data
- How to calculate conversion rates using SQL
- How to identify bottlenecks in user journeys
- How to structure analytics projects for real-world scenarios

## 📌 Status
🚧 In progress

🔙 [Back to Portfolio](https://github.com/BlladeRunner)