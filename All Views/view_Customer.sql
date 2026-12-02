--Extract necessary data from some tables to create the Customer view (Extraction & Data Transformation)
CREATE VIEW vw_Customer AS
SELECT
	CustomerID,
	TerritoryID,
	CustomerName,
	EmailAddress,
	EmailPromotionStatus,
	CustomerType,
	PhoneNumber,
	City,
	StateProvince,
	CountryRegion
FROM(
	SELECT 
		c.CustomerID,
		c.TerritoryID,
		--p.FirstName,
		--p.LastName,
		--p.MiddleName,
		--s.Name AS StoreName,
		COALESCE(p.FirstName + ' ' + p.LastName, s.Name, 'Unknown') AS CustomerName,
		ISNULL(e.EmailAddress, 'Unknown') AS EmailAddress,
		p.EmailPromotion,
		CASE
			WHEN p.EmailPromotion = 0 THEN 'Do Not Send'
			WHEN p.EmailPromotion = 1 THEN 'Send Occasionally'
			WHEN p.EmailPromotion = 2 THEN 'Send Frequently'
			ELSE 'Unknown'
		END AS EmailPromotionStatus,
		CASE
			WHEN c.PersonID IS NOT NULL THEN 'Individual'
			WHEN c.StoreID IS NOT NULL THEN 'Store'
			ELSE 'Unknown'
		END AS CustomerType,
		ISNULL(pp.PhoneNumber, 'Unknown') AS PhoneNumber,
		ISNULL(ea.City, 'Unknown') AS City,
		ISNULL(sp.Name, 'Unknown') AS StateProvince,
		ISNULL(cr.Name, 'Unknown') AS CountryRegion,
		ROW_NUMBER() OVER(PARTITION BY CustomerID ORDER BY CustomerID ASC) AS RowNum
	FROM Sales.Customer AS c
	LEFT JOIN Person.Person AS p 
		ON c.PersonID = p.BusinessEntityID
	LEFT JOIN Sales.Store AS s
		ON c.StoreID = s.BusinessEntityID
	LEFT JOIN Person.EmailAddress AS e 
		ON e.BusinessEntityID = p.BusinessEntityID
	LEFT JOIN Person.PersonPhone AS pp 
		ON pp.BusinessEntityID = p.BusinessEntityID
	LEFT JOIN Person.BusinessEntityAddress AS bea 
		ON bea.BusinessEntityID = p.BusinessEntityID
	LEFT JOIN Person.Address AS ea 
		ON ea.AddressID = bea.AddressID
	LEFT JOIN Person.StateProvince AS sp 
		ON sp.StateProvinceID = ea.StateProvinceID
	LEFT JOIN Person.CountryRegion AS cr 
		ON cr.CountryRegionCode = sp.CountryRegionCode
) AS ranked_customers
WHERE RowNum = 1;		--Extract non-duplicate records
GO

--Display table view
SELECT *
FROM vw_Customer;



