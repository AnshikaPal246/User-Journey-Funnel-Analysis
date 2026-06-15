CREATE DATABASE db;
USE project_db;
 SHOW DATABASES;
 SELECT *
FROM customer_journey
LIMIT 5;
SELECT PageType, COUNT(*)
FROM customer_journey
GROUP BY PageType;
SELECT
ROUND(AVG(Purchased)*100,2) AS Purchase_Rate
FROM customer_journey;
SELECT DeviceType,
ROUND(AVG(Purchased)*100,2) AS Purchase_Rate
FROM customer_journey
GROUP BY DeviceType;
SELECT Country,
ROUND(AVG(Purchased)*100,2) AS Purchase_Rate
FROM customer_journey
GROUP BY Country
ORDER BY Purchase_Rate DESC;
SELECT ReferralSource,
ROUND(AVG(Purchased)*100,2) AS Purchase_Rate
FROM customer_journey
GROUP BY ReferralSource
ORDER BY Purchase_Rate DESC;
SELECT ItemsInCart,
COUNT(*) AS Sessions
FROM customer_journey
GROUP BY ItemsInCart
ORDER BY ItemsInCart;
SELECT Purchased,
ROUND(AVG(TimeOnPage_seconds),2) AS Avg_Time
FROM customer_journey
GROUP BY Purchased;