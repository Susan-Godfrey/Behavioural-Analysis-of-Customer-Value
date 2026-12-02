--Extract necessary data from some tables to create the Product view (Extraction & Data Transformation)
CREATE VIEW vw_Product AS
SELECT 
    p.ProductID,
    p.Name AS ProductName,
    p.ProductNumber,
    p.StandardCost AS CostPerUnit,
    p.ListPrice AS Price,
	ISNULL(p.Color, 'Unknown') AS Color,
    COALESCE(CAST(p.Size AS NVARCHAR), 'Unknown') AS Size,
	CASE
		WHEN ISNUMERIC(p.Size) = 1 THEN 'Numeric'
		WHEN p.Size IN ('XXS', 'XS', 'S', 'M', 'L', 'XL', 'XXL', 'XXXL') THEN 'Alphabetical'
		WHEN p.Size IS NULL OR p.Size = 'Unknown' THEN 'Unknown'
		ELSE 'Mixed/Other'
	END AS SizeType,
    p.SellStartDate,
    p.SellEndDate,
	CASE
		WHEN p.SellEndDate IS NULL OR p.SellEndDate > GETDATE() THEN 'Yes'
		ELSE 'No'
	END AS ProductIsActive,
    ISNULL(sc.Name, 'Unknown') AS SubCategory,
    ISNULL(pc.Name, 'Unknown') AS Category
FROM Production.Product AS p
LEFT JOIN Production.ProductSubcategory AS sc 
	ON p.ProductSubcategoryID = sc.ProductSubcategoryID
LEFT JOIN Production.ProductCategory AS pc 
	ON sc.ProductCategoryID = pc.ProductCategoryID;
GO

--Display table view
SELECT *
FROM vw_Product;

--Check for Duplicates to remove
WITH CheckDup AS (
	SELECT *,
			ROW_NUMBER() OVER(PARTITION BY ProductID ORDER BY ProductID ASC) AS RowNum
	FROM vw_Product
)			

SELECT *
FROM CheckDup 
WHERE RowNum > 1;	--No Duplicates found.
