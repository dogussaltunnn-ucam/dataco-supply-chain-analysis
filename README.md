# DataCo Supply Chain Operational Performance Dashboard

This project analyzes operational performance in a supply chain dataset with a focus on delivery delays, shipping efficiency, category-level sales, and profitability.

The analysis was conducted using SQL for data exploration and Tableau for dashboard development.

## Project Overview

The goal of this project was to identify operational bottlenecks and uncover business insights related to:

- late delivery risk
- actual vs scheduled shipping time
- delivery status distribution
- payment type differences
- top-performing product categories
- profitability by category
- delivery risk across large product categories

## Tools Used

- SQL
- Tableau Public
- DBeaver
- CSV dataset analysis

## Dashboard Preview




![Görüntü 1-4-26 11 29](https://github.com/user-attachments/assets/3fe15918-7a30-41c8-825b-3b5737396226)



## Live Dashboard

[
](https://public.tableau.com/views/DataCoSupplyChainOperationalPerformanceDashboard/Dashboard1?:language=en-US&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link)
## Dataset

Source: DataCo Smart Supply Chain dataset

## Business Questions

This project aimed to answer the following questions:

- How common is late delivery risk?
- Is actual shipping time longer than scheduled shipping time?
- What is the most common delivery outcome?
- Which payment types show higher late-delivery risk?
- Which categories generate the most sales?
- Which categories generate the most total benefit?
- Is delivery risk concentrated in a few categories, or is it widespread across large categories?

## Key Findings

- The dataset contains **180,519** orders.
- **54.83%** of orders are associated with late delivery risk.
- Actual shipping time averages **3.50 days**, while scheduled shipping time averages **2.93 days**.
- The average delay gap is **0.57 days**.
- **Late delivery** is the most common delivery outcome, accounting for **54.83%** of orders.
- **Fishing** is the top category in both **total sales** and **total benefit**.
- Large product categories show late-delivery risk rates mostly clustered around the **54%–56%** range, suggesting a broader operational issue rather than a category-specific problem.
- Among payment types, **TRANSFER** shows a lower late-delivery risk than the other major payment methods.

## Dashboard Contents

The dashboard includes:

- Total Orders KPI
- Late Delivery Risk Rate KPI
- Avg Real Shipping Days KPI
- Avg Scheduled Shipping Days KPI
- Avg Delay Gap KPI
- Delivery Status Distribution
- Payment Type by Late Delivery Risk
- Top Categories by Total Sales
- Top Categories by Total Benefit
- Large Categories by Late Delivery Risk

## Project Structure

```bash
dataco-supply-chain-analysis/
│
├── README.md
├── sql/
│   └── dataco_supply_chain_analysis.sql
├── screenshots/
│   └── dashboard-overview.png
└── tableau/
    └── dataco_supply_chain_dashboard.twb
