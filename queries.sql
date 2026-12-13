CREATE DATABASE credit_card_fraud_analytics;    		-- Created an database

USE credit_card_fraud_analytics;

SELECT COUNT(*) FROM transactions;						-- Has 100,000 rows.

DESCRIBE transactions;

SELECT SUM(IsFraud) FROM transactions;
