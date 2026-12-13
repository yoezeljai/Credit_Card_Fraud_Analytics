CREATE TABLE `transactions` (
  `TransactionID` int DEFAULT NULL,
  `TransactionDate` datetime DEFAULT NULL,
  `Amount` double DEFAULT NULL,
  `MerchantID` int DEFAULT NULL,
  `TransactionType` text,
  `Location` text,
  `IsFraud` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
