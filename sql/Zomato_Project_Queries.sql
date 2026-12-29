USE zomato_bi;

SELECT 'cities' AS table_name, COUNT(*) AS total_rows FROM cities
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'restaurants', COUNT(*) FROM restaurants
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'menu', COUNT(*) FROM menu
UNION ALL
SELECT 'delivery_partners', COUNT(*) FROM delivery_partners
UNION ALL
SELECT 'payments', COUNT(*) FROM payments
UNION ALL
SELECT 'customer_feedback', COUNT(*) FROM customer_feedback
UNION ALL
SELECT 'promotions', COUNT(*) FROM promotions
UNION ALL
SELECT 'weather', COUNT(*) FROM weather
UNION ALL
SELECT 'traffic', COUNT(*) FROM traffic;


SELECT
    TABLE_NAME,
    COLUMN_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'zomato_bi'
  AND REFERENCED_TABLE_NAME IS NOT NULL;

SHOW CREATE TABLE orders;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'zomato_bi'
ORDER BY TABLE_NAME, ORDINAL_POSITION;

USE zomato_bi;

SELECT 'customers.CustomerID' AS checked_id, COUNT(*) AS duplicate_groups
FROM (
    SELECT CustomerID
    FROM customers
    GROUP BY CustomerID
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'restaurants.RestaurantID', COUNT(*)
FROM (
    SELECT RestaurantID
    FROM restaurants
    GROUP BY RestaurantID
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'delivery_partners.DeliveryPartnerID', COUNT(*)
FROM (
    SELECT DeliveryPartnerID
    FROM delivery_partners
    GROUP BY DeliveryPartnerID
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'orders.OrderID', COUNT(*)
FROM (
    SELECT OrderID
    FROM orders
    GROUP BY OrderID
    HAVING COUNT(*) > 1
) AS d

UNION ALL

SELECT 'menu.FoodItemID', COUNT(*)
FROM (
    SELECT FoodItemID
    FROM menu
    GROUP BY FoodItemID
    HAVING COUNT(*) > 1
) AS d;

SELECT 'customers' AS table_name, CustomerID AS duplicate_id, COUNT(*) AS occurrences
FROM customers
GROUP BY CustomerID
HAVING COUNT(*) > 1

UNION ALL

SELECT 'delivery_partners', DeliveryPartnerID, COUNT(*)
FROM delivery_partners
GROUP BY DeliveryPartnerID
HAVING COUNT(*) > 1

UNION ALL

SELECT 'orders', OrderID, COUNT(*)
FROM orders
GROUP BY OrderID
HAVING COUNT(*) > 1

ORDER BY table_name, occurrences DESC
LIMIT 30;

SELECT *
FROM customers
WHERE CustomerID = 22;

SELECT
    CustomerID,
    Name,
    Age,
    Gender,
    Phone,
    Email,
    City,
    State,
    Pincode,
    RegistrationDate,
    Membership,
    TotalOrders,
    PreferredCuisine,
    COUNT(*) AS occurrences
FROM customers
WHERE CustomerID = 22
GROUP BY
    CustomerID, Name, Age, Gender, Phone, Email,
    City, State, Pincode, RegistrationDate,
    Membership, TotalOrders, PreferredCuisine;

SELECT COUNT(*) AS occurrences
FROM customers
WHERE CustomerID = 22;

SELECT COUNT(*) AS exact_duplicate_groups
FROM (
    SELECT *
    FROM customers
    GROUP BY
        CustomerID, Name, Age, Gender, Phone, Email,
        City, State, Pincode, RegistrationDate,
        Membership, TotalOrders, PreferredCuisine
    HAVING COUNT(*) > 1
) AS duplicates;

CREATE TABLE customers_backup AS
SELECT * FROM customers;

SELECT
    (SELECT COUNT(*) FROM customers) AS original_rows,
    (SELECT COUNT(*) FROM customers_backup) AS backup_rows;
    
CREATE TABLE customers_clean AS
SELECT DISTINCT *
FROM customers;

SELECT
    (SELECT COUNT(*) FROM customers) AS original_rows,
    (SELECT COUNT(*) FROM customers_clean) AS cleaned_rows;
    
SELECT COUNT(*) AS remaining_duplicates
FROM (
    SELECT *
    FROM customers_clean
    GROUP BY
        CustomerID, Name, Age, Gender, Phone, Email,
        City, State, Pincode, RegistrationDate,
        Membership, TotalOrders, PreferredCuisine
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    CustomerID,
    COUNT(*) AS occurrences
FROM customers_clean
GROUP BY CustomerID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT
    DeliveryPartnerID,
    COUNT(*) AS occurrences
FROM delivery_partners
GROUP BY DeliveryPartnerID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT *
FROM delivery_partners
WHERE DeliveryPartnerID = 1;

SELECT COUNT(*) AS exact_duplicate_groups
FROM (
    SELECT *
    FROM delivery_partners
    GROUP BY
        DeliveryPartnerID, Name, Age, Gender, VehicleType,
        City, JoiningDate, Rating, CompletedDeliveries
    HAVING COUNT(*) > 1
) AS duplicates;

SELECT
    (SELECT COUNT(*) FROM delivery_partners) AS original_rows,
    (SELECT COUNT(*) FROM (
        SELECT DISTINCT *
        FROM delivery_partners
    ) AS d) AS distinct_rows;
    
CREATE TABLE delivery_partners_backup AS
SELECT * FROM delivery_partners;
CREATE TABLE delivery_partners_clean AS
SELECT DISTINCT *
FROM delivery_partners;

SELECT
    (SELECT COUNT(*) FROM delivery_partners) AS original_rows,
    (SELECT COUNT(*) FROM delivery_partners_clean) AS cleaned_rows;
    
SELECT
    DeliveryPartnerID,
    COUNT(*) AS occurrences
FROM delivery_partners_clean
GROUP BY DeliveryPartnerID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT
    OrderID,
    COUNT(*) AS occurrences
FROM orders
GROUP BY OrderID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT *
FROM orders
WHERE OrderID = 100146;

SELECT
    (SELECT COUNT(*) FROM orders) AS original_rows,
    (SELECT COUNT(*) FROM (
        SELECT DISTINCT *
        FROM orders
    ) AS d) AS distinct_rows;

CREATE TABLE orders_backup AS
SELECT * FROM orders;

CREATE TABLE orders_clean AS
SELECT DISTINCT *
FROM orders;
SELECT
    (SELECT COUNT(*) FROM orders) AS original_rows,
    (SELECT COUNT(*) FROM orders_clean) AS cleaned_rows;

SELECT
    OrderID,
    COUNT(*) AS occurrences
FROM orders_clean
GROUP BY OrderID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT
    RestaurantID,
    COUNT(*) AS occurrences
FROM restaurants
GROUP BY RestaurantID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT
    FoodItemID,
    COUNT(*) AS occurrences
FROM menu
GROUP BY FoodItemID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT PaymentID, COUNT(*) AS occurrences
FROM payments
GROUP BY PaymentID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT FeedbackID, COUNT(*) AS occurrences
FROM customer_feedback
GROUP BY FeedbackID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT PromotionID, COUNT(*) AS occurrences
FROM promotions
GROUP BY PromotionID
HAVING COUNT(*) > 1
LIMIT 10;

SELECT CityID, COUNT(*) AS occurrences
FROM cities
GROUP BY CityID
HAVING COUNT(*) > 1
LIMIT 10;

-- Checking records with invalid or missing OrderDate
SELECT
    OrderDate,
    COUNT(*) AS TotalOrders
FROM orders
WHERE OrderStatus IN ('Delivered', 'Delivered Late')
  AND YEAR(OrderDate) IS NULL
GROUP BY OrderDate;

show columns from orders LIKE 'OrderDate';

SELECT
    CASE
        WHEN OrderDate REGEXP '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'
            THEN 'DD-MM-YYYY'
        WHEN OrderDate REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'
            THEN 'Slash-separated date'
        WHEN OrderDate REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
            THEN 'YYYY-MM-DD'
        ELSE 'Other or NULL'
    END AS DateFormat,
    COUNT(*) AS TotalRecords
FROM orders
GROUP BY DateFormat;
SELECT
    CASE
        WHEN CAST(SUBSTRING_INDEX(OrderDate, '/', 1) AS UNSIGNED) > 12
            THEN 'DD/MM/YYYY'
        WHEN CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(OrderDate, '/', 2), '/', -1) AS UNSIGNED) > 12
            THEN 'MM/DD/YYYY'
        ELSE 'Ambiguos'
    END AS SlashFormat,
    COUNT(*) AS TotalRecords
FROM orders
WHERE OrderDate LIKE '%/%'
GROUP BY SlashFormat;

SELECT
    OrderDate,
    COUNT(*) AS TotalOrders
FROM orders
WHERE OrderDate REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'
  AND CAST(SUBSTRING_INDEX(OrderDate, '/', 1) AS UNSIGNED) BETWEEN 1 AND 12
  AND CAST(
      SUBSTRING_INDEX(
          SUBSTRING_INDEX(OrderDate, '/', 2), '/', -1
      ) AS UNSIGNED
  ) BETWEEN 1 AND 12
GROUP BY OrderDate
ORDER BY OrderDate
LIMIT 30;


SELECT
    OrderDate,
    COUNT(*) AS TotalOrders
FROM orders
WHERE OrderDate IS NULL
   OR (
       OrderDate NOT regexp '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
       AND OrderDate NOT regexp '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'
       AND OrderDate NOT regexp '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'
   )
GROUP BY OrderDate
ORDER BY TotalOrders DESC
LIMIT 30;

-- without chaning the table and it will handle unambiguous formates
CREATE OR REPLACE VIEW orders_date_view AS
SELECT
    orders.*,
    CASE
        WHEN OrderDate REGEXP '^[0-9]{4}-[0-9]{2}-[0-9]{2}$'
            THEN STR_TO_DATE(OrderDate, '%Y-%m-%d')

        WHEN OrderDate REGEXP '^[0-9]{4}\\.[0-9]{2}\\.[0-9]{2}$'
            THEN STR_TO_DATE(OrderDate, '%Y.%m.%d')

        WHEN OrderDate REGEXP '^[0-9]{2}-[0-9]{2}-[0-9]{4}$'
            THEN STR_TO_DATE(OrderDate, '%d-%m-%Y')

        WHEN OrderDate REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'
             AND CAST(SUBSTRING_INDEX(OrderDate, '/', 1) AS UNSIGNED) > 12
            THEN STR_TO_DATE(OrderDate, '%d/%m/%Y')

        WHEN OrderDate REGEXP '^[0-9]{2}/[0-9]{2}/[0-9]{4}$'
             AND CAST(SUBSTRING_INDEX(
                 SUBSTRING_INDEX(OrderDate, '/', 2), '/', -1
             ) AS UNSIGNED) > 12
            THEN STR_TO_DATE(OrderDate, '%m/%d/%Y')

        ELSE NULL
    END AS ConvertedOrderDate
FROM orders;

-- Business Analysis 20 questions

-- 1 Monthlu revenue and order count
SELECT
    YEAR(ConvertedOrderDate) AS OrderYear,
    MONTH(ConvertedOrderDate) AS OrderMonth,
    COUNT(OrderID) AS TotalOrders,
    ROUND(SUM(FinalAmount), 2) AS TotalRevenue
FROM orders_date_view
WHERE OrderStatus IN ('Delivered', 'Delivered Late')
  AND ConvertedOrderDate IS NOT NULL
GROUP BY
    YEAR(ConvertedOrderDate),
    MONTH(ConvertedOrderDate)
ORDER BY
    OrderYear,
    OrderMonth;



-- 2  Which cities generate the highest revenue?
SELECT
    case
        WHEN lower(TRIM(r.City)) in ('kolkata', 'calcutta')
            THEN 'Kolkata'
        when LOWER(trim(r.City)) IN ('mumbai', 'bombay')
            then 'Mumbai'
        WHEN lower(TRIM(r.City)) in ('bengaluru', 'bangalore')
            THEN 'Bengaluru'
        when LOWER(trim(r.City)) IN ('chennai', 'madras')
            then 'Chennai'
        WHEN lower(trim(r.City)) in ('delhi', 'new delhi')
            THEN 'Delhi'
        else TRIM(r.City)
    END as StandardCity,
    count(o.OrderID) AS TotalOrders,
    ROUND(sum(o.FinalAmount), 2) as TotalRevenue
from orders_date_view o
JOIN restaurants r
    on o.RestaurantID = r.RestaurantID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
group by StandardCity
ORDER BY TotalRevenue desc;


-- 3 Top 10 Restaurants by revenue
SELECT
    r.RestaurantID,
    r.RestaurantName,
    r.City,
    count(o.OrderID) AS TotalOrders,
    ROUND(sum(o.FinalAmount), 2) as TotalRevenue
from orders_date_view o
JOIN restaurants r
    on o.RestaurantID = r.RestaurantID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
group by
    r.RestaurantID,
    r.RestaurantName,
    r.City
ORDER BY TotalRevenue desc
limit 10;

-- 4 Revenue by Cuisine
SELECT
    r.Cuisine,
    count(o.OrderID) AS TotalOrders,
    ROUND(sum(o.FinalAmount), 2) as TotalRevenue,
    round(AVG(o.FinalAmount), 2) AS AverageOrderValue
from orders_date_view o
JOIN restaurants r
    on o.RestaurantID = r.RestaurantID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
group by r.Cuisine
ORDER BY TotalRevenue desc;


-- 5 Revenue by Customer Membership
SELECT
    c.Membership,
    count(o.OrderID) AS TotalOrders,
    ROUND(sum(o.FinalAmount), 2) as TotalRevenue,
    round(AVG(o.FinalAmount), 2) AS AverageOrderValue
from orders_date_view o
JOIN customers c
    on o.CustomerID = c.CustomerID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
group by c.Membership
ORDER BY TotalRevenue desc;


-- 6 Order Status Analysis
SELECT
    coalesce(NULLIF(trim(OrderStatus), ''), 'Unknown') AS OrderStatus,
    count(*) AS TotalOrders,
    ROUND(
        count(*) * 100.0 / (select COUNT(*) from orders),
        2
    ) as OrderPercentage,
    round(AVG(DeliveryTimeMinutes), 2) AS AverageDeliveryTime
from orders
group by COALESCE(nullif(TRIM(OrderStatus), ''), 'Unknown')
ORDER BY TotalOrders desc;

-- 7Average Delivery Time by Vehicle Type
SELECT
    dp.VehicleType,
    count(o.OrderID) AS TotalOrders,
    ROUND(avg(o.DeliveryTimeMinutes), 2) as AverageDeliveryTime,
    round(MIN(o.DeliveryTimeMinutes), 2) AS MinimumDeliveryTime,
    ROUND(max(o.DeliveryTimeMinutes), 2) as MaximumDeliveryTime
from orders o
JOIN delivery_partners dp
    on o.DeliveryPartnerID = dp.DeliveryPartnerID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
  and o.DeliveryTimeMinutes > 0
group by dp.VehicleType
ORDER BY AverageDeliveryTime;


-- 8 Top 10 Restaurants by Customer Rating
SELECT
    RestaurantID,
    RestaurantName,
    City,
    Cuisine,
    round(Rating, 2) AS RestaurantRating,
    AverageCost
from restaurants
where Rating IS NOT NULL
group by
    RestaurantID,
    RestaurantName,
    City,
    Cuisine,
    Rating,
    AverageCost
ORDER BY Rating desc
limit 10;

-- 9. Order Distribution by Day of Week
SELECT
    OrderDay,
    count(*) AS TotalOrders,
    ROUND(sum(FinalAmount), 2) as TotalRevenue
from (
    SELECT
        dayname(ConvertedOrderDate) AS OrderDay,
        dayofweek(ConvertedOrderDate) as DayNumber,
        FinalAmount
    from orders_date_view
    where ConvertedOrderDate IS NOT NULL
      AND OrderStatus in ('Delivered', 'Delivered Late')
) as daily_orders
group by OrderDay, DayNumber
ORDER BY DayNumber;

-- 10 Payment Method Analysis
SELECT
    coalesce(NULLIF(trim(PaymentMethod), ''), 'Unknown') AS PaymentMethod,
    count(*) AS TotalTransactions,
    SUM(case
        WHEN PaymentStatus = 'Success' then 1
        else 0
    END) as SuccessfulTransactions,
    sum(CASE
        when PaymentStatus = 'Failed' THEN 1
        ELSE 0
    end) AS FailedTransactions,
    SUM(case
        WHEN PaymentStatus = 'Refunded' then 1
        else 0
    END) as RefundedTransactions
from payments
group by PaymentMethod
ORDER BY TotalTransactions desc;

-- Checking actual payment status values
SELECT
    PaymentStatus,
    count(*) AS TotalTransactions
from payments
group by PaymentStatus
ORDER BY TotalTransactions desc;

-- 11 Restaurants with Highest Cancelled Orders
SELECT
    r.RestaurantID,
    r.RestaurantName,
    r.City,
    COUNT(o.OrderID) AS CancelledOrders
FROM orders o
JOIN restaurants r
    ON o.RestaurantID = r.RestaurantID
WHERE o.OrderStatus = 'Cancelled'
GROUP BY
    r.RestaurantID,
    r.RestaurantName,
    r.City
ORDER BY CancelledOrders DESC
LIMIT 10;

-- 12Average Delivery Time by City
SELECT
    r.City,
    count(o.OrderID) AS TotalOrders,
    ROUND(avg(o.DeliveryTimeMinutes), 2) as AverageDeliveryTime
from orders o
JOIN restaurants r
    on o.RestaurantID = r.RestaurantID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
  and o.DeliveryTimeMinutes > 0
group by r.City
ORDER BY AverageDeliveryTime desc;

-- 12 Average Delivery Time by Standardised City
SELECT
    case
        WHEN lower(TRIM(r.City)) in ('kolkata', 'calcutta')
            THEN 'Kolkata'
        when LOWER(trim(r.City)) IN ('mumbai', 'bombay')
            then 'Mumbai'
        WHEN lower(TRIM(r.City)) in ('bengaluru', 'bangalore')
            THEN 'Bengaluru'
        when LOWER(trim(r.City)) IN ('chennai', 'madras')
            then 'Chennai'
        WHEN lower(trim(r.City)) in ('delhi', 'new delhi')
            THEN 'Delhi'
        else TRIM(r.City)
    END as StandardCity,

    count(o.OrderID) AS TotalOrders,
    ROUND(avg(o.DeliveryTimeMinutes), 2) as AverageDeliveryTime

from orders o
JOIN restaurants r
    on o.RestaurantID = r.RestaurantID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
  and o.DeliveryTimeMinutes > 0
group by StandardCity
ORDER BY AverageDeliveryTime desc;


-- 13 Top 10 Customers by Order Count
SELECT
    c.CustomerID,
    c.Name as CustomerName,
    c.City,
    count(o.OrderID) AS TotalOrders,
    ROUND(sum(o.FinalAmount), 2) as TotalSpending
from orders o
JOIN customers c
    on o.CustomerID = c.CustomerID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
group by
    c.CustomerID,
    c.Name,
    c.City
ORDER BY TotalOrders desc
limit 10;


-- 14 Revenue Analysis by Customer Age Group
SELECT
    case
        WHEN c.Age between 18 AND 25 THEN '18-25'
        when c.Age BETWEEN 26 and 35 then '26-35'
        WHEN c.Age between 36 AND 45 THEN '36-45'
        when c.Age BETWEEN 46 and 60 then '46-60'
        WHEN c.Age > 60 THEN 'Above 60'
        else 'Unknown'
    END as AgeGroup,
    count(o.OrderID) AS TotalOrders,
    ROUND(sum(o.FinalAmount), 2) as TotalRevenue,
    round(AVG(o.FinalAmount), 2) AS AverageOrderValue
from orders o
JOIN customers c
    on o.CustomerID = c.CustomerID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
group by AgeGroup
ORDER BY TotalRevenue desc;

-- 15 Promotion Performance Analysis
SELECT
    coalesce(p.CampaignName, 'No Promotion') AS CampaignName,
    count(o.OrderID) AS TotalOrders,
    ROUND(sum(o.FinalAmount), 2) as TotalRevenue,
    round(AVG(o.Discount), 2) AS AverageDiscount
from orders o
LEFT JOIN promotions p
    on trim(o.CouponCode) = TRIM(p.CouponCode)
where o.OrderStatus IN ('Delivered', 'Delivered Late')
group by p.CampaignName
ORDER BY TotalRevenue desc;

-- 16 Top 10 Delivery Partners by Completed Orders
SELECT
    dp.DeliveryPartnerID,
    dp.Name as PartnerName,
    dp.VehicleType,
    count(o.OrderID) AS CompletedOrders,
    ROUND(avg(o.DeliveryTimeMinutes), 2) as AverageDeliveryTime
from orders o
JOIN delivery_partners dp
    on o.DeliveryPartnerID = dp.DeliveryPartnerID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
group by
    dp.DeliveryPartnerID,
    dp.Name,
    dp.VehicleType
ORDER BY CompletedOrders desc
limit 10;


-- 17. Monthly Average Delivery Time Trend
SELECT
    year(ConvertedOrderDate) AS OrderYear,
    MONTH(ConvertedOrderDate) as OrderMonth,
    count(OrderID) AS TotalOrders,
    ROUND(avg(DeliveryTimeMinutes), 2) as AverageDeliveryTime
from orders_date_view
where ConvertedOrderDate IS NOT NULL
  and OrderStatus IN ('Delivered', 'Delivered Late')
  AND DeliveryTimeMinutes > 0
group by
    year(ConvertedOrderDate),
    MONTH(ConvertedOrderDate)
ORDER BY
    OrderYear,
    OrderMonth;

-- 18 Restaurant Distribution by Area
SELECT
    City,
    Area,
    count(RestaurantID) AS TotalRestaurants,
    ROUND(avg(Rating), 2) as AverageRating
from restaurants
group by City, Area
ORDER BY TotalRestaurants desc
limit 15;


-- 19 Restaurants with Highest Average Delivery Time
SELECT
    r.RestaurantID,
    r.RestaurantName,
    r.City,
    count(o.OrderID) AS TotalOrders,
    ROUND(avg(o.DeliveryTimeMinutes), 2) as AverageDeliveryTime
from orders o
JOIN restaurants r
    on o.RestaurantID = r.RestaurantID
where o.OrderStatus IN ('Delivered', 'Delivered Late')
  and o.DeliveryTimeMinutes > 0
group by
    r.RestaurantID,
    r.RestaurantName,
    r.City
HAVING count(o.OrderID) >= 5
ORDER BY AverageDeliveryTime desc
limit 10;

-- 20 Overall Delivery Performance Summary
SELECT
    count(*) AS TotalOrders,
    SUM(case
        WHEN OrderStatus = 'Delivered' then 1
        else 0
    END) as DeliveredOrders,
    sum(CASE
        when OrderStatus = 'Delivered Late' THEN 1
        ELSE 0
    end) AS LateOrders,
    SUM(case
        WHEN OrderStatus = 'Cancelled' then 1
        else 0
    END) as CancelledOrders,
    round(AVG(
        case
            when OrderStatus IN ('Delivered', 'Delivered Late')
            then DeliveryTimeMinutes
        end
    ), 2) AS AverageDeliveryTime,
    ROUND(sum(FinalAmount), 2) as TotalRevenue
from orders;


-- Check existing primary and foreign keys

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
from INFORMATION_SCHEMA.TABLE_CONSTRAINTS
where TABLE_SCHEMA = 'zomato_bi'
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;

-- Checkin duplicate primary-key candidates

SELECT 'cities' AS TableName, count(*) - count(DISTINCT CityID) as DuplicateIDs from cities
UNION ALL
select 'customers', COUNT(*) - COUNT(distinct CustomerID) AS DuplicateIDs from customers
UNION ALL
SELECT 'restaurants', count(*) - count(DISTINCT RestaurantID) as DuplicateIDs from restaurants
UNION ALL
select 'orders', COUNT(*) - COUNT(distinct OrderID) AS DuplicateIDs from orders
UNION ALL
SELECT 'delivery_partners', count(*) - count(DISTINCT DeliveryPartnerID) as DuplicateIDs from delivery_partners
UNION ALL
select 'payments', COUNT(*) - COUNT(distinct PaymentID) AS DuplicateIDs from payments
UNION ALL
SELECT 'customer_feedback', count(*) - count(DISTINCT FeedbackID) as DuplicateIDs from customer_feedback
UNION ALL
select 'promotions', COUNT(*) - COUNT(distinct PromotionID) AS DuplicateIDs from promotions;

-- Verify primary-key candidates in cleaned tables

SELECT 'cities' AS TableName,
       count(*) - count(CityID) AS NullIDs,
       count(CityID) - count(DISTINCT CityID) as DuplicateIDs
from cities

UNION ALL

select 'customers_clean',
       COUNT(*) - COUNT(CustomerID),
       COUNT(CustomerID) - COUNT(distinct CustomerID)
from customers_clean

UNION ALL

SELECT 'restaurants',
       count(*) - count(RestaurantID),
       count(RestaurantID) - count(DISTINCT RestaurantID)
from restaurants

UNION ALL

select 'orders_clean',
       COUNT(*) - COUNT(OrderID),
       COUNT(OrderID) - COUNT(distinct OrderID)
from orders_clean

UNION ALL

SELECT 'delivery_partners_clean',
       count(*) - count(DeliveryPartnerID),
       count(DeliveryPartnerID) - count(DISTINCT DeliveryPartnerID)
from delivery_partners_clean

UNION ALL

select 'payments',
       COUNT(*) - COUNT(PaymentID),
       COUNT(PaymentID) - COUNT(distinct PaymentID)
from payments

UNION ALL

SELECT 'customer_feedback',
       count(*) - count(FeedbackID),
       count(FeedbackID) - count(DISTINCT DeliveryPartnerID)
from customer_feedback

UNION ALL

select 'promotions',
       COUNT(*) - COUNT(PromotionID),
       COUNT(PromotionID) - COUNT(distinct PromotionID)
from promotions;


DESCRIBE delivery_partners_clean;
SELECT
    count(*) AS TotalRows,
    COUNT(DeliveryPartnerID) as NonNullIDs,
    count(DISTINCT DeliveryPartnerID) AS UniqueIDs
from delivery_partners_clean;

-- verifying other tables
SELECT
    'customers_clean' AS TableName,
    COUNT(*) AS TotalRows,
    COUNT(CustomerID) AS NonNullIDs,
    COUNT(DISTINCT CustomerID) AS UniqueIDs
FROM customers_clean

UNION ALL

SELECT
    'orders_clean',
    COUNT(*),
    COUNT(OrderID),
    COUNT(DISTINCT OrderID)
FROM orders_clean;

-- Adding Primary Keys to cleaned tables

ALTER TABLE customers_clean
add PRIMARY KEY (CustomerID);
alter TABLE orders_clean
ADD primary KEY (OrderID);
ALTER TABLE delivery_partners_clean
add primary KEY (DeliveryPartnerID);
ALTER TABLE cities
ADD PRIMARY KEY (CityID);
ALTER TABLE restaurants
add PRIMARY KEY (RestaurantID);
ALTER TABLE payments
add PRIMARY KEY (PaymentID);
ALTER TABLE customer_feedback
add primary key (FeedbackID);
ALTER TABLE promotions
add PRIMARY KEY (PromotionID);


-- Checking orphan records before adding Foreign Keys
SELECT
    'Orders → Customers' AS Relationship,
    count(*) AS OrphanRecords
from orders_clean o
LEFT JOIN customers_clean c
    on o.CustomerID = c.CustomerID
where o.CustomerID IS NOT NULL
  and c.CustomerID IS NULL
UNION ALL
select
    'Orders → Restaurants',
    COUNT(*)
from orders_clean o
left JOIN restaurants r
    ON o.RestaurantID = r.RestaurantID
where o.RestaurantID IS NOT NULL
  and r.RestaurantID IS NULL

UNION ALL
SELECT
    'Orders → Delivery Partners',
    count(*)
from orders_clean o
LEFT JOIN delivery_partners_clean d
    on o.DeliveryPartnerID = d.DeliveryPartnerID
where o.DeliveryPartnerID IS NOT NULL
  and d.DeliveryPartnerID IS NULL

UNION ALL
select
    'Payments → Orders',
    COUNT(*)
from payments p
left JOIN orders_clean o
    ON p.OrderID = o.OrderID
where p.OrderID IS NOT NULL
  and o.OrderID IS NULL;
  
-- Backup cleaned tables before foreignkey correction
CREATE TABLE orders_clean_fk_backup LIKE orders_clean;
INSERT INTO orders_clean_fk_backup
select * from orders_clean;
create TABLE payments_fk_backup LIKE payments;
insert INTO payments_fk_backup
SELECT * from payments;


-- Correctting invalid references in orders_clean

UPDATE orders_clean o
left JOIN customers_clean c
    on o.CustomerID = c.CustomerID
set o.CustomerID = NULL
where o.CustomerID IS NOT NULL
  AND c.CustomerID IS NULL;
update orders_clean o
LEFT JOIN restaurants r
    ON o.RestaurantID = r.RestaurantID
SET o.RestaurantID = NULL
where o.RestaurantID IS NOT NULL
  and r.RestaurantID IS NULL;
UPDATE orders_clean o
left JOIN delivery_partners_clean d
    on o.DeliveryPartnerID = d.DeliveryPartnerID
set o.DeliveryPartnerID = NULL
where o.DeliveryPartnerID IS NOT NULL
  AND d.DeliveryPartnerID IS NULL;

-- Correcting invalid references in payments

update payments p
LEFT JOIN orders_clean o
    ON p.OrderID = o.OrderID
SET p.OrderID = NULL
where p.OrderID IS NOT NULL
  and o.OrderID IS NULL;
  
  -- null cauz we retain the order and payment records without falsely assigning them to another customer, restaurent , etc
  
  
  SET SQL_SAFE_UPDATES = 0;
  
  -- Orders to Customers
ALTER TABLE orders_clean
ADD CONSTRAINT fk_orders_customers
FOREIGN KEY (CustomerID)
REFERENCES customers_clean(CustomerID);
-- Orders to Restaurants
alter TABLE orders_clean
ADD CONSTRAINT fk_orders_restaurants
foreign KEY (RestaurantID)
REFERENCES restaurants(RestaurantID);
-- Orders to Delivery Partners
ALTER TABLE orders_clean
add CONSTRAINT fk_orders_delivery_partners
FOREIGN KEY (DeliveryPartnerID)
references delivery_partners_clean(DeliveryPartnerID);
-- Payments to Orders
alter TABLE payments
ADD CONSTRAINT fk_payments_orders
foreign KEY (OrderID)
REFERENCES orders_clean(OrderID);


-- verfying
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
from INFORMATION_SCHEMA.TABLE_CONSTRAINTS
where TABLE_SCHEMA = 'zomato_bi'
  AND CONSTRAINT_TYPE IN ('PRIMARY KEY', 'FOREIGN KEY')
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;




-- adding missing things 
-- View 2: Restaurant Revenue Summary
CREATE OR REPLACE VIEW vw_restaurant_revenue_summary AS
SELECT
    r.RestaurantID,
    r.RestaurantName,
    r.City,
    count(o.OrderID) AS TotalOrders,
    ROUND(sum(o.FinalAmount), 2) as TotalRevenue,
    round(AVG(o.FinalAmount), 2) AS AverageOrderValue
from restaurants r
LEFT JOIN orders o
    on r.RestaurantID = o.RestaurantID
    AND o.OrderStatus IN ('Delivered', 'Delivered Late')
group by
    r.RestaurantID,
    r.RestaurantName,
    r.City;
    
SHOW INDEX from orders;
-- checking cleaned orders table
SHOW index from orders_clean;

-- Index for faster orderdate searches
CREATE INDEX idx_orders_clean_orderdate
on orders_clean(OrderDate);

SHOW FULL TABLES
where Table_type = 'VIEW';
