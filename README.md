# Workforce Optimization (WFO) & Contact Center Operations Analytics

## Project Overview
An end-to-end Workforce Management (WFM) and Contact Center Operations analytics solution built using **SQL Server** and **Power BI**. Designed from an operational perspective, this project evaluates service level performance, call volume forecasting, agent utilization, and interval-level staffing gaps across **3M+ interactions**, **18 queues**, **5 business units**, and **3 global regions (AMER, APAC, EMEA)**.

---

## Dashboard Preview

### 1. Executive Overview
![Executive Overview](executive_overview.PNG)

### 2. Workforce Capacity & Peak Hour Analysis
![Workforce Capacity & Peak Hours](workforce_capacity.PNG)

### 3. Granular Queue Tooltip
![Custom Tooltip](custom_tooltip.png)

---

## Tech Stack & Data Architecture
* **SQL Server (T-SQL):** Transformed raw operational tables into clean, analytics-ready **SQL Views** following a **Star Schema** architecture (`Fact` table connected to `Dim_Date`, `Dim_Queue`, and `Dim_Geography`).
* **Power BI & DAX:** 
  * Built a dedicated, relationship-free **Measures Table** for clean model organization.
  * Engineered **Weighted DAX calculations** (`Weighted AHT`, `Weighted SLA %`, `Weighted Occupancy %`, and `Weighted Shrinkage %`) using `SUMX` and `DIVIDE` to prevent statistical distortion across varying queue volumes.
* **UI/UX Design:** Designed a cohesive dark-navy executive interface featuring custom page navigation buttons, dynamic slicers, conditional formatting heatmaps, and custom report-page tooltips.

---

## Key Operational KPIs Tracked
* **Total Offered Volume:** `3M` interactions compared against planned forecast volume.
* **Weighted SLA %:** `82.44%` across all queues and business units.
* **Weighted AHT:** `539.89` seconds.
* **Abandonment Rate %:** `5.32%`.
* **Forecast Accuracy %:** `98.19%`.
* **Staffing Gap (FTE):** `359` net FTE variance tracked across intervals and queues.

---

## Key Operational Insights
* **Macro vs. Micro Capacity:** While overall Forecast Accuracy reached **98.19%**, interval-level analysis uncovered recurring net FTE staffing deficits specifically during **Hours 1, 15, and 22**.
* **Abandonment Hotspots:** Breaking down performance by Business Unit revealed higher abandonment pressure in the **Retail** vertical compared to Telecom and Banking.
* **Root-Cause Drilldown:** The 24-hour Queue Heatmap paired with a custom hover tooltip enables operations leads to inspect interval-level SLA, AHT, and abandonment in seconds.
