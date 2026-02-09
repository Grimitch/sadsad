USE Store;
GO

CREATE VIEW vw_Sales_MilkDepartment
AS
SELECT 
    s.id AS SaleID,
    s.date_of_sale,
    p.name AS ProductName,
    c.name AS CategoryName,
    s.quantity,
    s.price,
    (s.quantity * s.price) AS TotalSum
FROM Sale s
JOIN Product p ON s.id_product = p.id
JOIN Category c ON p.id_category = c.id
WHERE c.name = N'Молочна продукція';
GO
CREATE VIEW vw_Top_Stationery_Last3Months
AS
SELECT 
    p.name AS ProductName,
    SUM(s.quantity) AS TotalQuantitySold
FROM Sale s
JOIN Product p ON s.id_product = p.id
JOIN Category c ON p.id_category = c.id
WHERE c.name = N'Канцтовари'
  AND s.date_of_sale >= DATEADD(MONTH, -3, GETDATE())
GROUP BY p.name
ORDER BY TotalQuantitySold DESC;
GO
CREATE VIEW vw_Monthly_Stats_Milk_Meat_LastYear
AS
SELECT 
    YEAR(s.date_of_sale) AS SaleYear,
    MONTH(s.date_of_sale) AS SaleMonth,
    c.name AS CategoryName,
    SUM(s.quantity) AS TotalQuantity,
    SUM(s.quantity * s.price) AS TotalRevenue
FROM Sale s
JOIN Product p ON s.id_product = p.id
JOIN Category c ON p.id_category = c.id
WHERE c.name IN (N'Молочна продукція', N'М''ясо')
  AND s.date_of_sale >= DATEADD(YEAR, -1, GETDATE())
GROUP BY 
    YEAR(s.date_of_sale),
    MONTH(s.date_of_sale),
    c.name;
GO
CREATE VIEW vw_Unsold_Stationery_90Days
AS
SELECT 
    p.id,
    p.name,
    p.price,
    p.quantity
FROM Product p
JOIN Category c ON p.id_category = c.id
WHERE c.name = N'Канцтовари'
  AND NOT EXISTS (
        SELECT 1
        FROM Sale s
        WHERE s.id_product = p.id
          AND s.date_of_sale >= DATEADD(DAY, -90, GETDATE())
    );
GO
