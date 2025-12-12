# 🏥 Hospital Operational Efficiency & Revenue Analysis

![Hospital Dashboard Preview]
"C:\Users\INTEL\Desktop\Hospital_Efficiency Analysis\Dashboard\Dashboard_Report.png"


## 📌 Project Overview
**Role:** Data Analyst  
**Tools:** SQL (MySQL), Power BI, DAX, Data Modeling  
**Domain:** Healthcare Analytics  

## Business Problem
"City Care Hospital" faced challenges with **uneven doctor workloads**, **high cancellation rates**, and **delayed revenue collection**. This project analyzes patient and appointment data to identify bottlenecks and forecast revenue recovery opportunities.

---

## 🔍 Key Business Insights & Recommendations

### 1. 🚨 The Cash Flow Crisis (Financial Health)
* **Insight:** The hospital has a severe collection bottleneck. **Pending Revenue ($184.61K)** is currently higher than **Collected Revenue ($173.42K)**.
* **Evidence:** The "Revenue Realization" trend line shows pending payments consistently outpacing collections since October.
* **Recommendation:** Immediate audit of the billing department is required to close the $184k gap.

### 2. ⚠️ Operational Inefficiency (Cancellations)
* **Insight:** The **Cancellation Rate is 25.5%**, meaning 1 in 4 patients do not show up.
* **Evidence:** Tuesdays experience the highest volume of cancellations compared to other weekdays.
* **Recommendation:** Implement automated SMS reminders specifically for Tuesday appointments to reduce "No-Shows."

### 3. 👨‍⚕️ Staffing Imbalance (Resource Allocation)
* **Insight:** Workload is unevenly distributed. Top performers are carrying **2x the load** of others.
* **Evidence:** Dr. Sarah Taylor (29 visits) sees more than double the patients of Dr. Robert Davis (13 visits).
* **Recommendation:** Re-distribute "General Checkup" cases from Dr. Taylor to Dr. Davis to prevent burnout and reduce patient wait times.

---

## 🛠️ Technical Skills Demonstrated

### 🔹 SQL (MySQL Workbench)
* **Advanced Querying:** Designed and executed complex queries using `INNER/LEFT JOINS`, `Subqueries`, and `Window Functions` (ROW_NUMBER, RANK) to derive insights.
* **Database Management:** Wrote DDL scripts (`CREATE TABLE`) to normalize raw data into a 5-table schema (Patients, Doctors, Appointments, Treatments, Billing).
* **Data Extraction Strategy:** Overcame server connectivity constraints by executing batch data exports (CSV) from MySQL Workbench to act as the source for Power BI.
* **Data Logic:** Applied `CASE WHEN` logic and `Date Functions` to standardize timestamps and patient records.

### 🔹 Power BI & DAX
* **Data Modeling:** Manually designed a **Star Schema** by establishing relationships between flat CSV files (connecting `patient_id`, `doctor_id`, etc.) to enable dynamic filtering.
* **Advanced DAX Measures:**
    * **Time Intelligence:** Calculated `Cancellation Rates` using `CALCULATE` and `DIVIDE`.

### 🔹 Data Analysis & Problem Solving
* **Operational Efficiency:** Identified specific bottlenecks (e.g., Tuesday rush hours) by analyzing cancellation patterns against appointment volume.
* **Troubleshooting:** Resolved "Safe Update Mode" errors in SQL and fixed sorting logic in Power BI to ensure accurate reporting.

---

## 📂 Project Structure

| File | Description |
| :--- | :--- |
| `Analysis_Queries.sql` | The 30+ SQL queries solving specific business questions. |
| `Hospital_Project.pbix` | The Power BI source file. |
| `Data/` | The raw CSV files used for analysis. |

---

## 🚀 How to Run This Project
1. **SQL:** Import the CSV files into MySQL/SQL Server and run the scripts in the 'Table_creation' & `Analysis_Scripts` file.
2. **Power BI:** Open `Hospital_.pbix`. If the data source path breaks, go to `Transform Data` > `Data Source Settings` and point it to your local CSV folder.

---
*Author: Harshraj Suryawanshi* *Connect with me on www.linkedin.com/in/harshrajanalyst*
