# Credit_Card_Fraud_Analytics
Credit card fraud threatens financial integrity and consumer trust as digital transactions and fraudster tactics grow more sophisticated. This project analyzes fraud patterns, identifies key contributing factors, and explores effective detection and prevention methods.

SQL practice project: analysing simulated credit card transactions to find where fraud concentrates and what an amount-based decline rule would cost.

## Dataset Description 
- **Source:** Credit Card Fraud Detection by bhadramohit (Kaggle): https://www.kaggle.com/datasets/bhadramohit/credit-card-fraud-detection
- **Licence:** _Community Data License Agreement - Sharing - Version 1.0_, "License" on the right
- **Rows:** `SELECT COUNT(*) FROM transactions;`  - 100,000 Rows
- **Fraud transactions:** `SELECT SUM(IsFraud) FROM transactions;` - 1000 Rows.
- **Nature of data:** simulated, not real cardholder data. Used here for SQL practice, so findings illustrate method, not real-world fraud rates.
- **Raw data is not committed** (see `.gitignore`). Download it from the link above and create the table with `schema.sql`.

Each entry includes the following features:
* _TransactionID_: A unique identifier for each transaction, ensuring traceability.
* _TransactionDate_: The date and time when the transaction occurred, allowing for temporal analysis.
* _Amount_: The monetary value of the transaction, which can help identify unusually large transactions that may indicate fraud.
* _MerchantID_: An identifier for the merchant involved in the transaction, useful for assessing merchant-related fraud patterns.
* _TransactionType_: Indicates whether the transaction was a purchase or a refund, providing context for the activity.
* _Location_: The geographic location of the transaction, facilitating analysis of fraud trends by region.
* _IsFraud_: A binary target variable indicating whether the transaction is fraudulent (1) or legitimate (0).

## Business questions
| # | Question | File |
|---|----------|------|
| 1 | What is the overall fraud rate, by count and by value? | q01_fraud_rate.sql |
| 2 | How does fraud rate vary by amount band? | q02_fraud_by_amount_band.sql |
| 3 | How does fraud rate vary by hour of day? | q03_fraud_by_hour.sql |
| 4 | How do fraud count and value trend over time (daily, with a 7-day rolling average)? | q04_fraud_trend.sql |
| 5 | Which merchants have repeated fraud, and is their fraud rate above baseline? (minimum volume applied) | q05_repeat_fraud_merchants.sql |
| 6 | Is the fraud rate different for purchases vs refunds? | q06_fraud_by_transaction_type.sql |
| 7 | Which locations have the highest fraud rate and fraud value? | q07_fraud_by_location.sql |
| 8 | If we decline every transaction above amount X, how much fraud is caught vs how many legitimate transactions are blocked? | q08_decline_threshold_tradeoff.sql |

## Approach
- **Stack:** MySQL 8 (Workbench), single `transactions` table.
- **One query file per question** in `/queries`, named `qNN_<topic>.sql`.
- **Answers:** each result table plus a one-line insight is added to this README as the query is completed.
- **Definitions:** fraud rate = fraud count ÷ total count. Value rate = fraud amount ÷ total amount. Segments below a minimum volume are flagged as too thin to read.
- **Skills practised:** CTEs, window functions (`RANK`, `NTILE`, rolling averages, cumulative sums), conditional aggregation, safe division with `NULLIF`.
- **Limitations:** no cardholder ID and no model score in the data, so card-level repeat fraud and score-threshold trade-offs are out of scope. Q8 simulates an amount-based rule only.
