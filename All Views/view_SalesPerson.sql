--Extract necessary data from some tables to create the SalesPerson view (Extraction & Data Transformation)
CREATE VIEW vw_SalesPerson AS
SELECT 
    sp.BusinessEntityID  AS SalesPersonID,
	sp.TerritoryID,
    --p.FirstName,
    --p.LastName,
	p.FirstName + ' ' + p.LastName AS SalesPersonName,
    st.Name AS Territory,
	sp.SalesQuota,
    sp.SalesYTD,
	sp.SalesLastYear,
    sp.Bonus,
    sp.CommissionPct,
	e.HireDate
FROM Sales.SalesPerson AS sp
JOIN HumanResources.Employee AS e 
	ON sp.BusinessEntityID = e.BusinessEntityID
JOIN Person.Person AS p 
	ON p.BusinessEntityID = e.BusinessEntityID
JOIN Sales.SalesTerritory AS st 
	ON sp.TerritoryID = st.TerritoryID;
GO


--Display table view
SELECT *
FROM vw_SalesPerson;

--Check for Duplicates to remove
WITH CheckDup AS (
	SELECT *,
			ROW_NUMBER() OVER(PARTITION BY SalesPersonID ORDER BY SalesPersonID ASC) AS RowNum
	FROM vw_SalesPerson
)			

SELECT *
FROM CheckDup 
WHERE RowNum > 1;	--No Duplicates found.