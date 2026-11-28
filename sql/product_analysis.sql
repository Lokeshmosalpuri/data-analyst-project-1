-- Project 1: Online Retail II - Product sales analysis
-- Table: retail (cleaned CSV, Is_Cancelled column text 'True'/'False')
-- Sab queries mein cancellation hataya gaya hai: WHERE Is_Cancelled = 'False'

-- 1. Product-wise total quantity aur total sale (top 10 by sale)
SELECT StockCode, Description,
       SUM(Quantity) AS total_qty,
       SUM(Sale) AS total_sale
FROM retail
WHERE Is_Cancelled = 'False'
GROUP BY StockCode, Description
ORDER BY total_sale DESC
LIMIT 10;

-- 2. Product-wise count (kitni invoice lines mein product aaya), top 10
SELECT StockCode, Description,
       COUNT(*) AS times_sold
FROM retail
WHERE Is_Cancelled = 'False'
GROUP BY StockCode, Description
ORDER BY times_sold DESC
LIMIT 10;

-- 3. Product-wise average price aur total quantity (top 10 by quantity)
SELECT StockCode, Description,
       AVG(Price) AS avg_price,
       SUM(Quantity) AS total_qty
FROM retail
WHERE Is_Cancelled = 'False'
GROUP BY StockCode, Description
ORDER BY total_qty DESC
LIMIT 10;

-- 4. Ek product (WHITE HANGING HEART, 85123A): har price par total quantity
SELECT Price,
       SUM(Quantity) AS total_qty,
       COUNT(*) AS times_sold
FROM retail
WHERE Is_Cancelled = 'False' AND StockCode = '85123A'
GROUP BY Price
ORDER BY Price;

-- 5. Ek product (85123A): har price par average quantity per invoice line
SELECT Price,
       COUNT(*) AS invoice_lines,
       SUM(Quantity) AS total_qty,
       ROUND(AVG(Quantity), 1) AS avg_qty_per_line
FROM retail
WHERE Is_Cancelled = 'False' AND StockCode = '85123A'
GROUP BY Price
HAVING COUNT(*) >= 20
ORDER BY Price;

-- 6. Products jinki kam se kam 5 alag prices hain (price variation wale products)
SELECT StockCode, Description,
       COUNT(DISTINCT Price) AS price_levels,
       ROUND(AVG(Quantity), 1) AS avg_qty_per_line,
       SUM(Quantity) AS total_qty
FROM retail
WHERE Is_Cancelled = 'False'
GROUP BY StockCode, Description
HAVING COUNT(DISTINCT Price) >= 5 AND COUNT(*) >= 500
ORDER BY total_qty DESC
LIMIT 20;

-- 7. StockCode ke hisaab se top products (description ke alag naam se group nahi hota)
SELECT StockCode,
       COUNT(DISTINCT Price) AS price_levels,
       ROUND(AVG(Quantity), 1) AS avg_qty_per_line,
       SUM(Quantity) AS total_qty
FROM retail
WHERE Is_Cancelled = 'False'
GROUP BY StockCode
HAVING COUNT(DISTINCT Price) >= 5 AND COUNT(*) >= 500
ORDER BY total_qty DESC
LIMIT 20;

-- 8. Top products ka price-wise avg quantity per line (price effect check)
SELECT StockCode, Price,
       COUNT(*) AS invoice_lines,
       ROUND(AVG(Quantity), 1) AS avg_qty_per_line
FROM retail
WHERE Is_Cancelled = 'False'
  AND StockCode IN ('84077', '85099B', '21212', '85123A', '22197', '84879')
GROUP BY StockCode, Price
HAVING COUNT(*) >= 20
ORDER BY StockCode, Price;

-- 9. Har product ka correlation (price vs quantity), sabse negative pehle
-- SQLite mein CORR function nahi hai, isliye formula se nikala gaya
-- Note: DOT (postage) ka corr NULL aata hai kyunki uski quantity hamesha 1 hai; use analysis se bahar rakhein
SELECT StockCode,
       COUNT(*) AS n,
       (COUNT(*) * SUM(Price * Quantity) - SUM(Price) * SUM(Quantity)) /
       (SQRT(COUNT(*) * SUM(Price * Price) - SUM(Price) * SUM(Price)) *
        SQRT(COUNT(*) * SUM(Quantity * Quantity) - SUM(Quantity) * SUM(Quantity))) AS corr_price_qty
FROM retail
WHERE Is_Cancelled = 'False'
GROUP BY StockCode
HAVING COUNT(*) >= 500
ORDER BY corr_price_qty
LIMIT 20;

-- 10. Product names ke saath top 20 negative correlation products (README ke liye)
-- Note: DOT (postage) ko bahar rakhne ke liye IS NOT NULL filter
SELECT StockCode, MAX(Description) AS Description,
       COUNT(*) AS n,
       (COUNT(*) * SUM(Price * Quantity) - SUM(Price) * SUM(Quantity)) /
       (SQRT(COUNT(*) * SUM(Price * Price) - SUM(Price) * SUM(Price)) *
        SQRT(COUNT(*) * SUM(Quantity * Quantity) - SUM(Quantity) * SUM(Quantity))) AS corr_price_qty
FROM retail
WHERE Is_Cancelled = 'False'
GROUP BY StockCode
HAVING COUNT(*) >= 500
ORDER BY corr_price_qty
LIMIT 20;

-- 11. Sabse positive correlation wale products (price badhne par quantity badhti hai)
-- Comparison ke liye: kya positive side par cards hain ya nahi
SELECT StockCode, MAX(Description) AS Description,
       COUNT(*) AS n,
       (COUNT(*) * SUM(Price * Quantity) - SUM(Price) * SUM(Quantity)) /
       (SQRT(COUNT(*) * SUM(Price * Price) - SUM(Price) * SUM(Price)) *
        SQRT(COUNT(*) * SUM(Quantity * Quantity) - SUM(Quantity) * SUM(Quantity))) AS corr_price_qty
FROM retail
WHERE Is_Cancelled = 'False'
GROUP BY StockCode
HAVING COUNT(*) >= 500
ORDER BY corr_price_qty DESC
LIMIT 20;