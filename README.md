# UPI-Transaction-and-Fraud-Risk-Analysis
End to End analysis of 250000 UPI transactions using Excel,SQL and Power BI

## Project Objective

This project explores UPI Transactions and Risk of fraud with the use of dataset UPI Transaction 2024. The goal is to help UPI app to understand what is the impact of failed UPI transactions on their revenue and to detect the potential risk of fraud which in turn will help them to improve their revenue. The dataset covers 250000 UPI transactions.

## Key Insights 

* **Overall Failed Transactions**: Out of 250,000 transactions, 12,376 (4.95%) failed, resulting in a total failed transaction value of ₹1.68 Crore (₹16,757.20K).

* **Evening Session Peak**: Evening (4 PM – 7 PM) had the highest number of failed transactions (3,629 failures, worth ₹48.56 Lakhs), while Late Night had the lowest (455 failures).

* **Weekday vs. Weekend**: During Weekdays, more transactions failed (70.65% of total failures) because overall transaction volume is higher, while Weekends had a slightly higher failure rate (5.09% vs. 4.89%).

* **Top Failed Categories**: P2P had the highest failed transactions among transaction types (5,577 failures), Grocery had the highest failed transactions among merchant categories (2,503 failures), and Shopping had the highest value lost (₹39.60 Lakhs).

* **Network & Device**: Maximum failed transactions occurred while using 4G network (7,464 failures) and Android mobiles (9,278 failures).

* **State-Wise Trend**: Maharashtra had the highest number of failed transactions (1,842 failures), whereas Rajasthan had the lowest (958 failures).

* **Fraud Risk Analysis**: Overall fraudulent transaction rate is 0.19% (480 transactions) with ₹7.20 Lakhs (₹719.63K) in fraud exposure. Kotak Bank had the highest fraud flag rate (0.25%), while Grocery (94 flags) and P2P (206 flags) had the highest fraud counts.

## Dashboard Previews

![Executive Summary](<Screenshot Pg1 Executive Summary.png>)
![Failure Breakdown](<Screenshot Pg2 Failure Breakdown.png>)
![Fraud Risk Analysis](<Screenshot Pg3 Fraud Risk Analysis.png>)

## Tools Used

* **Microsoft Excel**: Checked data quality, fixed formatting issues, and grouped transaction hours into six time sessions (Early Morning to Late Night).

* **MySQL**: Wrote 14 SQL queries using GROUP BY, ORDER BY, ROUND, and subqueries to find failure rates, lost revenue, and fraud exposure across banks, states, and merchant categories.

* **Power BI**: Created DAX measures, a Field Parameter toggle (Transaction Type, Network Type, Device Type), slicers, and drill-through navigation across three dashboard pages.

## Challenges Faced and Solutions

* **Importing Large Dataset in MySQL**: Since the dataset contains 250,000 rows, the normal import wizard in MySQL Workbench crashed. I searched for a faster method and used the LOAD DATA LOCAL INFILE command, which loaded all rows very fast without losing any row.

* **Session Sorting in Power BI**: When I tried creating a new column for Session Order in DAX after loading data into Power BI, it gave an error when sorting Sessions. So I went back to Power Query (Transform Data), created a Conditional Column for Session Order (1 to 6), loaded the data again, and used Sort by column to sort the chart properly.

## Recommendations

* **Handle Evening Peak Load:** Since maximum transactions fail during Evening (4 PM – 7 PM), the technical team should check server capacity and payment processing during peak evening hours.

* **Improve Android & 4G Payment Flow**: Since most failures happen on Android mobiles and 4G networks, improving app retry handling on 4G connections can help reduce failed payments.

* **State-Level Support:** Focus on fast refund processing and merchant support in high-failure states like Maharashtra, which recorded the highest number of failed transactions (1,842 failures).
  
* **Strengthen Fraud Monitoring**: Adding extra fraud checks during Evening sessions and for higher-risk banks and categories can help reduce fraud exposure.


