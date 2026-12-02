--Extract necessary data from some tables to create the OrderDetail view (Extraction & Data Transformation)
CREATE VIEW vw_OrderDetail AS
SELECT 
    sod.SalesOrderDetailID,
	sod.SalesOrderID,
    soh.CustomerID,
    COALESCE(CAST(soh.SalesPersonID AS VARCHAR), 'Unknown') AS SalesPersonID,
    soh.TerritoryID,
    sod.ProductID,
    sod.UnitPrice,
	sod.UnitPriceDiscount,
    sod.OrderQty,
    sod.LineTotal AS Revenue,
	(p.StandardCost * sod.OrderQty) AS COGS,
	sod.LineTotal - (p.StandardCost * sod.OrderQty) AS Profit,
    soh.OrderDate,
    soh.DueDate,
    soh.ShipDate,
	soh.TaxAmt,
	soh.Freight,
    soh.TotalDue AS TotalOrderPay
FROM Sales.SalesOrderDetail AS sod
JOIN Sales.SalesOrderHeader AS soh
    ON sod.SalesOrderID = soh.SalesOrderID
JOIN Production.Product AS p
	ON sod.ProductID = p.ProductID
WHERE soh.Status = 5; -- Only completed orders
GO


--Display table view
SELECT *
FROM vw_OrderDetail;

--Check for Duplicates to remove
WITH CheckDup AS (
	SELECT *,
			ROW_NUMBER() OVER(PARTITION BY SalesOrderDetailID,SalesOrderID ORDER BY OrderDate ASC) AS RowNum
	FROM vw_OrderDetail
)			

SELECT *
FROM CheckDup 
WHERE RowNum > 1;	--No Duplicates found.