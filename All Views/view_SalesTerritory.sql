--Extract necessary data from some tables to create the SalesTerritory view (Extraction & Data Transformation)
CREATE VIEW vw_SalesTerritory AS
SELECT 
    TerritoryID,
    Name AS TerritoryName,
    CountryRegionCode,
    [Group] AS TerritoryGroup
FROM Sales.SalesTerritory;
GO


--Display table view
SELECT *
FROM vw_SalesTerritory;

--Check for Duplicates to remove
WITH CheckDup AS (
	SELECT *,
			ROW_NUMBER() OVER(PARTITION BY TerritoryID ORDER BY TerritoryID ASC) AS RowNum
	FROM vw_SalesTerritory
)			

SELECT *
FROM CheckDup 
WHERE RowNum > 1;	--No Duplicates found.
