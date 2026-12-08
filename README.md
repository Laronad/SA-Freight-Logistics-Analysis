# South African Freight & Corridor Logistics Analysis

![Dashboard Preview](dashboard_preview.png)

## Project Overview
This project analyzes shipment performance, fuel cost efficiency (ZAR), and operational bottlenecks across major Southern African freight corridors—including the **N3 (Durban Port–Gauteng)**, **N1 (Cape Town–Gauteng)**, and cross-border routes to **Gaborone** and **Beitbridge**.

* **Tools Used:** SQL (SQLite), Power BI Desktop, DAX
* **Data Source:** Simulated operational dataset (30 freight shipments) modeled on real-world Southern African logistics corridors, typical transit durations, ZAR diesel costs, and port/border delay patterns.

## Key Metrics & Findings
* **On-Time Delivery (OTD) Rate:** **50.0%** (15 of 30 shipments arrived on schedule), highlighting significant room for route and scheduling optimization.
* **Average Delay:** **1.90 hours** per shipment across all corridors, driven heavily by external bottlenecks rather than transit speed.
* **Average Fuel Efficiency:** **R10.22 per km** across long-haul and cross-border fleet operations.
* **Primary Bottlenecks:** **Border Customs Delays** (5 incidents) and **Port Congestion** (5 incidents) account for two-thirds of all delayed shipments, with the **N1 North Corridor** experiencing the highest average delay hours.

## Business Recommendations
1. **Dynamic Buffer Scheduling on Port & Cross-Border Routes:** Add a 3–4 hour customs/port clearance buffer to planned transit windows for Durban Port and Beitbridge dispatches to improve customer SLA accuracy.
2. **Pre-Clearance Digital Documentation:** Implement mandatory 24-hour pre-arrival customs filing for cross-border loads (`N1 North` and `Trans-Kalahari/N4`) to reduce border dwell times.
3. **Fuel & Route Optimization:** Review carrier allocation and load consolidation on corridors exceeding **R10.22/km** to protect operating margins.

## Repository Files
* `SA_Logistics_Dashboard.pbix` – Interactive Power BI report file
* `logistics_analysis.sql` – SQL queries used for KPI calculation and root-cause exploration
* `sa_freight_shipments.csv` – Simulated shipment dataset
