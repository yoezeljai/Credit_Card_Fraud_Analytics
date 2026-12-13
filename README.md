# Credit_Card_Fraud_Analytics
Credit card fraud threatens financial integrity and consumer trust as digital transactions and fraudster tactics grow more sophisticated. This project analyzes fraud patterns, identifies key contributing factors, and explores effective detection and prevention methods.

## Dataset Description 
The dataset comprises 100,000 transactions generated to simulate real-world credit card activity. 

Each entry includes the following features:
* _TransactionID_: A unique identifier for each transaction, ensuring traceability.
* _TransactionDate_: The date and time when the transaction occurred, allowing for temporal analysis.
* _Amount_: The monetary value of the transaction, which can help identify unusually large transactions that may indicate fraud.
* _MerchantID_: An identifier for the merchant involved in the transaction, useful for assessing merchant-related fraud patterns.
* _TransactionType_: Indicates whether the transaction was a purchase or a refund, providing context for the activity.
* _Location_: The geographic location of the transaction, facilitating analysis of fraud trends by region.
* _IsFraud_: A binary target variable indicating whether the transaction is fraudulent (1) or legitimate (0).
