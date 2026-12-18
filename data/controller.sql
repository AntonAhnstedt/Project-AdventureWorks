USE AdventureWorks2025

SELECT SUM(LineTotal) AS TotalSumma
FROM Sales.SalesOrderDetail

SELECT
    COUNT(sod.SalesOrderDetailID) AS AntalOrderrader,
    COUNT(DISTINCT soh.CustomerID) AS AntalKunder,
    st.Name AS Region
FROM Sales.SalesOrderDetail sod
INNER JOIN Sales.SalesOrderHeader soh
ON sod.SalesOrderID = soh.SalesOrderID
INNER JOIN Sales.SalesTerritory st
ON soh.TerritoryID = st.TerritoryID
WHERE st.Name = 'Germany'
GROUP BY st.Name