USE AdventureWorks2025

SELECT
    COUNT(DISTINCT soh.CustomerID) AS AntalKunder,
    SUM(sod.LineTotal) AS TotalFörsäljning,
    st.Name AS Region
FROM Sales.SalesOrderDetail sod
INNER JOIN Sales.SalesOrderHeader soh
ON sod.SalesOrderID = soh.SalesOrderID
INNER JOIN Sales.SalesTerritory st
ON soh.TerritoryID = st.TerritoryID
GROUP BY st.Name
ORDER BY TotalFörsäljning DESC